import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<String?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return 'Sign in aborted';
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential = await _auth.signInWithCredential(credential);
      User? user = userCredential.user;
      if (user == null) return 'Google sign-in failed';

      // Check if user document exists
      DocumentReference userDocRef = _firestore.collection('users').doc(user.uid);
      DocumentSnapshot userDoc = await userDocRef.get();

      if (!userDoc.exists) {
        // If new user, create a document with role 'cadet' and allowed=false by default
        await userDocRef.set({
          'email': user.email,
          'name': user.displayName,
          'role': 'cadet',
          'allowed': false,  // Admin approval needed
        });
        return 'Your account is awaiting admin approval.';
      } else {
        // If exists, check allowed status
        bool allowed = userDoc.get('allowed') ?? false;
        if (!allowed) {
          await signOut();
          return 'Your account is awaiting admin approval.';
        }
        return userDoc.get('role');
      }
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> signIn(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        DocumentSnapshot doc =
            await _firestore.collection('users').doc(user.uid).get();
        if (!doc.exists) return 'User data not found';

        if (doc.get('allowed') == true) {
          return doc.get('role'); // Allow login
        } else {
          await _auth.signOut(); // Block login
          return 'Your account is awaiting admin approval.';
        }
      }
      return 'Login failed';
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> register(String email, String password, String role, String name) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'email': email,
          'role': role,
          'name': name,
          'allowed': false,  // User must be approved to login
        });
        return null;
      }
      return 'Registration failed';
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}

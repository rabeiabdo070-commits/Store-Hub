import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/model/profile_model.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  ProfileCubit({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance,
        super(ProfileInitial());

  Future<void> fetchUserProfile() async {
    emit(ProfileLoading());
    try {
      final user = _auth.currentUser;
      if (user == null) {
        emit(ProfileFailure("المستخدم غير مسجل دخول"));
        return;
      }

      final doc = await _firestore.collection('users').doc(user.uid).get();

      if (doc.exists && doc.data() != null) {
        final profile = ProfileModel.fromMap(doc.data()!);
        emit(ProfileSuccess(profile));
      } else {
        final defaultProfile = ProfileModel(
          uid: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          phone: '',
          address: '',
        );
        emit(ProfileSuccess(defaultProfile));
      }
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;

      final updatedData = {
        'uid': user.uid,
        'name': name,
        'email': user.email ?? '',
        'phone': phone,
        'address': address,
      };

      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(updatedData, SetOptions(merge: true));

      fetchUserProfile(); 
    } catch (e) {
      emit(ProfileFailure("فشل تحديث البيانات: $e"));
    }
  }
}
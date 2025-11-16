import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grocery_app/core/constants/backend_endpoints.dart';
import 'package:grocery_app/features/auth/data/models/user_model.dart';

class FirebaseStoreService{
  FirebaseFirestore firebaseFireStore = FirebaseFirestore.instance;

  Future<void> addUserData ({required Map<String, dynamic> data, required String docId}) async{
    await firebaseFireStore.collection(BackEndEndPoints.userCollection).doc(docId).set(data);
  }

  Future<UserModel> getUserData ({required String docId}) async{
    DocumentSnapshot user =  await firebaseFireStore.collection(BackEndEndPoints.userCollection).doc(docId).get();
    return UserModel.fromJson(user.data() as Map<String , dynamic>);
  }
}
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import '../models/chat_message_model.dart';
import '../../domain/entities/chat_message.dart';
import 'chat_remote_data_source.dart';

class ChatFirestoreDataSource implements ChatRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  ChatFirestoreDataSource(this._firestore, this._auth);

  @override
  Stream<List<ChatMessage>> getMessages() {
    final user = _auth.currentUser;
    if (user == null) {
      throw AuthException(message: 'Please login to use chat');
    }

    final userId = user.uid;

    return _firestore
        .collection('chats')
        .doc(userId)
        .collection('messages')
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map<ChatMessage>((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        if (data['created_at'] != null && data['created_at'] is Timestamp) {
          data['created_at'] = (data['created_at'] as Timestamp)
              .toDate()
              .toIso8601String();
        }
        return ChatMessageModel.fromJson(data, userId);
      }).toList();
    });
  }

  @override
  Future<void> sendMessage(String text) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw AuthException(message: 'Please login to send messages');
    }

    try {
      final chatRef = _firestore.collection('chats').doc(user.uid);

      await chatRef.set({
        'last_message': text,
        'last_update': FieldValue.serverTimestamp(),
        'user_name': user.displayName ?? 'Customer',
        'user_email': user.email,
        'user_id': user.uid,
      }, SetOptions(merge: true));

      await chatRef.collection('messages').add({
        'sender_id': user.uid,
        'text': text,
        'created_at': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'chat_room_screen.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF075E54),
          foregroundColor: Colors.white,
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select contact",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(
                "Available Users",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.normal),
              ),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),

        body:
        StreamBuilder(
            stream: FirebaseFirestore.instance.collection("users").snapshots(),
            builder: (context, snapshot) {
              if(snapshot.connectionState == ConnectionState.waiting){
                 return Center(
                  child: CircularProgressIndicator(),
                );
              }
              final users = snapshot.data!.docs;
              return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index].data();
                    return ListTile(
                        leading: const CircleAvatar(
                          radius: 25,
                          backgroundColor: Color(0xFF25D366),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text(

                          user['name'],
                          style: TextStyle(fontWeight: FontWeight.bold),

                        ),
                        subtitle: Text(user['email']),
                        onTap: () async {
                          // data i need
                          String name;
                          String id=FirebaseAuth.instance.currentUser!.uid;
                          String otherName=user['name'];
                          String otherId=user['uid'];
                         name=await FirebaseFirestore.instance.collection("users").doc(id).get().then((value) => value.data()!['name'],);

                         // add on
                         DocumentReference ref=await FirebaseFirestore.instance.collection("chat_rooms").add({
                            "participants_id":[
                              id,otherId
                            ],
                            "participants_name":[
                              name,otherName
                            ]





                          });








                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              ChatRoomScreen(

                                roomId: ref.id,
                                peerName: otherName,
                              ),
                            ),
                          );
                        }


                    );
                  }
              );
            })

              );
            }
            } //ListView(
//   children: [
//     ListTile(
//       leading: const CircleAvatar(
//         radius: 25,
//         backgroundColor: Color(0xFF25D366),
//         child: Icon(Icons.person, color: Colors.white),
//       ),
//       title: const Text(
//         'Flutter Developer',
//         style: TextStyle(fontWeight: FontWeight.bold),
//       ),
//       subtitle: const Text('dev@ieee.com'),
//       onTap: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (_) => const ChatRoomScreen(
//               roomId: "dummy_room_id",
//               peerName: 'Flutter Developer',
//             ),
//           ),
//         );
//       },
//     ),
//   ],
// ),
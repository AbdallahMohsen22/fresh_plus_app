import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../database/my_database.dart';
import '../../models/models/my_user.dart';

class ShowUser extends StatefulWidget {
  String cityId;
  ShowUser(this.cityId);
  @override
  State<ShowUser> createState() => _ShowUserState();
}

class _ShowUserState extends State<ShowUser> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar() ,
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder <QuerySnapshot <MyUser>> (
              stream:MyDataBase.getUsersCollections().where('cityID', isEqualTo: widget.cityId).snapshots(),
              builder: (buildContext, snapshot){
                if(snapshot.connectionState==ConnectionState.waiting){
                  return const Center(child: CircularProgressIndicator(),);
                }
                if(snapshot.hasError){
                  return const Center(child: Column(
                    children: [
                      Text('Loading Error... ,'
                          'Try Again Later ') ,

                    ],
                  ),);
                }

                var posts=snapshot.data?.docs.map((doc) => doc.data()).toList();

                return ListView.builder(
                  physics:const BouncingScrollPhysics(),
                  itemBuilder: (_,index) {
                    return UserItem( posts![index]);
                  },
                  itemCount: posts?.length??0,
                );
              },
            ),
          )
        ],
      ),

    );
  }



}




class UserItem extends StatefulWidget {

  MyUser user;
  UserItem(this.user);

  @override
  State<UserItem> createState() => _UserItemState();
}

class _UserItemState extends State<UserItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        ///navigateTo(context, screens);
      },
      child:  Card(
        elevation: 4.0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    '${widget.user.fullName}',style: TextStyle(
                      color: Colors.green,
                    fontSize: 20.0
                  ),
                  ),

                  Spacer(),

                  Text(
                      '${widget.user.cityName}',
                      style: TextStyle(
                      fontSize: 15
                  ),
                  )
                ],
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text(
                    '${widget.user.email}',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}


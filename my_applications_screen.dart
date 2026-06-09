import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../theme/qpsg_widgets.dart';

class MyApplicationsScreen extends StatelessWidget{ const MyApplicationsScreen({super.key}); @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('My Applications')),body:GradientShell(child:StreamBuilder(stream:FirestoreService.myApplications(),builder:(c,s){if(!s.hasData)return const Center(child:CircularProgressIndicator());return ListView(padding:const EdgeInsets.all(18),children:s.data!.docs.map((d){final x=d.data() as Map<String,dynamic>;return Padding(padding:const EdgeInsets.only(bottom:12),child:PremiumCard(child:ListTile(title:Text(x['jobTitle']??''),subtitle:Text('Status: ${x['status']??'New'} • ${x['jobLocation']??''}'))));}).toList());})));}

import 'package:flutter/material.dart';
import '../../models/job_model.dart';
import '../../services/firestore_service.dart';
import '../../theme/qpsg_widgets.dart';

class PostJobScreen extends StatefulWidget{ const PostJobScreen({super.key}); @override State<PostJobScreen> createState()=>_PostJobScreenState(); }
class _PostJobScreenState extends State<PostJobScreen>{ final c=<String,TextEditingController>{for(final k in ['title','location','department','experience','jobType','salary','skills','qualification','description']) k:TextEditingController()}; bool featured=false;
Future<void> save()async{final job=JobModel(id:'',title:c['title']!.text,location:c['location']!.text,department:c['department']!.text,experience:c['experience']!.text,jobType:c['jobType']!.text,salary:c['salary']!.text,description:c['description']!.text,skills:c['skills']!.text,qualification:c['qualification']!.text,status:'Active',featured:featured,postedAt:DateTime.now()); await FirestoreService.saveJob(job); if(mounted)Navigator.pop(context);} 
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Post New Job')),body:GradientShell(child:ListView(padding:const EdgeInsets.all(18),children:[PremiumCard(child:Column(children:[...c.entries.map((e)=>Padding(padding:const EdgeInsets.only(bottom:12),child:TextField(controller:e.value,maxLines:e.key=='description'?5:1,decoration:InputDecoration(labelText:e.key)))),SwitchListTile(value:featured,onChanged:(v)=>setState(()=>featured=v),title:const Text('Featured Job')),SizedBox(width:double.infinity,child:ElevatedButton.icon(onPressed:save,icon:const Icon(Icons.publish),label:const Text('Publish Job')))]))])));}

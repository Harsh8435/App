import 'package:flutter/material.dart';
import '../../models/job_model.dart';
import '../../services/firestore_service.dart';
import '../../theme/qpsg_widgets.dart';

class JobDetailScreen extends StatelessWidget { final JobModel job; const JobDetailScreen({super.key,required this.job});
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(job.title)),body:GradientShell(child:ListView(padding:const EdgeInsets.all(18),children:[PremiumCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Text(job.title,style:const TextStyle(fontSize:26,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('${job.location} • ${job.department} • ${job.experience}'),const Divider(height:28),Text('Skills: ${job.skills}',style:const TextStyle(fontWeight:FontWeight.w700)),const SizedBox(height:10),Text('Qualification: ${job.qualification}'),const SizedBox(height:10),Text(job.description),const SizedBox(height:20),SizedBox(width:double.infinity,child:ElevatedButton.icon(onPressed:()async{await FirestoreService.applyToJob(job); if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Application submitted to QPSG admin.')));},icon:const Icon(Icons.send),label:const Text('Apply Now')))
]))])));}

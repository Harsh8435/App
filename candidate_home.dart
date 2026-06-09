import 'package:flutter/material.dart';
import '../../models/job_model.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/qpsg_widgets.dart';
import 'job_detail_screen.dart';
import 'profile_screen.dart';
import 'my_applications_screen.dart';

class CandidateHome extends StatefulWidget { const CandidateHome({super.key}); @override State<CandidateHome> createState()=>_CandidateHomeState(); }
class _CandidateHomeState extends State<CandidateHome>{ final search=TextEditingController(); String q='';
@override Widget build(BuildContext context)=>Scaffold(body:GradientShell(child:SafeArea(child:ListView(padding:const EdgeInsets.all(18),children:[
  Row(children:[Expanded(child:QpsgHeader(title:'QPSG Jobs',subtitle:'Search verified staffing, healthcare, IT and non-IT openings.')), IconButton(onPressed:()=>AuthService.logout(),icon:const Icon(Icons.logout))]), const SizedBox(height:16),
  TextField(controller:search,onChanged:(v)=>setState(()=>q=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search title, location, skills...')), const SizedBox(height:12),
  Row(children:[Expanded(child:OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ProfileScreen())),icon:const Icon(Icons.person),label:const Text('Profile'))), const SizedBox(width:10), Expanded(child:OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const MyApplicationsScreen())),icon:const Icon(Icons.track_changes),label:const Text('Applications')))]), const SizedBox(height:14),
  StreamBuilder<List<JobModel>>(stream:FirestoreService.jobs(search:q),builder:(c,s){ if(!s.hasData)return const Center(child:CircularProgressIndicator()); final jobs=s.data!; return Column(children:jobs.map((j)=>Padding(padding:const EdgeInsets.only(bottom:14),child:PremiumCard(child:ListTile(contentPadding:EdgeInsets.zero,title:Text(j.title,style:const TextStyle(fontWeight:FontWeight.w800)),subtitle:Text('${j.location} • ${j.experience} • ${j.jobType}\n${j.skills}',maxLines:2),trailing:const Icon(Icons.arrow_forward_ios),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>JobDetailScreen(job:j))))))).toList());})
])))); }

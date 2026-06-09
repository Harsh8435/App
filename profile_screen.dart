import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../theme/qpsg_widgets.dart';

class ProfileScreen extends StatefulWidget { const ProfileScreen({super.key}); @override State<ProfileScreen> createState()=>_ProfileScreenState(); }
class _ProfileScreenState extends State<ProfileScreen>{ final c=<String,TextEditingController>{for(final k in ['name','phone','location','skills','experience','currentCtc','expectedCtc','noticePeriod','resumeUrl']) k:TextEditingController()}; bool loading=false;
Future<void> upload()async{final r=await FilePicker.platform.pickFiles(type:FileType.custom,allowedExtensions:['pdf','doc','docx']); if(r?.files.single.path==null)return; setState(()=>loading=true); final url=await FirestoreService.uploadResume(File(r!.files.single.path!)); c['resumeUrl']!.text=url; setState(()=>loading=false);} 
Future<void> save()async{setState(()=>loading=true); await FirestoreService.updateProfile({for(final e in c.entries)e.key:e.value.text}); setState(()=>loading=false); if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Profile updated.')));} 
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Candidate Profile')),body:GradientShell(child:ListView(padding:const EdgeInsets.all(18),children:[PremiumCard(child:Column(children:[...c.entries.where((e)=>e.key!='resumeUrl').map((e)=>Padding(padding:const EdgeInsets.only(bottom:12),child:TextField(controller:e.value,decoration:InputDecoration(labelText:e.key)))),Row(children:[Expanded(child:OutlinedButton.icon(onPressed:upload,icon:const Icon(Icons.upload_file),label:const Text('Upload Resume'))),const SizedBox(width:10),Expanded(child:ElevatedButton(onPressed:loading?null:save,child:Text(loading?'Saving...':'Save Profile')))]), if(c['resumeUrl']!.text.isNotEmpty) Text(c['resumeUrl']!.text,maxLines:1,overflow:TextOverflow.ellipsis)]))]))); }

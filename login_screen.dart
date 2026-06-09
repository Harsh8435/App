import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../theme/qpsg_widgets.dart';

class LoginScreen extends StatefulWidget { const LoginScreen({super.key}); @override State<LoginScreen> createState()=>_LoginScreenState(); }
class _LoginScreenState extends State<LoginScreen>{
  final email=TextEditingController(), pass=TextEditingController(), name=TextEditingController(); bool register=false, loading=false;
  Future<void> submit() async { setState(()=>loading=true); try { register ? await AuthService.register(name.text,email.text,pass.text) : await AuthService.login(email.text,pass.text); } catch(e){ if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))); } finally { if(mounted) setState(()=>loading=false); }}
  @override Widget build(BuildContext context)=>Scaffold(body:GradientShell(child:SafeArea(child:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(22),child:Column(children:[
    const QpsgHeader(title:'Find Better Careers',subtitle:'Premium QPSG job portal for verified openings, profile management and fast applications.'), const SizedBox(height:22),
    PremiumCard(child:Column(children:[
      Text(register?'Create Candidate Account':'Welcome Back',style:const TextStyle(fontSize:24,fontWeight:FontWeight.w800)), const SizedBox(height:18),
      if(register) TextField(controller:name,decoration:const InputDecoration(labelText:'Full Name')), if(register) const SizedBox(height:12),
      TextField(controller:email,decoration:const InputDecoration(labelText:'Email Address')), const SizedBox(height:12),
      TextField(controller:pass,obscureText:true,decoration:const InputDecoration(labelText:'Password')), const SizedBox(height:18),
      SizedBox(width:double.infinity,child:ElevatedButton(onPressed:loading?null:submit,child:Text(loading?'Please wait...': register?'Register':'Login'))),
      TextButton(onPressed:()=>setState(()=>register=!register), child:Text(register?'Already have account? Login':'New candidate? Register'))
    ]))
  ]))))));
}

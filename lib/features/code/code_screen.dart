import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/data/github_service.dart';
import 'package:portfolio/data/model/github_user.dart';

class CodeScreen extends StatefulWidget {
  const CodeScreen({super.key});

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  late Future<GithubUser> _user;
  @override
  void initState() {
    super.initState();
    _user = GithubService().fetchApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lime,
      body: FutureBuilder(
        future: _user,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Something went wrong! ${snapshot.error}'),
            );
          }
          if (snapshot.hasData) {
            final user = snapshot.data;
            return Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    
                    radius: 40,
                    child: Image.network(user!.avatarUrl),
                  ),
                  SizedBox(height: 20),
                  Text(user.login, style: AppTextStyle.body),
                  Text('${user.repos}'),
                ],
              ),
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}

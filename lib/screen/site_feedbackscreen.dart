import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/sevices/site_feedback%20api.dart';
import 'package:flutter_ecommerce_app/about/models/site_feedback%20model.dart';

class SiteFeedbackScreen extends StatefulWidget {
  const SiteFeedbackScreen({super.key});

  @override
  State<SiteFeedbackScreen> createState() => _SiteFeedbackScreenState();
}

class _SiteFeedbackScreenState extends State<SiteFeedbackScreen> {
   late Future<List<SiteFeedback>> _feedbackFuture;

  @override
  void initState() {
    super.initState();
    final token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU3MzkyMzc2LCJpYXQiOjE3NTczMDU5NzYsImp0aSI6IjU2YmU5OGE3ZjM5ZDQ1NTA4NmZkNDlkNGRjODM4YzNlIiwidXNlcl9pZCI6IjkifQ.Hu7WF6Cu_U6Oyta_k-8JAhLGU7lvRei7bfBSLpWahJk';
  _feedbackFuture = SiteFeedbackservice.fetchGroups(token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Site Feedback')),
      body: FutureBuilder<List<SiteFeedback>>(
        future: _feedbackFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No feedback found.'));
          }

          final feedbacks = snapshot.data!;
          return ListView.builder(
            itemCount: feedbacks.length,
            itemBuilder: (context, index) {
              final fb = feedbacks[index];
              return ListTile(
                title: Text(fb.title),
                subtitle: Text(fb.message),
                trailing: Text(fb.status),
              );
            },
          );
        },
      ),
    );
  }
}

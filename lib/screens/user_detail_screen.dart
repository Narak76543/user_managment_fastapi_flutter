import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import 'edit_user_screen.dart';

class UserDetailScreen extends StatefulWidget {
  final int userId;

  const UserDetailScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  final ApiService _apiService = ApiService();
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final user = await _apiService.getUser(widget.userId);
      setState(() {
        _user = user;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        actions: [
          if (_user != null)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditUserScreen(user: _user!),
                  ),
                );
                if (result == true) {
                  _loadUser(); // Reload user data
                }
              },
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text('Error: $_errorMessage'));
    }

    if (_user == null) {
      return const Center(child: Text('User not found'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // User Image
          if (_user!.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(75),
              child: Image.network(
                ApiService.getImageUrl(_user!.imageUrl),
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return CircleAvatar(
                    radius: 75,
                    child: Text(_user!.name[0].toUpperCase(),
                        style: const TextStyle(fontSize: 48)),
                  );
                },
              ),
            )
          else
            CircleAvatar(
              radius: 75,
              child: Text(_user!.name[0].toUpperCase(),
                  style: const TextStyle(fontSize: 48)),
            ),
          const SizedBox(height: 24),

          // User Info Cards
          _buildInfoCard(Icons.person, 'Name', _user!.name),
          _buildInfoCard(Icons.email, 'Email', _user!.email),
          _buildInfoCard(Icons.phone, 'Phone',
              _user!.phoneNumber ?? 'Not provided'),
          _buildInfoCard(Icons.work, 'Job', _user!.job),
          _buildInfoCard(Icons.tag, 'ID', _user!.id.toString()),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
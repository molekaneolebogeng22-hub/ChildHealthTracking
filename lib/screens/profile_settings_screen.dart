import 'package:child_health_tracking/services/auth_state.dart';
import 'package:child_health_tracking/services/image_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';

class ProfileSettingsScreen extends StatefulWidget {
  final String? profileImageUrl;

  const ProfileSettingsScreen({super.key, this.profileImageUrl});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final Color primaryBlue = const Color(0xFF4A90E2);
  final Color lightBlue = const Color(0xFFE3F2FD);
  final Color textDark = const Color(0xFF2C3E50);
  final Color textLight = const Color(0xFF7F8C8D);

  final ImageService _imageService = ImageService();
  String? _profileImagePath;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _profileImagePath = widget.profileImageUrl;
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final imagePath = await _imageService.getProfileImage();
    if (mounted) {
      setState(() {
        _profileImagePath = imagePath;
      });
    }
  }

  Future<void> _pickImageFromGallery() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final imagePath = await _imageService.pickImageFromGallery();
      if (imagePath != null && mounted) {
        await _saveImage(imagePath);
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick image: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _takePhotoWithCamera() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final imagePath = await _imageService.takePhotoWithCamera();
      if (imagePath != null && mounted) {
        await _saveImage(imagePath);
      }
    } catch (e) {
      _showErrorSnackBar('Failed to take photo: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _saveImage(String imagePath) async {
    try {
      // Use saveProfileImageLocally instead of uploadProfileImage
      final savedPath = await _imageService.saveProfileImageLocally(imagePath);
      if (savedPath != null && mounted) {
        setState(() {
          _profileImagePath = savedPath;
        });

        // Show success message
        _showSuccessSnackBar('Profile picture updated successfully!');

        // Notify parent that profile image was updated
        if (mounted) {
          Navigator.pop(context, true);
        }
      } else {
        _showErrorSnackBar('Failed to save profile picture');
      }
    } catch (e) {
      _showErrorSnackBar('Failed to save image: $e');
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Image Source'),
        content: const Text('Select where you want to pick the image from'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _pickImageFromGallery();
            },
            child: const Text('Gallery'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _takePhotoWithCamera();
            },
            child: const Text('Camera'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _showSuccessSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _removeProfileImage() async {
    try {
      await _imageService.deleteProfileImage();
      if (mounted) {
        setState(() {
          _profileImagePath = null;
        });
        _showSuccessSnackBar('Profile picture removed');
        Navigator.pop(context, true);
      }
    } catch (e) {
      _showErrorSnackBar('Failed to remove profile picture: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = Provider.of<AuthState>(context);
    final currentUser = authState.currentUser;
    final userName = currentUser?.email?.split('@').first ?? 'User';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Profile Settings',
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Profile Header with Editable Picture
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: primaryBlue,
                                  width: 3,
                                ),
                              ),
                              child: _profileImagePath != null
                                  ? ClipOval(
                                      child: Image.file(
                                        File(_profileImagePath!),
                                        width: 100,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return CircleAvatar(
                                                backgroundColor: primaryBlue,
                                                radius: 50,
                                                child: Text(
                                                  userName
                                                      .substring(0, 1)
                                                      .toUpperCase(),
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 32,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              );
                                            },
                                      ),
                                    )
                                  : CircleAvatar(
                                      backgroundColor: primaryBlue,
                                      radius: 50,
                                      child: Text(
                                        userName.substring(0, 1).toUpperCase(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: _isLoading
                                    ? null
                                    : _showImageSourceDialog,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: primaryBlue,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Colors.white,
                                                ),
                                          ),
                                        )
                                      : const Icon(
                                          Icons.camera_alt,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentUser?.email ?? 'No email',
                          style: TextStyle(fontSize: 14, color: textLight),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: lightBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Parent Account',
                            style: TextStyle(
                              fontSize: 12,
                              color: primaryBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Settings Options
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingsItem(
                          icon: Icons.person_outline,
                          title: 'Personal Information',
                          subtitle: 'Update your personal details',
                          onTap: () {
                            _showComingSoonMessage();
                          },
                        ),
                        _buildDivider(),
                        _buildSettingsItem(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          subtitle: 'Manage your notification preferences',
                          onTap: () {
                            _showComingSoonMessage();
                          },
                        ),
                        _buildDivider(),
                        _buildSettingsItem(
                          icon: Icons.security_outlined,
                          title: 'Privacy & Security',
                          subtitle: 'Control your privacy settings',
                          onTap: () {
                            _showComingSoonMessage();
                          },
                        ),
                        _buildDivider(),
                        _buildSettingsItem(
                          icon: Icons.people_outline,
                          title: 'Manage Guardians',
                          subtitle: 'Add or remove guardians for your children',
                          onTap: _showManageGuardians,
                        ),
                        _buildDivider(),
                        _buildSettingsItem(
                          icon: Icons.help_outline,
                          title: 'Help & Support',
                          subtitle: 'Get help and contact support',
                          onTap: () {
                            _showComingSoonMessage();
                          },
                        ),
                        _buildDivider(),
                        _buildSettingsItem(
                          icon: Icons.info_outline,
                          title: 'About',
                          subtitle: 'App version and information',
                          onTap: () {
                            _showComingSoonMessage();
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _profileImagePath == null || _isLoading
                              ? null
                              : _removeProfileImage,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          icon: Icon(
                            Icons.delete_outline,
                            color: _profileImagePath == null
                                ? Colors.grey.shade400
                                : Colors.grey,
                          ),
                          label: Text(
                            'Remove Photo',
                            style: TextStyle(
                              fontSize: 16,
                              color: _profileImagePath == null
                                  ? Colors.grey.shade400
                                  : Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isLoading
                              ? null
                              : () => Navigator.pop(context, true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isLoading
                                ? Colors.grey
                                : primaryBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(Icons.check, size: 20),
                          label: _isLoading
                              ? const Text(
                                  'Saving...',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : const Text(
                                  'Save Changes',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : () => _logout(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.withOpacity(0.1),
                        foregroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.logout, size: 20),
                      label: const Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  void _showComingSoonMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This feature is coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showManageGuardians() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Manage Guardians'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              _buildGuardianItem(
                'Sarah Johnson',
                'sarah.j@email.com',
                'Active',
              ),
              _buildGuardianItem('Mike Chen', 'mike.chen@email.com', 'Pending'),
              _buildGuardianItem('Emily Davis', 'emily.d@email.com', 'Active'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: _addNewGuardian,
            child: const Text('Add Guardian'),
          ),
        ],
      ),
    );
  }

  Widget _buildGuardianItem(String name, String email, String status) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: primaryBlue,
        child: Text(
          name.substring(0, 1),
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text(name),
      subtitle: Text(email),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: status == 'Active'
              ? Colors.green.shade100
              : Colors.orange.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          style: TextStyle(
            color: status == 'Active' ? Colors.green : Colors.orange,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      onTap: () {
        _showComingSoonMessage();
      },
    );
  }

  void _addNewGuardian() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Guardian'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Relationship',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Add guardian logic here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Guardian invitation sent!')),
              );
            },
            child: const Text('Send Invitation'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: lightBlue,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: primaryBlue, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 14, color: textLight),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: textLight),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: Colors.grey.shade200),
    );
  }

  void _logout(BuildContext context) async {
    final authState = Provider.of<AuthState>(context, listen: false);
    await authState.signOut();
  }
}

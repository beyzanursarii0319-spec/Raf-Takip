import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constant/enum/user_role_enum.dart';
import '../../model/user_model.dart';
import '../../viewmodel/usermanagment/user_managment_view_model.dart';

class UserManagementView extends StatefulWidget {
  const UserManagementView({super.key});

  @override
  State<UserManagementView> createState() => _UserManagementViewState();
}

class _UserManagementViewState extends State<UserManagementView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<UserManagementViewModel>().fetchUsers());
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<UserManagementViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Personel Yönetimi")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserDialog(context, viewModel),
        child: const Icon(Icons.person_add),
      ),
      body: viewModel.isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: viewModel.allUsers.length,
            itemBuilder: (context, index) {
              final user = viewModel.allUsers[index];
              return Card(
                color: user.role == UserRole.admin ? const Color.fromARGB(255, 233, 123, 59) : const Color.fromARGB(235, 253, 214, 169),
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.orange.shade100, child: Text(user.name[0])),
                  title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${user.email}\nYetki: ${user.role.name.toUpperCase()}"),
                  trailing:user.role == UserRole.admin ? null  : IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed:user.role == UserRole.admin ? null : () => _confirmDelete(context, viewModel, user),
                  ),
                ),
              );
            },
          ),
    );
  }
}
void _showAddUserDialog(BuildContext context, UserManagementViewModel vm) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    UserRole selectedRole = UserRole.assistant;

    showDialog(
      context: context,
      barrierDismissible: false, // Yanlışlıkla kapanmasın
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Yeni Personel Ekle"),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildTextField(nameController, "Ad Soyad", Icons.person, false),
                  _buildTextField(emailController, "E-posta", Icons.email, false),
                  _buildTextField(passwordController, "Şifre", Icons.lock, true),
                  const SizedBox(height: 15),
                  DropdownButtonFormField<UserRole>(
                    initialValue: selectedRole,
                    decoration: const InputDecoration(labelText: "Yetki Seviyesi"),
                    items: UserRole.values.map((r) => DropdownMenuItem(
                      value: r, child: Text(r.name.toUpperCase()))).toList(),
                    onChanged: (val) => setDialogState(() => selectedRole = val!),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("İptal")),
            ElevatedButton(
              onPressed: vm.isLoading ? null : () async {
                if (formKey.currentState!.validate()) {
                  await vm.createStaff(
                    name: nameController.text.trim(),
                    email: emailController.text.trim(),
                    password: passwordController.text,
                    role: selectedRole,
                  );
                  if (context.mounted) Navigator.pop(context);
                }
              },
              child: vm.isLoading 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text("Kaydet"),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon, bool isPass) {
    return TextFormField(
      controller: ctrl,
      obscureText: isPass,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      validator: (value) {
        if (value == null || value.isEmpty) return "Bu alan zorunludur";
        if (label == "E-posta" && !value.contains("@")) return "Geçersiz e-posta";
        if (isPass && value.length < 6) return "Şifre en az 6 karakter olmalı";
        return null;
      },
    );
  }
  // --- SİLME ONAYI ---
  void _confirmDelete(BuildContext context, UserManagementViewModel vm, UserModel user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Personeli Sil"),
        content: Text("${user.name} isimli personeli silmek istediğinize emin misiniz? Bu işlem geri alınamaz."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Vazgeç")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: user.role == UserRole.admin ? null : () {
              vm.deleteUser(user.uid);
              Navigator.pop(context);
            },
            child: const Text("Evet, Sil", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

import 'dart:io';
import 'package:code/core/route/app_routes.dart';
import 'package:code/core/util/helper_method.dart';
import 'package:code/features/auth/bloc/signout_bloc.dart';
import 'package:code/features/auth/bloc/signout_event.dart';
import 'package:code/features/auth/bloc/signout_state.dart';
import 'package:code/features/profile/data/bloc/profile_bloc.dart';
import 'package:code/features/profile/data/bloc/profile_event.dart';
import 'package:code/features/profile/data/bloc/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? selectedImage;
  Future<void> pickProfileImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null || !mounted) return;

    final file = File(image.path);

    setState(() {
      selectedImage = file;
    });

    try {
      final String imageUrl = await HelperMethod.uploadImage(file);

      if (!mounted) return;

      context.read<ProfileBloc>().add(
        AddProfileImageEvent(imageUrl: imageUrl),
      );
    } catch (e) {
      debugPrint('Profile image upload failed: $e');
    }
  }
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Scaffold(
      backgroundColor: cs.surface,
      body: BlocListener<SignoutBloc, SignoutState>(
        listener: (context, state) {
          if (state is SignOutSuccess) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
                  (route) => false,
            );
          }
          if (state is SignOutError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            // ---------------- LOADING ----------------
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // ---------------- ERROR ----------------
            if (state is ProfileErorr) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: cs.error.withOpacity(.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.error_outline,
                            size: 44, color: cs.error),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: cs.onSurface),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => context
                            .read<ProfileBloc>()
                            .add(GetProfileEvent()),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            // ---------------- LOADED ----------------
            if (state is ProfileLoaded) {
              final user = state.user;

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  children: [
                    // ===== HEADER + STATS =====
                    SizedBox(
                      height: 330,
                      child: Stack(
                        children: [
                          // gradient header
                          Container(
                            height: 260,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  cs.primary,
                                  Color.lerp(cs.primary, Colors.black, .25)!,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(32),
                                bottomRight: Radius.circular(32),
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  right: -40,
                                  top: -40,
                                  child: CircleAvatar(
                                    radius: 90,
                                    backgroundColor:
                                    Colors.white.withOpacity(.08),
                                  ),
                                ),
                                Positioned(
                                  left: -30,
                                  bottom: 10,
                                  child: CircleAvatar(
                                    radius: 55,
                                    backgroundColor:
                                    Colors.white.withOpacity(.07),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // title row + avatar + name
                          SafeArea(
                            bottom: false,
                            child: Padding(
                              padding:
                              const EdgeInsets.fromLTRB(20, 8, 12,0),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'My Profile',
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          color: cs.onPrimary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        onPressed: () {
                                         Navigator.pushNamed(context,AppRoutes.setting);
                                        },
                                        icon: Icon(
                                          Icons.settings_outlined,
                                          color: cs.onPrimary,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // avatar with edit badge
                                  Stack(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: cs.onPrimary,
                                        ),
                                        child: ClipOval(
                                          child:user.imageUrl!=null ? Image.network(user.imageUrl!,height: 84,width: 84,fit: BoxFit.cover) : selectedImage !=null ? Image.file(selectedImage!, height: 84,width: 84,fit: BoxFit.cover) :ClipOval(
                                            child:Container(
                                              width: 84,
                                              height: 84,
                                              color:
                                              cs.primary.withOpacity(.15),
                                              child: Icon(Icons.person,
                                                  size: 44,
                                                  color: cs.primary),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 0,
                                        bottom: 2,
                                        child: Container(
                                          height: 25,
                                          width: 25,
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: cs.surface,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(.2),
                                                blurRadius: 6,
                                              ),
                                            ],
                                          ),
                                          child: IconButton(onPressed: () {
                                            pickProfileImage();
                                            HelperMethod.show_toast('Upload Profile');
                                          },
                                           icon: Icon(Icons.edit, color: cs.primary),
                                            iconSize: 12, // Icon size
                                            padding: EdgeInsets.zero,
                                            constraints: BoxConstraints(
                                              minWidth: 30,
                                              minHeight: 30,
                                            ),

                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),
                                  Text(
                                    user.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                    theme.textTheme.titleLarge?.copyWith(
                                      color: cs.onPrimary,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    user.email,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: cs.onPrimary.withOpacity(.85),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // stats card (overlaps header)
                          Positioned(
                            left: 20,
                            right: 20,
                            bottom: 10,
                            child: Container(
                              padding:
                              const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: cs.surface,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                    color: cs.onSurface.withOpacity(.06)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(
                                      theme.brightness == Brightness.dark
                                          ? .25
                                          : .08,
                                    ),
                                    blurRadius: 14,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  _stat(context, '12', 'Orders'),
                                  _divider(context),
                                  _stat(context, '5', 'Favorites'),
                                  _divider(context),
                                  _stat(context, '8', 'Reviews'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ===== ACCOUNT =====
                    _sectionLabel(context, 'Account'),
                    _menuGroup(context, [
                      _MenuData(
                        icon: Icons.shopping_bag_outlined,
                        title: 'My Orders',
                        color: const Color(0xFFFF7A18),
                        onTap: () {
                          Navigator.pushNamed(context,AppRoutes.my_order);
                        },
                      ),
                      _MenuData(
                        icon: Icons.favorite_border,
                        title: 'Favorites',
                        color: const Color(0xFFE91E63),
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.favourite);
                        },
                      ),
                      _MenuData(
                        icon: Icons.credit_card_outlined,
                        title: 'Payment Methods',
                        color: const Color(0xFF3F51B5),
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.payment_method);
                        },
                      ),
                    ]),

                    const SizedBox(height: 18),

                    // ===== SUPPORT =====
                    _sectionLabel(context, 'Support'),
                    _menuGroup(context, [
                      _MenuData(
                        icon: Icons.help_outline,
                        title: 'Help & Support',
                        color: const Color(0xFF009688),
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.help_support);
                        },
                      ),
                      _MenuData(
                        icon: Icons.info_outline,
                        title: 'About Us',
                        color: const Color(0xFF607D8B),
                        onTap: () {
                          Navigator.pushNamed(context,AppRoutes.about_us);
                        },
                      ),
                    ]),

                    const SizedBox(height: 22),

                    // ===== LOGOUT =====
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          onPressed: () => _confirmLogout(context),
                          icon: Icon(Icons.logout, color: cs.error, size: 20),
                          label: Text(
                            'Logout',
                            style: TextStyle(
                              color: cs.error,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: cs.error.withOpacity(.5)),
                            backgroundColor: cs.error.withOpacity(.06),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),
                    Text(
                      'Version 1.0.0',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: cs.onSurface.withOpacity(.4),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  // ---------------- logout dialog ----------------

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<SignoutBloc>().add(SignOut());
            },
            child: Text(
              'Logout',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- widgets ----------------

  Widget _stat(BuildContext context, String value, String label) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: cs.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurface.withOpacity(.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    return Container(
      width: 1,
      height: 30,
      color: Theme.of(context).colorScheme.onSurface.withOpacity(.1),
    );
  }

  Widget _sectionLabel(BuildContext context, String text) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface.withOpacity(.5),
          ),
        ),
      ),
    );
  }

  Widget _menuGroup(BuildContext context, List<_MenuData> items) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.onSurface.withOpacity(.07)),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(theme.brightness == Brightness.dark ? .18 : .05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          final isLast = i == items.length - 1;
          return Column(
            children: [
              InkWell(
                borderRadius: BorderRadius.vertical(
                  top: i == 0 ? const Radius.circular(18) : Radius.zero,
                  bottom: isLast ? const Radius.circular(18) : Radius.zero,
                ),
                onTap: item.onTap,
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: item.color.withOpacity(.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, size: 20, color: item.color),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          item.title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: cs.onSurface,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 22,
                        color: cs.onSurface.withOpacity(.4),
                      ),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                Divider(
                  height: 1,
                  indent: 62,
                  color: cs.onSurface.withOpacity(.08),
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _MenuData {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _MenuData({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });
}

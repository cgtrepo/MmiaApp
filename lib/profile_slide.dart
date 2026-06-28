import 'package:flutter/material.dart';
import 'theme.dart';

/// Third carousel slide: artisan profile.
class ProfileSlide extends StatelessWidget {
  const ProfileSlide({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MmiaColors.creamBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile photo
              Center(
                child: Stack(
                  children: [
                    // ===================================================
                    // PHOTO PLACEHOLDER — swap for the real profile photo.
                    // That image contains a real person, so it isn't
                    // included here. To use your own (rights-cleared)
                    // photo:
                    // 1. Put profile_photo.png in assets/images/
                    // 2. Replace the Container below with a CircleAvatar
                    //    using:
                    //    backgroundImage:
                    //      AssetImage('assets/images/profile_photo.png'),
                    // ===================================================
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        color: MmiaColors.darkBrown.withOpacity(0.1),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 64,
                        color: MmiaColors.mediumBrown,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: MmiaColors.darkBrown,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Center(
                child: Text(
                  'Adjovi Koffi',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: MmiaColors.darkBrown,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.handyman_outlined,
                        size: 16, color: MmiaColors.mediumBrown),
                    SizedBox(width: 6),
                    Text(
                      'Artisan Sculpteur',
                      style: TextStyle(color: MmiaColors.mediumBrown),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_outlined,
                        size: 16, color: MmiaColors.mediumBrown),
                    SizedBox(width: 6),
                    Text(
                      'Porto-Novo, Bénin',
                      style: TextStyle(color: MmiaColors.mediumBrown),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Stats row
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: MmiaColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _statColumn('128', 'Produits'),
                    _verticalDivider(),
                    _statColumn('215', 'Abonnés'),
                    _verticalDivider(),
                    _statColumn('48', 'Avis'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'À propos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: MmiaColors.darkBrown,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Passionné par l'art de la sculpture sur bois, je crée des "
                'œuvres authentiques inspirées de notre culture et de nos '
                'traditions.',
                style: TextStyle(
                  color: MmiaColors.mediumBrown,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.mail_outline, color: Colors.white),
                  label: const Text(
                    'Contacter',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MmiaColors.mediumBrown,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialIcon(Icons.chat),
                  const SizedBox(width: 16),
                  _socialIcon(Icons.phone),
                  const SizedBox(width: 16),
                  _socialIcon(Icons.facebook),
                  const SizedBox(width: 16),
                  _socialIcon(Icons.camera_alt_outlined),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statColumn(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: MmiaColors.darkBrown,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: MmiaColors.mediumBrown,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 32,
      color: Colors.black12,
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: MmiaColors.darkBrown,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}

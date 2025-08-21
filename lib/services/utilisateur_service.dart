import 'package:flutter/material.dart';
import 'package:tmsflow_web/services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isSidebarExpanded = false;

  void _logout() {
    AuthService.logout();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // MENU LATERAL
          NavigationRail(
            extended: isSidebarExpanded,
            backgroundColor: const Color(0xFF1a237e),
            selectedIconTheme: const IconThemeData(color: Colors.white),
            selectedLabelTextStyle: const TextStyle(color: Colors.white),
            unselectedIconTheme: const IconThemeData(color: Colors.white70),
            unselectedLabelTextStyle:
            const TextStyle(color: Colors.white70),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.local_shipping),
                label: Text('Tournées'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assignment),
                label: Text('Positions'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt),
                label: Text('Factures'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people),
                label: Text('Utilisateurs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.local_shipping_outlined),
                label: Text('Camions'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_pin),
                label: Text('Chauffeurs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.list_alt),
                label: Text('Logs'),
              ),
            ],
            selectedIndex: 0,
            onDestinationSelected: (int index) {
              // Navigation interne (à faire)
            },
            leading: Column(
              children: [
                const SizedBox(height: 16),
                IconButton(
                  icon: Icon(
                    isSidebarExpanded ? Icons.chevron_left : Icons.chevron_right,
                    color: Colors.white,
                  ),
                  onPressed: () => setState(() => isSidebarExpanded = !isSidebarExpanded),
                  tooltip: 'Replier/Déplier',
                ),
              ],
            ),
          ),

          // ZONE PRINCIPALE
          Expanded(
            child: Column(
              children: [
                // BARRE DE MENU DU HAUT
                Container(
                  height: 64,
                  color: const Color(0xFF1a237e),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'TMSflow',
                        style: TextStyle(color: Colors.white, fontSize: 24),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.account_circle, color: Colors.white),
                            tooltip: 'Mon profil',
                            onPressed: () {
                              // Aller à la page profil
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.logout, color: Colors.white),
                            tooltip: 'Se déconnecter',
                            onPressed: _logout,
                          )
                        ],
                      )
                    ],
                  ),
                ),

                // CONTENU ACTUEL DE LA PAGE
                const Expanded(
                  child: Center(
                    child: Text('Bienvenue sur le tableau de bord TMSflow'),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

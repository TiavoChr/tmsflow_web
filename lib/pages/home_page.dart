import 'package:flutter/material.dart';
import 'package:tmsflow_web/services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isSidebarExpanded = false;
  int selectedIndex = 0;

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
          // MENU LATERAL GAUCHE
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
                icon: Icon(Icons.people),
                label: Text('Utilisateurs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.local_shipping),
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
            selectedIndex: null,
            onDestinationSelected: (int index) {
              // À faire plus tard : navigation verticale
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

          // CONTENU PRINCIPAL
          Expanded(
            child: Column(
              children: [
                // BARRE DU HAUT
                Container(
                  height: 64,
                  color: const Color(0xFF1a237e),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'TMSflow',
                            style: TextStyle(color: Colors.white, fontSize: 24),
                          ),
                          const SizedBox(width: 32),
                          TextButton(
                            onPressed: () => setState(() => selectedIndex = 0),
                            child: const Text('Positions', style: TextStyle(color: Colors.white)),
                          ),
                          TextButton(
                            onPressed: () => setState(() => selectedIndex = 1),
                            child: const Text('Tournées', style: TextStyle(color: Colors.white)),
                          ),
                          TextButton(
                            onPressed: () => setState(() => selectedIndex = 2),
                            child: const Text('Factures', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.account_circle, color: Colors.white),
                            tooltip: 'Mon profil',
                            onPressed: () {
                              // Redirection vers page profil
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

                // CONTENU CENTRAL
                Expanded(
                  child: Center(
                    child: Text(
                      selectedIndex == 0
                          ? 'Bienvenue sur la page Positions'
                          : selectedIndex == 1
                          ? 'Bienvenue sur la page Tournées'
                          : selectedIndex == 2
                          ? 'Bienvenue sur la page Factures'
                          : 'Bienvenue sur le tableau de bord TMSflow',
                      style: const TextStyle(fontSize: 18),
                    ),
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

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

const _paper = Color(0xfff5f6ef);
const _ink = Color(0xff173b2b);
const _green = Color(0xff286746);
const _muted = Color(0xff607267);

class GreenhouseHomePage extends StatefulWidget {
  const GreenhouseHomePage({super.key});

  @override
  State<GreenhouseHomePage> createState() => _GreenhouseHomePageState();
}

class _GreenhouseHomePageState extends State<GreenhouseHomePage> {
  int _selectedTab = 0;
  int? _selectedZone;
  bool _autoRotate = true;

  static const _zones = [
    _ZoneSample(1, 'Tomato House', 'OK', 24.6, 68, 42, 18500, 620),
    _ZoneSample(2, 'Leafy Greens', 'HOT', 31.2, 61, 38, 20100, 710),
    _ZoneSample(3, 'Seedling Nursery', 'DRY', 25.7, 76, 22, 17200, 590),
    _ZoneSample(4, 'Herb House', 'CO₂', 25.1, 70, 47, 16900, 840),
  ];

  void _selectZone(String message) {
    final index = int.tryParse(message) ?? int.tryParse(message.split(':').last);
    if (index == null || index < 0 || index >= _zones.length) return;
    setState(() => _selectedZone = index);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _paper,
    body: SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: SizedBox(
            width: MediaQuery.sizeOf(context).width.clamp(0, 760).toDouble(),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
              children: [
                _HomeHeader(
                  onAlerts: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('You are all caught up.')),
                  ),
                ),
                const SizedBox(height: 14),
                const SizedBox(
                  height: 132,
                  child: Row(
                    children: [
                      Expanded(child: _HealthCard()),
                      SizedBox(width: 10),
                      Expanded(child: _ClimateCard()),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Greenhouse view',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -.7,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Explore your growing bays in 3D',
                            style: TextStyle(color: _muted, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    _AddZoneButton(
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Zone management is not included in this Home-only copy.'),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                _GreenhouseCard(
                  selectedZone: _selectedZone,
                  autoRotate: _autoRotate,
                  onRotate: () => setState(() => _autoRotate = !_autoRotate),
                  onReset: () => setState(() => _selectedZone = null),
                  onZone: _selectZone,
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _selectedZone == null
                      ? const SizedBox.shrink(key: ValueKey('no-zone'))
                      : _ZoneDetails(
                          key: ValueKey(_selectedZone),
                          zone: _zones[_selectedZone!],
                          onClose: () => setState(() => _selectedZone = null),
                        ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Local demo readings · refreshed every 15 seconds · no sensor connection',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _muted, fontSize: 10, height: 1.4),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    bottomNavigationBar: SafeArea(
      top: false,
      child: SizedBox(
        height: 68,
        child: NavigationBar(
          height: 68,
          selectedIndex: _selectedTab,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          indicatorColor: const Color(0xffdceee2),
          onDestinationSelected: (index) {
            if (index == 0) {
              setState(() => _selectedTab = 0);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('This copy includes the Home page only.')),
              );
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Zones',
            ),
            NavigationDestination(
              icon: Icon(Icons.tune_rounded),
              selectedIcon: Icon(Icons.tune_rounded),
              label: 'Control',
            ),
            NavigationDestination(
              icon: Icon(Icons.notifications_none_rounded),
              selectedIcon: Icon(Icons.notifications_rounded),
              label: 'Alerts',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    ),
  );
}

class _HomeHeader extends StatelessWidget {
  final VoidCallback onAlerts;
  const _HomeHeader({required this.onAlerts});

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 18
        ? 'Good afternoon'
        : 'Good evening';
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: const BoxDecoration(
            color: Color(0xffe8efe4),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Color(0xffd4ded2), offset: Offset(3, 4), blurRadius: 7),
              BoxShadow(color: Colors.white, offset: Offset(-3, -3), blurRadius: 7),
            ],
          ),
          child: const Icon(Icons.person_rounded, color: _green, size: 25),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting, Farmer',
                style: const TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 2),
              const Text(
                'GreenSage Greenhouse',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: _ink, fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: -.6),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: const Color(0xffedf2e8),
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onAlerts,
            customBorder: const CircleBorder(),
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.notifications_none_rounded, color: _ink, size: 23),
                  Positioned(
                    right: 11,
                    top: 9,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: Color(0xffd84b3f), shape: BoxShape.circle),
                      child: SizedBox(width: 8, height: 8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HealthCard extends StatelessWidget {
  const _HealthCard();
  @override
  Widget build(BuildContext context) => _MetricCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.eco_rounded, size: 15, color: _green),
            SizedBox(width: 6),
            Text('Farm health', style: TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
        const Spacer(),
        const Text('83%', style: TextStyle(color: _ink, fontSize: 29, fontWeight: FontWeight.w900, letterSpacing: -1)),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: const LinearProgressIndicator(
                  value: .83,
                  minHeight: 5,
                  backgroundColor: Color(0xffdce5d8),
                  color: _green,
                ),
              ),
            ),
            const SizedBox(width: 7),
            const Text('Healthy', style: TextStyle(color: _green, fontSize: 10, fontWeight: FontWeight.w700)),
          ],
        ),
      ],
    ),
  );
}

class _ClimateCard extends StatelessWidget {
  const _ClimateCard();
  @override
  Widget build(BuildContext context) => _MetricCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.wb_sunny_rounded, size: 16, color: Color(0xffc59a33)),
            SizedBox(width: 6),
            Text('Temperature', style: TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
        const Spacer(),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '26.4', style: TextStyle(color: _ink, fontSize: 29, fontWeight: FontWeight.w900, letterSpacing: -1)),
              TextSpan(text: '°C', style: TextStyle(color: _ink, fontSize: 17, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        const Row(
          children: [
            Icon(Icons.water_drop_outlined, size: 14, color: Color(0xff698b9a)),
            SizedBox(width: 5),
            Text('70% humidity', style: TextStyle(color: _muted, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    ),
  );
}

class _MetricCard extends StatelessWidget {
  final Widget child;
  const _MetricCard({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: const Color(0xfffffff9),
      borderRadius: BorderRadius.circular(21),
      border: Border.all(color: Colors.white, width: 1.2),
      boxShadow: const [
        BoxShadow(color: Color(0xffdce3d8), offset: Offset(3, 4), blurRadius: 9),
        BoxShadow(color: Colors.white, offset: Offset(-3, -3), blurRadius: 8),
      ],
    ),
    child: child,
  );
}

class _AddZoneButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AddZoneButton({required this.onTap});
  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xffe8efe4),
    borderRadius: BorderRadius.circular(14),
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 11, vertical: 9),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, color: _green, size: 17),
            SizedBox(width: 4),
            Text('Add zone', style: TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    ),
  );
}

class _GreenhouseCard extends StatelessWidget {
  final int? selectedZone;
  final bool autoRotate;
  final VoidCallback onRotate, onReset;
  final ValueChanged<String> onZone;
  const _GreenhouseCard({
    required this.selectedZone,
    required this.autoRotate,
    required this.onRotate,
    required this.onReset,
    required this.onZone,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xffedf2e8),
      borderRadius: BorderRadius.circular(25),
      border: Border.all(color: Colors.white, width: 1.2),
      boxShadow: const [
        BoxShadow(color: Color(0xffd5dfd3), offset: Offset(5, 6), blurRadius: 13),
        BoxShadow(color: Colors.white, offset: Offset(-4, -4), blurRadius: 10),
      ],
    ),
    child: Column(
      children: [
        SizedBox(
          height: 286,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(23),
            child: Stack(
              children: [
                Positioned.fill(
                  child: ModelViewer(
                    src: kIsWeb
                        ? 'assets/assets/models/greensage_greenhouse_4.glb'
                        : 'assets/models/greensage_greenhouse_4.glb',
                    alt: 'Interactive 3D four-zone greenhouse',
                    backgroundColor: const Color(0xffdcece0),
                    cameraControls: true,
                    disablePan: false,
                    disableZoom: false,
                    autoRotate: autoRotate,
                    rotationPerSecond: '12deg',
                    cameraOrbit: selectedZone == null ? '28deg 62deg 13m' : '28deg 62deg 7.4m',
                    cameraTarget: selectedZone == null
                        ? '0m 1.55m 0m'
                        : '0m 0.8m ${-3.15 + selectedZone! * 2.1}m',
                    fieldOfView: '38deg',
                    minCameraOrbit: 'auto 22deg 5m',
                    maxCameraOrbit: 'auto 82deg 20m',
                    shadowIntensity: .65,
                    shadowSoftness: .8,
                    innerModelViewerHtml: _homeHotspots(),
                    javascriptChannels: {
                      JavascriptChannel('Greenhouse', onMessageReceived: (message) => onZone(message.message)),
                    },
                  ),
                ),
                const Positioned(top: 11, left: 11, child: _Tag(icon: Icons.view_in_ar_rounded, label: '3D PROTOTYPE')),
                Positioned(
                  top: 10,
                  right: 52,
                  child: _RoundButton(
                    icon: autoRotate ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    label: autoRotate ? 'Pause rotation' : 'Resume rotation',
                    onTap: onRotate,
                  ),
                ),
                Positioned(top: 10, right: 10, child: _RoundButton(icon: Icons.center_focus_strong_rounded, label: 'Reset view', onTap: onReset)),
                const Positioned(left: 12, bottom: 10, child: _Tag(icon: Icons.touch_app_rounded, label: 'Drag to rotate · Pinch to zoom')),
              ],
            ),
          ),
        ),
        const SizedBox(height: 11),
        Row(
          children: [
            const Icon(Icons.threed_rotation_rounded, size: 16, color: _green),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                selectedZone == null ? 'Tap a greenhouse bay to inspect it' : 'Zone focused · tap another bay',
                style: const TextStyle(color: _muted, fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
            const Text('4 zones', style: TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.w900)),
          ],
        ),
      ],
    ),
  );

  String _homeHotspots() => List.generate(4, (index) {
    final z = (-3.15 + index * 2.1).toStringAsFixed(2);
    final color = index == 0 ? '#397653' : '#b45b3e';
    return '''<button slot="hotspot-zone-$index" data-position="0m 0.9m ${z}m" data-normal="0 1 0" data-visibility-attribute="visible" aria-label="Open zone ${index + 1}" style="appearance:none;display:flex;align-items:center;justify-content:center;width:32px;height:32px;padding:0;border:2px solid #fff;border-radius:50%;background:$color;color:#fff;font:800 10px system-ui;box-shadow:0 2px 8px #173b2b66;cursor:pointer;" onclick="if(window.Greenhouse){window.Greenhouse.postMessage('$index');}window.parent.postMessage('greensage-zone:$index','*');">${index + 1}</button>''';
  }).join('\n');
}

class _Tag extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Tag({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
    decoration: BoxDecoration(color: const Color(0xfff7faf4).withValues(alpha: .94), borderRadius: BorderRadius.circular(16)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 13, color: _green), const SizedBox(width: 5), Text(label, style: const TextStyle(color: _ink, fontSize: 9, fontWeight: FontWeight.w800))]),
  );
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _RoundButton({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: Material(
      color: const Color(0xfff7faf4),
      shape: const CircleBorder(),
      child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox(width: 34, height: 34, child: Icon(icon, color: _green, size: 17))),
    ),
  );
}

class _ZoneDetails extends StatelessWidget {
  final _ZoneSample zone;
  final VoidCallback onClose;
  const _ZoneDetails({super.key, required this.zone, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final readings = [
      ('Temperature', '${zone.temperature.toStringAsFixed(1)}°C', Icons.thermostat_rounded, const Color(0xffc36c39), zone.temperature / 40),
      ('Humidity', '${zone.humidity}%', Icons.water_drop_rounded, const Color(0xff4d8294), zone.humidity / 100),
      ('Soil moisture', '${zone.moisture}%', Icons.grass_rounded, const Color(0xff59824a), zone.moisture / 100),
      ('Light', '${zone.light} lx', Icons.wb_sunny_rounded, const Color(0xffbe9130), zone.light / 30000),
      ('CO₂', '${zone.co2} ppm', Icons.air_rounded, const Color(0xff6d79a7), zone.co2 / 1500),
    ];
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xfffffff9), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xffdce4d7))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 42, height: 42, decoration: BoxDecoration(color: const Color(0xffe4f2e7), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.eco_rounded, color: _green)),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('ZONE ${zone.id.toString().padLeft(2, '0')} · ${zone.status}', style: const TextStyle(color: _green, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: .5)), Text(zone.name, style: const TextStyle(color: _ink, fontSize: 17, fontWeight: FontWeight.w900))])),
              _RoundButton(icon: Icons.close_rounded, label: 'Close zone details', onTap: onClose),
            ],
          ),
          const SizedBox(height: 11),
          for (var index = 0; index < readings.length; index++) ...[
            _ReadingBar(label: readings[index].$1, value: readings[index].$2, icon: readings[index].$3, color: readings[index].$4, ratio: readings[index].$5.clamp(0, 1).toDouble()),
            if (index < readings.length - 1) const SizedBox(height: 9),
          ],
        ],
      ),
    );
  }
}

class _ReadingBar extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  final double ratio;
  const _ReadingBar({required this.label, required this.value, required this.icon, required this.color, required this.ratio});
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 32, height: 32, decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 17)),
    const SizedBox(width: 9),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Expanded(child: Text(label, style: const TextStyle(color: _muted, fontSize: 10, fontWeight: FontWeight.w600))), Text(value, style: const TextStyle(color: _ink, fontSize: 12, fontWeight: FontWeight.w900))]), const SizedBox(height: 5), ClipRRect(borderRadius: BorderRadius.circular(5), child: LinearProgressIndicator(value: ratio, minHeight: 5, backgroundColor: const Color(0xffdce5d8), color: color))])),
  ]);
}

class _ZoneSample {
  final int id;
  final String name, status;
  final double temperature;
  final int humidity, moisture, light, co2;
  const _ZoneSample(this.id, this.name, this.status, this.temperature, this.humidity, this.moisture, this.light, this.co2);
}

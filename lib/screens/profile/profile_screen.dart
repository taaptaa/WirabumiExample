// Flutter implementation of "Wirabumi Profil.dc.html" — the WIRABUMI
// mobile app's Profile screen and its secondary detail flows.
import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/profile_data.dart';
import '../../theme/wirabumi_tokens.dart';
import '../../widgets/credit_score_gauge.dart';
import '../../widgets/wb_bottom_nav.dart';
import '../../widgets/wb_buttons.dart';
import '../../widgets/wb_common.dart';
import '../../widgets/wb_switch.dart';
import '../../widgets/wb_text_field.dart';

part 'profile_secondary.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isSecondary = false;
  String? _secondaryType;
  String _secondaryTitle = '';

  bool _toastOpen = false;
  String _toastText = '';
  Timer? _toastTimer;

  String _language = 'Indonesia';
  bool _darkMode = false;
  bool _notifAi = true;
  bool _notifBook = true;
  bool _reminder = true;

  bool _biometrikOn = false;
  bool _biometrikConfirmOpen = false;
  String _biometrikType = 'fingerprint';

  String _passwordFlow = 'idle'; // idle | confirm | loading | sent

  String _faqQuery = '';
  String _faqOpenCategory = 'Pembukuan';
  String? _faqOpenQuestion;

  int _panduanStep = 0;

  bool _adminConfirmOpen = false;

  String? _privacyOpenSection;

  final _nameCtrl = TextEditingController(text: 'Naufal Edgina Apta Aisy');
  final _phoneCtrl = TextEditingController(text: '0812xxxxxx');
  final _emailCtrl = TextEditingController(text: 'naufal@email.com');
  final _businessNameCtrl = TextEditingController(text: 'Batik Kliwon Jaya');
  final _categoryCtrl = TextEditingController(text: 'Tekstil & Batik');
  final _kecamatanCtrl = TextEditingController(text: 'Laweyan');
  final _addressCtrl = TextEditingController(text: 'Laweyan, Surakarta');
  final _yearCtrl = TextEditingController(text: '2019');
  final _employeesCtrl = TextEditingController(text: '5');

  @override
  void dispose() {
    _toastTimer?.cancel();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _businessNameCtrl.dispose();
    _categoryCtrl.dispose();
    _kecamatanCtrl.dispose();
    _addressCtrl.dispose();
    _yearCtrl.dispose();
    _employeesCtrl.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() => _isSecondary = false);
    _showToast('Profil berhasil diperbarui', ms: 2200);
  }

  void _openSecondary(String type, String title) {
    setState(() {
      _isSecondary = true;
      _secondaryType = type;
      _secondaryTitle = title;
      _passwordFlow = 'idle';
      _biometrikConfirmOpen = false;
    });
  }

  void _backToProfile() => setState(() => _isSecondary = false);

  /// Lets the `_ProfileSecondaryBuilder` extension mutate state without
  /// tripping the `invalid_use_of_protected_member` lint on `setState`.
  void _mutate(VoidCallback fn) => setState(fn);

  void _showToast(String text, {int ms = 2000}) {
    _toastTimer?.cancel();
    setState(() {
      _toastOpen = true;
      _toastText = text;
    });
    _toastTimer = Timer(Duration(milliseconds: ms), () {
      if (mounted) setState(() => _toastOpen = false);
    });
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(WbRadius.lg)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Apakah Anda yakin ingin keluar?', style: WbText.title),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: WbSecondaryButton(
                      label: 'Batal',
                      height: 44,
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: WbPrimaryButton(
                      label: 'Keluar',
                      height: 44,
                      background: WbColors.statusDanger,
                      onPressed: () => Navigator.of(context).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed == true) {
      // No auth flow implemented yet; this is where sign-out would happen.
    }
  }

  void _openLanguageSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(WbRadius.xl)),
      ),
      builder: (context) {
        Widget languageOption(String label) {
          final selected = _language == label;
          return InkWell(
            onTap: () {
              setState(() => _language = label);
              Navigator.of(context).pop();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(label, style: WbText.body),
                  if (selected) const Icon(Icons.check, size: 20, color: WbColors.actionPrimary),
                ],
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 36, height: 4, margin: const EdgeInsets.only(bottom: 18), decoration: BoxDecoration(color: WbColors.slate300, borderRadius: BorderRadius.circular(WbRadius.full))),
              languageOption('Indonesia'),
              languageOption('English'),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WbColors.bgDefault,
      body: PopScope(
        canPop: !_isSecondary,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && _isSecondary) _backToProfile();
        },
        child: SafeArea(
          child: Stack(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _isSecondary
                    ? _buildSecondary(key: const ValueKey('secondary'))
                    : _buildMain(key: const ValueKey('main')),
              ),
              if (_toastOpen)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: _isSecondary ? 24 : WbSpace.bottomNavHeight + 16,
                  child: _Toast(text: _toastText),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _isSecondary ? null : const WbBottomNav(active: 4),
    );
  }

  Widget _buildMain({Key? key}) {
    return SingleChildScrollView(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _header(),
          Padding(
            padding: const EdgeInsets.all(WbSpace.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _businessSnapshot(),
                const SizedBox(height: 22),
                _businessProfileCard(),
                const SizedBox(height: 22),
                _readinessCard(),
                const SizedBox(height: 22),
                _legalitySection(),
                const SizedBox(height: 22),
                _creditScoreSection(),
                const SizedBox(height: 22),
                _accountSection(),
                const SizedBox(height: 22),
                _securitySection(),
                const SizedBox(height: 22),
                _appSection(),
                const SizedBox(height: 22),
                _helpSection(),
                const SizedBox(height: 16),
                Column(
                  children: [
                    Text('WIRABUMI · Versi 1.0.0', style: WbText.caption),
                    Text('Wirausaha Bumi Solo Raya', style: WbText.micro),
                  ],
                ),
                const SizedBox(height: 16),
                WbSecondaryButton(
                  label: 'Keluar Akun',
                  height: 50,
                  textColor: WbColors.statusDanger,
                  borderColor: WbColors.statusDanger,
                  onPressed: _confirmLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return DecoratedBox(
      decoration: const BoxDecoration(color: Colors.white, boxShadow: WbElevation.e1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(color: WbColors.actionPrimary, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text('N', style: WbText.headline.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text('Halo, Naufal 👋', style: WbText.title),
                          const SizedBox(width: 6),
                          const Icon(Icons.verified, size: 16, color: WbColors.statusSuccess),
                        ],
                      ),
                      Text('Pemilik · Batik Kliwon Jaya', style: WbText.caption),
                      Text('Solo, Jawa Tengah · Diperbarui hari ini', style: WbText.micro),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: OutlinedButton.icon(
                onPressed: () => _openSecondary('editProfile', 'Edit Profil'),
                style: OutlinedButton.styleFrom(
                  backgroundColor: WbColors.actionPrimaryContainer,
                  foregroundColor: WbColors.actionPrimary,
                  side: const BorderSide(color: WbColors.actionPrimary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(WbRadius.full)),
                ),
                icon: const Icon(Icons.edit, size: 16),
                label: Text('Edit Profil', style: WbText.caption.copyWith(color: WbColors.actionPrimary, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _businessSnapshot() {
    Widget stat(String label, String value, Color color) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: WbText.micro),
          Text(value, style: WbText.title.copyWith(color: color)),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.query_stats, label: 'Business Snapshot'),
        const SizedBox(height: 10),
        WbCard(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 3.4,
            children: [
              stat('Credit Score', '74', WbColors.actionPrimary),
              stat('Status Kesiapan', '72%', WbColors.statusSuccess),
              stat('Omzet Bulan Ini', 'Rp 12,4jt', WbColors.textPrimary),
              stat('Jumlah Transaksi', '128', WbColors.textPrimary),
            ],
          ),
        ),
      ],
    );
  }

  Widget _businessProfileCard() {
    Widget detail(IconData icon, String text) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: WbColors.textSecondary),
          const SizedBox(width: 6),
          Flexible(child: Text(text, style: WbText.caption.copyWith(color: WbColors.textPrimary))),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.storefront, label: 'Profil Usaha'),
        const SizedBox(height: 10),
        WbCard(
          onTap: () => _openSecondary('editBusiness', 'Edit Profil Usaha'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Batik Kliwon Jaya', style: WbText.title)),
                  Text('Edit', style: WbText.caption.copyWith(color: WbColors.actionPrimary, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 5.5,
                children: [
                  detail(Icons.category, 'Tekstil & Batik'),
                  detail(Icons.calendar_today, 'Berdiri 2019'),
                  detail(Icons.groups, '5 Karyawan'),
                  detail(Icons.location_on, 'Laweyan, Surakarta'),
                  detail(Icons.call, '0812xxxxxx'),
                  detail(Icons.mail, 'naufal@email.com'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _readinessCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.verified, label: 'Status Kesiapan Usaha'),
        const SizedBox(height: 10),
        WbCard(
          onTap: () => _openSecondary('readiness', 'Status Kesiapan Usaha'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('72%', style: WbText.display.copyWith(fontSize: 28)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: WbColors.actionPrimaryContainer, borderRadius: BorderRadius.circular(WbRadius.full)),
                    child: Text('GOOD', style: WbText.micro.copyWith(fontWeight: FontWeight.w700, color: WbColors.statusSuccess)),
                  ),
                  const Spacer(),
                  Text('▲ +6 minggu ini', style: WbText.micro.copyWith(fontWeight: FontWeight.w700, color: WbColors.statusSuccess)),
                ],
              ),
              const SizedBox(height: 12),
              const WbProgressBar(value: 0.72),
              const SizedBox(height: 12),
              ...readinessItems.map(
                (r) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: r.dot, shape: BoxShape.circle)),
                      const SizedBox(width: 10),
                      Expanded(child: Text(r.label, style: WbText.body)),
                      Text(r.value, style: WbText.caption.copyWith(color: r.dot, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Terakhir diperbarui · Hari ini', style: WbText.micro),
                  Text('Lihat Detail →', style: WbText.caption.copyWith(color: WbColors.actionPrimary, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _legalitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.description, label: 'Legalitas Usaha'),
        const SizedBox(height: 10),
        ...legalityItems.map(
          (l) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: WbCard(
              radius: WbRadius.md,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              onTap: () => _openSecondary('legality:${l.key}', legalityTitles[l.key]!),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: l.iconBg, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Icon(l.icon, size: 18, color: l.iconColor),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(l.label, style: WbText.body.copyWith(fontWeight: FontWeight.w600)),
                        Text(l.status, style: WbText.micro.copyWith(color: l.iconColor)),
                      ],
                    ),
                  ),
                  if (l.done)
                    const Icon(Icons.check_circle, size: 20, color: WbColors.statusSuccess)
                  else
                    Text('Lengkapi →', style: WbText.caption.copyWith(color: WbColors.actionPrimary, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _creditScoreSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.insights, label: 'Credit Score'),
        const SizedBox(height: 10),
        WbCard(
          onTap: () => _openSecondary('credit', 'Credit Score'),
          child: Row(
            children: [
              const Expanded(child: CreditScoreGauge(score: 74)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('▲ +8 bulan ini', style: WbText.micro.copyWith(fontWeight: FontWeight.w700, color: WbColors.statusSuccess)),
                  Text('Dihitung hari ini', style: WbText.micro),
                  Text('Lihat Analisis →', style: WbText.caption.copyWith(color: WbColors.actionPrimary, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _accountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.account_circle, label: 'Akun'),
        const SizedBox(height: 8),
        WbListGroup(
          children: [
            for (var i = 0; i < accountRows.length; i++)
              WbListRow(
                icon: accountRows[i].icon,
                label: accountRows[i].label,
                value: accountRows[i].value,
                showDivider: i != accountRows.length - 1,
                onTap: () => _openSecondary(accountRows[i].secondaryType, accountRows[i].title),
              ),
          ],
        ),
      ],
    );
  }

  Widget _securitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.lock, label: 'Keamanan'),
        const SizedBox(height: 8),
        WbListGroup(
          children: [
            for (var i = 0; i < securityRows.length; i++)
              WbListRow(
                icon: securityRows[i].icon,
                label: securityRows[i].label,
                showDivider: i != securityRows.length - 1,
                onTap: () => _openSecondary(securityRows[i].secondaryType, securityRows[i].title),
              ),
          ],
        ),
      ],
    );
  }

  Widget _appSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.tune, label: 'Aplikasi'),
        const SizedBox(height: 8),
        WbListGroup(
          children: [
            WbSwitchRow(
              icon: Icons.dark_mode,
              label: 'Dark Mode',
              trailing: WbSwitch(value: _darkMode, onChanged: (v) => setState(() => _darkMode = v)),
            ),
            WbListRow(icon: Icons.language, label: 'Bahasa', value: _language, onTap: _openLanguageSheet),
            WbSwitchRow(
              icon: Icons.auto_awesome,
              label: 'Notifikasi AI',
              trailing: WbSwitch(value: _notifAi, onChanged: (v) => setState(() => _notifAi = v)),
            ),
            WbSwitchRow(
              icon: Icons.receipt_long,
              label: 'Notifikasi Pembukuan',
              trailing: WbSwitch(value: _notifBook, onChanged: (v) => setState(() => _notifBook = v)),
            ),
            WbSwitchRow(
              icon: Icons.notifications_active,
              label: 'Reminder Upload',
              showDivider: false,
              trailing: WbSwitch(value: _reminder, onChanged: (v) => setState(() => _reminder = v)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _helpSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WbSectionLabel(icon: Icons.help, label: 'Bantuan'),
        const SizedBox(height: 8),
        WbListGroup(
          children: [
            for (var i = 0; i < helpRows.length; i++)
              WbListRow(
                icon: helpRows[i].icon,
                label: helpRows[i].label,
                showDivider: i != helpRows.length - 1,
                onTap: () => _openSecondary(helpRows[i].secondaryType, helpRows[i].title),
              ),
          ],
        ),
      ],
    );
  }
}

class _Toast extends StatelessWidget {
  final String text;

  const _Toast({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: WbColors.slate900, borderRadius: BorderRadius.circular(WbRadius.md)),
      child: Text(text, textAlign: TextAlign.center, style: WbText.body.copyWith(color: Colors.white)),
    );
  }
}

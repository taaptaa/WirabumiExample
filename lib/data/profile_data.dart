// Static content for the Profil screen, ported from the Claude Design
// mockup's `renderVals()` data (Wirabumi Profil.dc.html).
import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

/// A tappable row that opens a secondary screen (Akun / Keamanan / Bantuan sections).
class ProfileRow {
  final IconData icon;
  final String label;
  final String? value;
  final String secondaryType;
  final String title;

  const ProfileRow({
    required this.icon,
    required this.label,
    this.value,
    required this.secondaryType,
    required this.title,
  });
}

class ReadinessItem {
  final String label;
  final String value;
  final Color dot;

  const ReadinessItem(this.label, this.value, this.dot);
}

class LegalityItem {
  final String key;
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String status;
  final bool done;

  const LegalityItem({
    required this.key,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.status,
    required this.done,
  });
}

class LegalityDetail {
  final String? number;
  final String? issued;
  final String? benefit;
  final String? requirement;

  const LegalityDetail({this.number, this.issued, this.benefit, this.requirement});

  bool get isVerified => number != null;
}

class SimpleInfo {
  final IconData icon;
  final String desc;
  final String cta;

  const SimpleInfo({required this.icon, required this.desc, required this.cta});
}

class FaqItem {
  final String q;
  final String a;

  const FaqItem(this.q, this.a);
}

class PanduanStep {
  final String title;
  final String desc;

  const PanduanStep(this.title, this.desc);
}

class PrivacySection {
  final String key;
  final String label;
  final String body;

  const PrivacySection(this.key, this.label, this.body);
}

const List<ReadinessItem> readinessItems = [
  ReadinessItem('Profil Usaha', '✔ Lengkap', WbColors.statusSuccess),
  ReadinessItem('Pembukuan', '✔ Aktif', WbColors.statusSuccess),
  ReadinessItem('Legalitas', '3/6', WbColors.statusWarning),
  ReadinessItem('Data Keuangan', '✔ Lengkap', WbColors.statusSuccess),
];

const List<LegalityItem> legalityItems = [
  LegalityItem(
    key: 'nib',
    label: 'NIB',
    icon: Icons.verified,
    iconColor: WbColors.statusSuccess,
    iconBg: WbColors.actionPrimaryContainer,
    status: 'Terverifikasi',
    done: true,
  ),
  LegalityItem(
    key: 'qris',
    label: 'QRIS',
    icon: Icons.qr_code,
    iconColor: WbColors.statusSuccess,
    iconBg: WbColors.actionPrimaryContainer,
    status: 'Aktif',
    done: true,
  ),
  LegalityItem(
    key: 'rekening',
    label: 'Rekening Usaha',
    icon: Icons.account_balance,
    iconColor: WbColors.statusSuccess,
    iconBg: WbColors.actionPrimaryContainer,
    status: 'Terverifikasi',
    done: true,
  ),
  LegalityItem(
    key: 'halal',
    label: 'Sertifikat Halal',
    icon: Icons.eco,
    iconColor: WbColors.slate400,
    iconBg: WbColors.slate100,
    status: 'Belum tersedia',
    done: false,
  ),
  LegalityItem(
    key: 'pirt',
    label: 'PIRT',
    icon: Icons.inventory_2,
    iconColor: WbColors.slate400,
    iconBg: WbColors.slate100,
    status: 'Belum tersedia',
    done: false,
  ),
  LegalityItem(
    key: 'merek',
    label: 'Merek Dagang',
    icon: Icons.copyright,
    iconColor: WbColors.slate400,
    iconBg: WbColors.slate100,
    status: 'Belum tersedia',
    done: false,
  ),
];

const Map<String, String> legalityTitles = {
  'nib': 'Detail NIB',
  'qris': 'Detail QRIS',
  'rekening': 'Detail Rekening Usaha',
  'halal': 'Lengkapi Sertifikat Halal',
  'pirt': 'Lengkapi PIRT',
  'merek': 'Lengkapi Merek Dagang',
};

const Map<String, LegalityDetail> legalityDetailData = {
  'nib': LegalityDetail(number: 'NIB 1234567890123', issued: '12 Mar 2022'),
  'qris': LegalityDetail(number: 'QRIS ID 8873-2201', issued: '5 Jan 2023'),
  'rekening': LegalityDetail(number: 'BRI •••• 4821', issued: '20 Feb 2022'),
  'halal': LegalityDetail(
    benefit: 'Sertifikat Halal meningkatkan kepercayaan pelanggan dan menambah 6 poin skor kredit.',
    requirement: 'KTP, NPWP, foto proses produksi, daftar bahan baku.',
  ),
  'pirt': LegalityDetail(
    benefit: 'PIRT menandakan produk telah memenuhi standar keamanan pangan, menambah 4 poin skor.',
    requirement: 'KTP, surat keterangan usaha, sampel produk.',
  ),
  'merek': LegalityDetail(
    benefit: 'Merek Dagang melindungi identitas usahamu secara hukum, menambah 3 poin skor.',
    requirement: 'KTP, NPWP, logo usaha, deskripsi kelas produk.',
  ),
};

const List<ProfileRow> accountRows = [
  ProfileRow(icon: Icons.mail, label: 'Email', value: 'naufal@email.com', secondaryType: 'akunEmail', title: 'Email'),
  ProfileRow(icon: Icons.call, label: 'Nomor HP', value: '0812xxxxxx', secondaryType: 'akunPhone', title: 'Nomor HP'),
  ProfileRow(icon: Icons.lock, label: 'Password', secondaryType: 'passwordInfo', title: 'Password'),
  ProfileRow(icon: Icons.g_translate, label: 'Google Account', value: 'Terhubung', secondaryType: 'simple:google', title: 'Google Account'),
];

const List<ProfileRow> securityRows = [
  ProfileRow(icon: Icons.password, label: 'Ubah Password', secondaryType: 'passwordInfo', title: 'Password'),
  ProfileRow(icon: Icons.mark_email_read, label: 'Verifikasi Email', secondaryType: 'verifEmailK', title: 'Verifikasi Email'),
  ProfileRow(icon: Icons.pin, label: 'PIN', secondaryType: 'simple:pin', title: 'Atur PIN'),
  ProfileRow(icon: Icons.fingerprint, label: 'Biometrik', secondaryType: 'biometrikDetail', title: 'Biometrik'),
  ProfileRow(icon: Icons.devices, label: 'Perangkat Login', secondaryType: 'simple:perangkat', title: 'Perangkat Login'),
];

const List<ProfileRow> helpRows = [
  ProfileRow(icon: Icons.help, label: 'FAQ', secondaryType: 'faqDetail', title: 'FAQ & Help Center'),
  ProfileRow(icon: Icons.menu_book, label: 'Panduan', secondaryType: 'panduanDetail', title: 'Panduan Penggunaan'),
  ProfileRow(icon: Icons.support_agent, label: 'Hubungi Admin', secondaryType: 'adminDetail', title: 'Hubungi Admin'),
  ProfileRow(icon: Icons.privacy_tip, label: 'Privacy Policy', secondaryType: 'privacyDetail', title: 'Privacy Policy'),
];

const Map<String, SimpleInfo> simpleInfoData = {
  'google': SimpleInfo(
    icon: Icons.g_translate,
    desc: 'Akun Google naufal@email.com terhubung ke WIRABUMI.',
    cta: 'Kelola Akun Google',
  ),
  'pin': SimpleInfo(
    icon: Icons.pin,
    desc: 'Atur PIN 6 digit untuk keamanan transaksi tambahan.',
    cta: 'Atur PIN',
  ),
  'perangkat': SimpleInfo(
    icon: Icons.devices,
    desc: '1 perangkat aktif: Android · Solo, hari ini pukul 08.02.',
    cta: 'Kembali',
  ),
};

const List<String> faqCategoryList = ['Pembukuan', 'OCR', 'Credit Score', 'Legalitas'];

const Map<String, List<FaqItem>> faqCategories = {
  'Pembukuan': [
    FaqItem(
      'Bagaimana WIRABUMI mencatat transaksi secara otomatis?',
      'WIRABUMI membaca foto nota atau chat penjualan menggunakan AI, lalu menyusunnya menjadi entri pembukuan lengkap dengan kategori dan tanggal.',
    ),
    FaqItem(
      'Bisakah saya mengedit transaksi yang sudah tersimpan?',
      'Bisa. Buka Pembukuan → pilih transaksi → Edit, ubah data yang diperlukan lalu simpan.',
    ),
  ],
  'OCR': [
    FaqItem(
      'Kenapa OCR gagal membaca nota saya?',
      'Biasanya karena foto buram, pencahayaan kurang, atau nota terpotong. Coba foto ulang dengan pencahayaan cukup dan nota rata di dalam bingkai.',
    ),
  ],
  'Credit Score': [
    FaqItem(
      'Bagaimana Credit Score dihitung?',
      'Skor dihitung dari konsistensi pembukuan, pertumbuhan omzet, dan kelengkapan legalitas usaha.',
    ),
  ],
  'Legalitas': [
    FaqItem(
      'Apa manfaat melengkapi NIB dan QRIS?',
      'Legalitas yang lengkap menambah poin Credit Score dan mempercepat proses pengajuan KUR.',
    ),
  ],
};

const List<PanduanStep> panduanSteps = [
  PanduanStep('Mulai Menggunakan WIRABUMI', 'Lengkapi profil usaha agar AI dapat memahami konteks bisnismu.'),
  PanduanStep('Upload Transaksi', 'Foto nota, pilih dari galeri, atau tempel chat penjualan.'),
  PanduanStep('Review Hasil OCR', 'Periksa dan koreksi hasil bacaan AI sebelum disimpan.'),
  PanduanStep('Pantau Credit Score', 'Lihat skor kelayakan usahamu bertambah seiring pembukuan rutin.'),
  PanduanStep('Lengkapi Legalitas', 'Tambahkan NIB, QRIS, dan dokumen lain untuk menaikkan skor.'),
  PanduanStep('Ajukan Pembiayaan KUR', 'Export laporan PDF dan ajukan KUR langsung dari WIRABUMI.'),
];

const List<PrivacySection> privacySections = [
  PrivacySection(
    'data',
    'Tentang Data',
    'WIRABUMI mengumpulkan data usaha, transaksi, dan dokumen legalitas yang kamu unggah untuk menyusun pembukuan dan skor kredit.',
  ),
  PrivacySection(
    'collect',
    'Data yang Dikumpulkan',
    'Nama usaha, profil pemilik, foto nota/transaksi, dan dokumen legalitas (NIB, QRIS, dsb).',
  ),
  PrivacySection(
    'ai',
    'Penggunaan AI & OCR',
    'Foto nota diproses dengan AI OCR untuk mengekstrak data transaksi. Data tidak digunakan untuk melatih model pihak ketiga.',
  ),
  PrivacySection('security', 'Keamanan', 'Data disimpan terenkripsi dan hanya dapat diakses oleh pemilik akun.'),
  PrivacySection(
    'rights',
    'Hak Pengguna',
    'Kamu dapat meminta salinan atau penghapusan data kapan saja melalui Hubungi Admin.',
  ),
  PrivacySection('contact', 'Hubungi Kami', 'privacy@wirabumi.id untuk pertanyaan seputar data dan privasi.'),
];

const List<Map<String, dynamic>> bottomNavItems = [
  {'icon': Icons.home, 'label': 'Beranda'},
  {'icon': Icons.history, 'label': 'Aktivitas'},
  {'icon': Icons.receipt_long, 'label': 'Pembukuan'},
  {'icon': Icons.auto_awesome, 'label': 'Asisten AI'},
  {'icon': Icons.person, 'label': 'Profil'},
];

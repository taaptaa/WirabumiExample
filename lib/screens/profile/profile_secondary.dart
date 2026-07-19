part of 'profile_screen.dart';

/// Builders for the "secondary" screen (all detail views reachable from the
/// main Profil screen). Extension on the private State so it can share
/// fields directly (mutating via `_mutate`), mirroring the single
/// state-machine the original mockup used.
extension _ProfileSecondaryBuilder on _ProfileScreenState {
  Widget _buildSecondary({Key? key}) {
    return Column(
      key: key,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _secondaryHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _gapped(_secondaryContent()),
            ),
          ),
        ),
      ],
    );
  }

  Widget _secondaryHeader() {
    return DecoratedBox(
      decoration: const BoxDecoration(color: Colors.white, boxShadow: WbElevation.e1),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            IconButton(
              onPressed: _backToProfile,
              icon: const Icon(Icons.arrow_back, size: 22, color: WbColors.textPrimary),
            ),
            Text(_secondaryTitle, style: WbText.title),
          ],
        ),
      ),
    );
  }

  List<Widget> _gapped(List<Widget> children, {double gap = 16}) {
    final result = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) result.add(SizedBox(height: gap));
      result.add(children[i]);
    }
    return result;
  }

  List<Widget> _secondaryContent() {
    final type = _secondaryType;
    if (type == null) return const [];
    switch (type) {
      case 'editProfile':
        return _editProfileContent();
      case 'editBusiness':
        return _editBusinessContent();
      case 'readiness':
        return _readinessContent();
      case 'credit':
        return _creditContent();
      case 'akunEmail':
        return _akunEmailContent();
      case 'akunPhone':
        return _akunPhoneContent();
      case 'passwordInfo':
        return _passwordInfoContent();
      case 'verifEmailK':
        return _verifEmailContent();
      case 'biometrikDetail':
        return _biometrikContent();
      case 'faqDetail':
        return _faqContent();
      case 'panduanDetail':
        return _panduanContent();
      case 'adminDetail':
        return _adminContent();
      case 'privacyDetail':
        return _privacyContent();
    }
    if (type.startsWith('legality:')) {
      final detail = legalityDetailData[type.split(':')[1]]!;
      return detail.isVerified ? _legalityVerifiedContent(detail) : _legalityPendingContent(detail);
    }
    if (type.startsWith('simple:')) {
      return _simpleInfoContent(simpleInfoData[type.split(':')[1]]!);
    }
    return const [];
  }

  // ---- Edit Profil ----------------------------------------------------

  List<Widget> _editProfileContent() {
    return [
      Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: const BoxDecoration(color: WbColors.actionPrimaryContainer, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: const Icon(Icons.add_a_photo, size: 28, color: WbColors.actionPrimary),
        ),
      ),
      WbLabeledField(label: 'Nama Lengkap', controller: _nameCtrl),
      WbLabeledField(label: 'Nomor HP', controller: _phoneCtrl),
      WbLabeledField(label: 'Email', controller: _emailCtrl),
      WbLabeledField(label: 'Nama Usaha', controller: _businessNameCtrl),
      WbLabeledField(label: 'Kategori', controller: _categoryCtrl),
      WbLabeledField(label: 'Kecamatan', controller: _kecamatanCtrl),
      WbLabeledField(label: 'Alamat', controller: _addressCtrl),
      Row(
        children: [
          Expanded(child: WbLabeledField(label: 'Tahun Berdiri', controller: _yearCtrl)),
          const SizedBox(width: 12),
          Expanded(child: WbLabeledField(label: 'Jumlah Karyawan', controller: _employeesCtrl)),
        ],
      ),
      Row(
        children: [
          Expanded(child: WbSecondaryButton(label: 'Batalkan', onPressed: _backToProfile)),
          const SizedBox(width: 10),
          Expanded(child: WbPrimaryButton(label: 'Simpan', onPressed: _saveProfile)),
        ],
      ),
    ];
  }

  // ---- Edit Profil Usaha ------------------------------------------------

  List<Widget> _editBusinessContent() {
    return [
      WbLabeledField(label: 'Nama Usaha', controller: _businessNameCtrl),
      WbLabeledField(label: 'Kategori', controller: _categoryCtrl),
      WbLabeledField(label: 'Kecamatan', controller: _kecamatanCtrl),
      WbLabeledField(label: 'Alamat', controller: _addressCtrl),
      Row(
        children: [
          Expanded(child: WbLabeledField(label: 'Tahun Berdiri', controller: _yearCtrl)),
          const SizedBox(width: 12),
          Expanded(child: WbLabeledField(label: 'Jumlah Karyawan', controller: _employeesCtrl)),
        ],
      ),
      WbPrimaryButton(label: 'Simpan', onPressed: _saveProfile),
    ];
  }

  // ---- Status Kesiapan Usaha ---------------------------------------------

  List<Widget> _readinessContent() {
    return [
      Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text('72%', style: WbText.display),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: WbColors.actionPrimaryContainer, borderRadius: BorderRadius.circular(WbRadius.full)),
            child: Text('GOOD', style: WbText.micro.copyWith(fontWeight: FontWeight.w700, color: WbColors.statusSuccess)),
          ),
        ],
      ),
      const WbProgressBar(value: 0.72),
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Faktor Pembentuk Skor', style: WbText.label),
            const SizedBox(height: 8),
            Text('✓ Profil usaha lengkap', style: WbText.body.copyWith(color: WbColors.statusSuccess)),
            Text('✓ Pembukuan aktif', style: WbText.body.copyWith(color: WbColors.statusSuccess)),
            Text('⚠ Legalitas baru 3/6', style: WbText.body.copyWith(color: WbColors.statusWarning)),
          ],
        ),
      ),
      const _Sparkline(
        points: [
          Offset(0, 50), Offset(40, 44), Offset(80, 42), Offset(120, 32),
          Offset(160, 24), Offset(200, 18), Offset(240, 10),
        ],
        viewBox: Size(260, 60),
      ),
      WbInfoPanel(
        background: WbColors.actionPrimaryContainer,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.auto_awesome, size: 20, color: WbColors.actionPrimary),
            const SizedBox(width: 10),
            Expanded(child: Text('Lengkapi legalitas untuk mencapai kategori Excellent.', style: WbText.body)),
          ],
        ),
      ),
      Row(
        children: [
          Expanded(child: WbSecondaryButton(label: 'Lihat Rekomendasi AI', height: 44, onPressed: _backToProfile)),
          const SizedBox(width: 10),
          Expanded(child: WbPrimaryButton(label: 'Lengkapi Legalitas', height: 44, onPressed: _backToProfile)),
        ],
      ),
    ];
  }

  // ---- Credit Score -------------------------------------------------------

  List<Widget> _creditContent() {
    return [
      const WbCard(padding: EdgeInsets.all(20), child: CreditScoreGauge(score: 74)),
      const _Sparkline(
        points: [
          Offset(0, 50), Offset(40, 44), Offset(80, 40), Offset(120, 30),
          Offset(160, 26), Offset(200, 16), Offset(240, 10),
        ],
        viewBox: Size(260, 60),
      ),
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('✓ Pembukuan rutin', style: WbText.body.copyWith(color: WbColors.statusSuccess)),
            Text('✓ Omzet meningkat', style: WbText.body.copyWith(color: WbColors.statusSuccess)),
            Text('✕ Legalitas belum lengkap', style: WbText.body.copyWith(color: WbColors.statusDanger)),
          ],
        ),
      ),
      WbInfoPanel(
        background: WbColors.actionPrimaryContainer,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.auto_awesome, size: 20, color: WbColors.actionPrimary),
            const SizedBox(width: 10),
            Expanded(child: Text('Prediksi: skor naik ke 81 jika NIB & Halal dilengkapi bulan ini.', style: WbText.body)),
          ],
        ),
      ),
      WbPrimaryButton(label: 'Lengkapi Legalitas Sekarang', onPressed: _backToProfile),
    ];
  }

  // ---- Legalitas ------------------------------------------------------

  List<Widget> _legalityVerifiedContent(LegalityDetail detail) {
    return [
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WbKeyValueRow(label: 'Nomor', value: detail.number!),
            WbKeyValueRow(label: 'Tanggal Terbit', value: detail.issued!),
            const WbKeyValueRow(label: 'Status', value: 'Terverifikasi', valueColor: WbColors.statusSuccess),
            const WbKeyValueRow(label: 'Terakhir Diperbarui', value: 'Hari ini'),
          ],
        ),
      ),
      WbSecondaryButton(label: 'Perbarui Data', onPressed: _backToProfile),
    ];
  }

  List<Widget> _legalityPendingContent(LegalityDetail detail) {
    return [
      WbInfoPanel(
        background: WbColors.amberSurface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Belum tersedia', style: WbText.body.copyWith(fontWeight: FontWeight.w600, color: WbColors.amberText)),
            const SizedBox(height: 4),
            Text(detail.benefit!, style: WbText.caption),
          ],
        ),
      ),
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Persyaratan', style: WbText.label),
            const SizedBox(height: 4),
            Text(detail.requirement!, style: WbText.body.copyWith(color: WbColors.textSecondary)),
          ],
        ),
      ),
      Container(
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(WbRadius.md),
          border: Border.all(color: WbColors.slate300, width: 2, style: BorderStyle.solid),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.upload_file, size: 28, color: WbColors.actionPrimary),
            SizedBox(height: 8),
            Text('Upload Dokumen', style: TextStyle(color: WbColors.textSecondary)),
          ],
        ),
      ),
      WbPrimaryButton(label: 'Simpan', onPressed: _backToProfile),
    ];
  }

  // ---- Akun -------------------------------------------------------------

  List<Widget> _akunEmailContent() {
    return [
      WbInfoPanel(
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WbKeyValueRow(label: 'Email aktif', value: 'naufal@email.com'),
            WbKeyValueRow(label: 'Status', value: '✓ Terverifikasi', valueColor: WbColors.statusSuccess),
            WbKeyValueRow(label: 'Diverifikasi', value: '12 Mar 2024'),
          ],
        ),
      ),
      WbInfoPanel(
        background: WbColors.actionPrimaryContainer,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info, size: 20, color: WbColors.actionPrimary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Mengubah email membutuhkan verifikasi ulang lewat tautan yang dikirim ke email baru.',
                style: WbText.caption.copyWith(color: WbColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
      WbPrimaryButton(label: 'Ubah Email', onPressed: () {}),
    ];
  }

  List<Widget> _akunPhoneContent() {
    return [
      WbInfoPanel(
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WbKeyValueRow(label: 'Nomor aktif', value: '0812 3456 7890'),
            WbKeyValueRow(label: 'Status', value: '✓ Terverifikasi', valueColor: WbColors.statusSuccess),
          ],
        ),
      ),
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Riwayat Perubahan', style: WbText.label),
            const SizedBox(height: 4),
            Text('08 Jan 2023 · Diubah dari 0812 1111 2222', style: WbText.caption),
          ],
        ),
      ),
      WbPrimaryButton(label: 'Ubah Nomor · Kirim OTP', onPressed: () {}),
    ];
  }

  // ---- Password ---------------------------------------------------------

  void _askResetPassword() => _mutate(() => _passwordFlow = 'confirm');
  void _cancelResetPassword() => _mutate(() => _passwordFlow = 'idle');

  void _confirmResetPassword() {
    _mutate(() => _passwordFlow = 'loading');
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) _mutate(() => _passwordFlow = 'sent');
    });
  }

  List<Widget> _passwordInfoContent() {
    switch (_passwordFlow) {
      case 'confirm':
        return [
          WbInfoPanel(
            background: WbColors.amberSurface,
            child: Text(
              'Kirim tautan reset password ke naufal@email.com?',
              style: WbText.body.copyWith(fontWeight: FontWeight.w600, color: WbColors.amberText),
            ),
          ),
          Row(
            children: [
              Expanded(child: WbSecondaryButton(label: 'Batal', height: 44, onPressed: _cancelResetPassword)),
              const SizedBox(width: 10),
              Expanded(child: WbPrimaryButton(label: 'Kirim', height: 44, onPressed: _confirmResetPassword)),
            ],
          ),
        ];
      case 'loading':
        return [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PulsingDots(),
                SizedBox(height: 12),
                Text('Mengirim tautan...', style: TextStyle(color: WbColors.textSecondary)),
              ],
            ),
          ),
        ];
      case 'sent':
        return [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(color: WbColors.actionPrimaryContainer, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: const Icon(Icons.mark_email_read, size: 30, color: WbColors.statusSuccess),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tautan reset password berhasil dikirim ke naufal@email.com',
                  textAlign: TextAlign.center,
                  style: WbText.body.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ];
      default:
        return [
          WbInfoPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Keamanan Akun', style: WbText.label),
                const SizedBox(height: 4),
                Text(
                  'Password terakhir diubah 3 bulan lalu. Gunakan kombinasi huruf, angka, dan simbol untuk keamanan lebih baik.',
                  style: WbText.caption,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: WbColors.actionPrimaryContainer,
                foregroundColor: WbColors.actionPrimary,
                side: const BorderSide(color: WbColors.actionPrimary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(WbRadius.full)),
              ),
              child: Text('Ubah Password', style: WbText.label.copyWith(color: WbColors.actionPrimary)),
            ),
          ),
          WbSecondaryButton(label: 'Kirim Reset Link ke Email', onPressed: _askResetPassword),
        ];
    }
  }

  // ---- Verifikasi Email ---------------------------------------------------

  List<Widget> _verifEmailContent() {
    return [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(color: WbColors.actionPrimaryContainer, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: const Icon(Icons.verified, size: 26, color: WbColors.statusSuccess),
            ),
            const SizedBox(height: 10),
            Text('Email telah diverifikasi', style: WbText.body.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      WbInfoPanel(
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WbKeyValueRow(label: 'Tanggal verifikasi', value: '12 Mar 2024'),
            WbKeyValueRow(label: 'Device terakhir', value: 'Android · Solo'),
          ],
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Riwayat Verifikasi', style: WbText.label),
          const SizedBox(height: 4),
          Text('12 Mar 2024 · Verifikasi awal berhasil', style: WbText.caption),
        ],
      ),
    ];
  }

  // ---- Biometrik ----------------------------------------------------------

  List<Widget> _biometrikContent() {
    final on = _biometrikOn;
    return [
      Center(
        child: Container(
          width: 88,
          height: 88,
          decoration: const BoxDecoration(color: WbColors.actionPrimaryContainer, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: const Icon(Icons.fingerprint, size: 40, color: WbColors.actionPrimary),
        ),
      ),
      WbInfoPanel(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Status Biometrik', style: WbText.body.copyWith(fontWeight: FontWeight.w600)),
            Text(
              on ? 'Aktif' : 'Nonaktif',
              style: WbText.micro.copyWith(fontWeight: FontWeight.w700, color: on ? WbColors.statusSuccess : WbColors.textSecondary),
            ),
          ],
        ),
      ),
      Text(
        'Gunakan biometrik untuk masuk lebih cepat tanpa mengetik password setiap kali membuka WIRABUMI.',
        style: WbText.caption,
      ),
      Row(
        children: [
          Expanded(
            child: WbChoiceChip(
              label: 'Fingerprint',
              selected: _biometrikType == 'fingerprint',
              onTap: () => _mutate(() => _biometrikType = 'fingerprint'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: WbChoiceChip(
              label: 'Face ID',
              selected: _biometrikType == 'faceid',
              onTap: () => _mutate(() => _biometrikType = 'faceid'),
            ),
          ),
        ],
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Row(
          children: [
            Expanded(child: Text('Aktifkan Biometrik', style: WbText.body)),
            WbSwitch(value: on, onChanged: (_) => _mutate(() => _biometrikConfirmOpen = true)),
          ],
        ),
      ),
      if (_biometrikConfirmOpen)
        WbInfoPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                on ? 'Nonaktifkan biometrik untuk akun ini?' : 'Aktifkan biometrik untuk masuk lebih cepat?',
                style: WbText.body,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: WbSecondaryButton(
                      label: 'Batal',
                      height: 40,
                      onPressed: () => _mutate(() => _biometrikConfirmOpen = false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: WbPrimaryButton(
                      label: 'Konfirmasi',
                      height: 40,
                      onPressed: () {
                        final wasOn = _biometrikOn;
                        _mutate(() {
                          _biometrikOn = !wasOn;
                          _biometrikConfirmOpen = false;
                        });
                        _showToast(wasOn ? 'Biometrik dinonaktifkan' : 'Biometrik berhasil diaktifkan');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    ];
  }

  // ---- FAQ ----------------------------------------------------------------

  List<Widget> _faqContent() {
    final questions = (faqCategories[_faqOpenCategory] ?? const <FaqItem>[])
        .where((q) => q.q.toLowerCase().contains(_faqQuery.toLowerCase()))
        .toList();

    return [
      TextField(
        onChanged: (v) => _mutate(() => _faqQuery = v),
        style: WbText.body,
        decoration: InputDecoration(
          hintText: 'Cari pertanyaan...',
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(WbRadius.full), borderSide: const BorderSide(color: WbColors.slate200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(WbRadius.full), borderSide: const BorderSide(color: WbColors.slate200)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(WbRadius.full), borderSide: const BorderSide(color: WbColors.actionPrimary)),
        ),
      ),
      SizedBox(
        height: 32,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: faqCategoryList.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            final cat = faqCategoryList[i];
            return WbChoiceChip(
              label: cat,
              selected: _faqOpenCategory == cat,
              onTap: () => _mutate(() {
                _faqOpenCategory = cat;
                _faqOpenQuestion = null;
              }),
            );
          },
        ),
      ),
      Column(
        children: _gapped(
          questions.asMap().entries.map((entry) {
            final key = '$_faqOpenCategory${entry.key}';
            return _ExpandableRow(
              title: entry.value.q,
              body: entry.value.a,
              open: _faqOpenQuestion == key,
              onTap: () => _mutate(() => _faqOpenQuestion = _faqOpenQuestion == key ? null : key),
            );
          }).toList(),
          gap: 8,
        ),
      ),
    ];
  }

  // ---- Panduan --------------------------------------------------------------

  List<Widget> _panduanContent() {
    final step = panduanSteps[_panduanStep];
    final isFirst = _panduanStep == 0;
    final isLast = _panduanStep == panduanSteps.length - 1;
    return [
      WbProgressBar(value: (_panduanStep + 1) / panduanSteps.length),
      Text('Langkah ${_panduanStep + 1} / ${panduanSteps.length}', style: WbText.micro),
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: WbColors.actionPrimaryContainer, borderRadius: BorderRadius.circular(WbRadius.lg)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.auto_awesome, size: 36, color: WbColors.actionPrimary),
            const SizedBox(height: 10),
            Text(step.title, style: WbText.title, textAlign: TextAlign.center),
            Text(step.desc, style: WbText.body.copyWith(color: WbColors.textSecondary), textAlign: TextAlign.center),
          ],
        ),
      ),
      Row(
        children: [
          Expanded(
            child: Opacity(
              opacity: isFirst ? 0.5 : 1,
              child: WbSecondaryButton(
                label: 'Sebelumnya',
                onPressed: isFirst ? null : () => _mutate(() => _panduanStep -= 1),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Opacity(
              opacity: isLast ? 0.5 : 1,
              child: WbPrimaryButton(
                label: 'Selanjutnya',
                onPressed: isLast ? null : () => _mutate(() => _panduanStep += 1),
              ),
            ),
          ),
        ],
      ),
    ];
  }

  // ---- Hubungi Admin ----------------------------------------------------

  List<Widget> _adminContent() {
    return [
      WbInfoPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Jam Operasional', style: WbText.label),
            const SizedBox(height: 4),
            Text('Senin–Sabtu, 08.00–20.00 WIB', style: WbText.caption),
            Text('Response time rata-rata: 15 menit', style: WbText.caption),
          ],
        ),
      ),
      WbListRow(
        icon: Icons.chat,
        label: 'WhatsApp',
        showDivider: false,
        onTap: () => _mutate(() => _adminConfirmOpen = true),
      ),
      WbListRow(icon: Icons.mail, label: 'Email · admin@wirabumi.id', showDivider: false, onTap: () {}),
      Opacity(
        opacity: 0.6,
        child: WbSwitchRow(
          icon: Icons.forum,
          label: 'Live Chat',
          showDivider: false,
          trailing: Text('Coming Soon', style: WbText.micro),
        ),
      ),
      if (_adminConfirmOpen)
        WbInfoPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Buka WhatsApp untuk menghubungi Admin WIRABUMI?', style: WbText.body),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: WbSecondaryButton(
                      label: 'Batal',
                      height: 40,
                      onPressed: () => _mutate(() => _adminConfirmOpen = false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: WbPrimaryButton(
                      label: 'Buka WhatsApp',
                      height: 40,
                      background: WbColors.statusSuccess,
                      onPressed: () {
                        _mutate(() => _adminConfirmOpen = false);
                        _showToast('Membuka WhatsApp...');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    ];
  }

  // ---- Privacy Policy -----------------------------------------------------

  List<Widget> _privacyContent() {
    return [
      Column(
        children: _gapped(
          privacySections.map((sec) {
            final open = _privacyOpenSection == sec.key;
            return _ExpandableRow(
              title: sec.label,
              body: sec.body,
              open: open,
              onTap: () => _mutate(() => _privacyOpenSection = open ? null : sec.key),
            );
          }).toList(),
          gap: 8,
        ),
      ),
    ];
  }

  // ---- Simple info screens (Google Account / PIN / Perangkat Login) ------

  List<Widget> _simpleInfoContent(SimpleInfo info) {
    return [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(color: WbColors.actionPrimaryContainer, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Icon(info.icon, size: 30, color: WbColors.actionPrimary),
            ),
            const SizedBox(height: 12),
            Text(info.desc, textAlign: TextAlign.center, style: WbText.body.copyWith(color: WbColors.textSecondary)),
          ],
        ),
      ),
      WbPrimaryButton(label: info.cta, onPressed: _backToProfile),
    ];
  }
}

/// Simple polyline sparkline, replicating the mockup's inline SVG trend lines.
class _Sparkline extends StatelessWidget {
  final List<Offset> points;
  final Size viewBox;

  const _Sparkline({required this.points, required this.viewBox});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: CustomPaint(painter: _SparklinePainter(points: points, viewBox: viewBox)),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<Offset> points;
  final Size viewBox;

  const _SparklinePainter({required this.points, required this.viewBox});

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / viewBox.width;
    final scaleY = size.height / viewBox.height;
    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = Offset(points[i].dx * scaleX, points[i].dy * scaleY);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    final paint = Paint()
      ..color = WbColors.actionPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.viewBox != viewBox;
}

/// Three-dot loading indicator, replicating the mockup's staggered
/// 900ms `wb-fade` pulse used while the password reset link "sends".
class _PulsingDots extends StatefulWidget {
  const _PulsingDots();

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return Padding(
          padding: EdgeInsets.only(left: i == 0 ? 0 : 6),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = (_controller.value + i / 3) % 1.0;
              final opacity = 0.25 + 0.75 * (1 - (t - 0.5).abs() * 2);
              return Opacity(opacity: opacity.clamp(0.25, 1.0), child: child);
            },
            child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: WbColors.actionPrimary, shape: BoxShape.circle)),
          ),
        );
      }),
    );
  }
}

/// Expandable question/answer row used by the FAQ and Privacy Policy screens.
class _ExpandableRow extends StatelessWidget {
  final String title;
  final String body;
  final bool open;
  final VoidCallback onTap;

  const _ExpandableRow({required this.title, required this.body, required this.open, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: WbColors.slate50, borderRadius: BorderRadius.circular(WbRadius.md)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(child: Text(title, style: WbText.body.copyWith(fontWeight: FontWeight.w600))),
                  Icon(open ? Icons.expand_less : Icons.expand_more, size: 20, color: WbColors.textSecondary),
                ],
              ),
            ),
          ),
          if (open)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Text(body, style: WbText.caption),
            ),
        ],
      ),
    );
  }
}

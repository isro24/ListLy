// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsSectionDisplay => 'Tampilan';

  @override
  String get settingsDarkMode => 'Mode Gelap';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsComingSoon => 'Segera Hadir';

  @override
  String get settingsDeleteAllData => 'Hapus Semua Data';

  @override
  String get settingsDeleteAllDataSubtitle => 'Hapus permanen semua data item';

  @override
  String get settingsSectionSecurity => 'Keamanan';

  @override
  String get settingsAppLock => 'Kunci Aplikasi';

  @override
  String get settingsAppLockSubtitle => 'Tambahkan keamanan ekstra';

  @override
  String get settingsPrivacy => 'Privasi';

  @override
  String get settingsPrivacySubtitle => 'Atur konten sensitif 18+';

  @override
  String get settingsSectionAbout => 'Tentang Aplikasi';

  @override
  String get settingsVersion => 'Versi';

  @override
  String get settingsSelectLanguage => 'Pilih Bahasa';

  @override
  String get settingsSectionData => 'Cadangkan & Data';

  @override
  String get settingsBackupData => 'Cadangkan Data';

  @override
  String get settingsBackupDataSubtitle => 'Simpan seluruh data ke file untuk dipulihkan nanti';

  @override
  String get settingsRestoreData => 'Pulihkan Data';

  @override
  String get settingsRestoreDataSubtitle => 'Muat data dari file cadangan';

  @override
  String get settingsExportData => 'Ekspor Laporan';

  @override
  String get settingsExportDataSubtitle => 'Buat dokumen PDF dari datamu';

  @override
  String get restoreDialogTitle => 'Pilih Metode Pemulihan';

  @override
  String get restoreOptionWipeTitle => 'Ganti Total';

  @override
  String get restoreOptionWipeSubtitle => 'Hapus semua data saat ini dan ganti dengan data dari file.';

  @override
  String get restoreOptionMergeOverwriteTitle => 'Gabungkan & Timpa';

  @override
  String get restoreOptionMergeOverwriteSubtitle => 'Tambahkan data baru dan perbarui data yang sudah ada dari file.';

  @override
  String get restoreOptionMergeSkipTitle => 'Gabungkan & Lewati';

  @override
  String get restoreOptionMergeSkipSubtitle => 'Hanya tambahkan data yang belum ada, jangan ubah data lama.';

  @override
  String get snackbarBackupSuccess => 'Data berhasil dicadangkan!';

  @override
  String get snackbarBackupFailed => 'Gagal mencadangkan data.';

  @override
  String get snackbarRestoreSuccess => 'Data berhasil dipulihkan!';

  @override
  String get snackbarRestoreFailed => 'Gagal memulihkan data atau file tidak valid.';

  @override
  String get snackbarExportPdfSuccess => 'Berhasil mengekspor PDF!';

  @override
  String get snackbarExportPdfFailed => 'Gagal mengekspor PDF.';

  @override
  String get snackbarDeleteSuccess => 'Semua data item telah dihapus.';

  @override
  String get snackbarAppLockDeactivated => 'Kunci Aplikasi Dinonaktifkan';

  @override
  String snackbarCountDeleteSuccess(Object count) {
    return '$count item telah dihapus.';
  }

  @override
  String get snackbarSingleDeleteSuccess => 'Item telah dihapus.';

  @override
  String get confirmBackupMessage => 'Proses ini akan membuat file cadangan JSON dari semua data Anda. Lanjutkan?';

  @override
  String get confirmExportMessage => 'Proses ini akan membuat file laporan PDF dari semua data Anda dan mungkin memakan waktu. Lanjutkan?';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsNoData => 'Belum ada data';

  @override
  String get addItemHint => 'Tambahkan item untuk melihat statistik';

  @override
  String get statsSummaryTotal => 'Total';

  @override
  String get statsChartDistributionByType => 'Distribusi Berdasarkan Jenis';

  @override
  String get statsChartDistributionByStatus => 'Distribusi Status';

  @override
  String get statsChartRecentItems => 'Item Terbaru';

  @override
  String statsItemCardTypePrefix(Object typeName) {
    return 'Jenis: $typeName';
  }

  @override
  String get homePage => 'Beranda';

  @override
  String homeAppBarItemsSelected(Object count) {
    return '$count item terpilih';
  }

  @override
  String get homeSearchHint => 'Cari berdasarkan judul...';

  @override
  String homeDialogEditProgressTitle(Object title) {
    return 'Ubah Progres: $title';
  }

  @override
  String get homeDialogEditProgressLabel => 'Progres Terakhir';

  @override
  String get homeDialogEditProgressHint => 'Contoh: 120';

  @override
  String get homeFilterTitle => 'Filter';

  @override
  String get homeFilterApply => 'Terapkan Filter';

  @override
  String get homeFilterSort => 'Urutkan';

  @override
  String get homeFilterReset => 'Reset Filter';

  @override
  String get homeEmptyListTitle => 'Tidak ada data';

  @override
  String get homeEmptyListSubtitle => 'Tambahkan data dengan menekan tombol +';

  @override
  String homeItemCardLastProgress(Object progressType, Object progressValue) {
    return '$progressType terakhir: $progressValue';
  }

  @override
  String get homeItemCardRatingSuffix => '/10';

  @override
  String get formUpdateItemTitle => 'Edit Item';

  @override
  String get formAddItemTitle => 'Tambah Item';

  @override
  String get formUpdating => 'Mengubah...';

  @override
  String get formSaving => 'Menyimpan...';

  @override
  String get formSuccessUpdate => 'Data berhasil diubah';

  @override
  String get formSuccessSave => 'Data berhasil disimpan';

  @override
  String get formErrorUpdate => 'Gagal memperbarui. Periksa semua kolom yang wajib diisi.';

  @override
  String get formErrorSave => 'Gagal menyimpan. Periksa semua kolom yang wajib diisi.';

  @override
  String get formSectionBasic => 'Info Dasar';

  @override
  String get formSectionDetails => 'Detail';

  @override
  String get formSectionProgressRating => 'Progres & Rating';

  @override
  String get formSectionAdditional => 'Info Tambahan';

  @override
  String get formFieldSelectGenreTitle => 'Pilih Genre';

  @override
  String get formValidatorMinOneGenre => 'Harus memilih minimal satu genre';

  @override
  String get formFieldReleaseDay => 'Hari Rilis';

  @override
  String get formFieldProgress => 'Progres';

  @override
  String get formFieldCount => 'Jumlah';

  @override
  String get formSectionImages => 'Gambar';

  @override
  String get formFieldCoverImage => 'Sampul Gambar';

  @override
  String get formFieldCoverImageHint => 'Pilih Gambar Sampul';

  @override
  String get formFieldBannerImage => 'Gambar Banner';

  @override
  String get formFieldBannerImageHint => 'Pilih Gambar Banner';

  @override
  String get formRatingSuffix => ' / 10';

  @override
  String formFieldRequired(Object field) {
    return '$field wajib diisi';
  }

  @override
  String get formFieldSelectType => 'Harap pilih type';

  @override
  String get replaceDataTitle => 'Ganti data?';

  @override
  String get replaceDataContent => 'Apakah Anda ingin mengganti data yang ada dengan data dari internet?';

  @override
  String get duplicateItemError => 'Item dengan judul dan tipe yang sama sudah ada!';

  @override
  String get progressUpdated => 'Progress berhasil diubah';

  @override
  String get progressFailed => 'Gagal mengubah progress';

  @override
  String detailRatingLabel(Object ratingValue) {
    return 'Rating: $ratingValue/10';
  }

  @override
  String get detailSectionInfo => 'Informasi';

  @override
  String get detailCreatedOn => 'Dibuat pada';

  @override
  String get detailUpdatedOn => 'Diubah pada';

  @override
  String get globalSearch => 'Cari';

  @override
  String get detailSource => 'Sumber';

  @override
  String get pinLockTitle => 'Masukkan PIN Anda';

  @override
  String get pinLockIncorrect => 'PIN salah.';

  @override
  String get pinSetupCreate => 'Buat PIN Baru';

  @override
  String get pinSetupConfirm => 'Konfirmasi PIN';

  @override
  String get pinSetupSuccess => 'Kunci Aplikasi Diaktifkan';

  @override
  String get pinSetupMismatch => 'PIN tidak cocok.';

  @override
  String get confirmDeleteTitle => 'Konfirmasi Hapus Data';

  @override
  String get confirmDeleteMessage => 'Apakah Anda yakin ingin menghapus semua data item?';

  @override
  String get confirmDeleteWrongPin => 'Sandi salah.';

  @override
  String get pinSetupTitle => 'Buat PIN';

  @override
  String get pinSetupConfirmTitle => 'Konfirmasi PIN';

  @override
  String get pinSetupConfirmHint => 'Konfirmasi PIN';

  @override
  String get pinInputTitle => 'Masukkan PIN';

  @override
  String get pinInputConfirm => 'Lanjut';

  @override
  String get pinInputWrong => 'PIN salah.';

  @override
  String get privacyAdultContentTitle => 'Konten 18+';

  @override
  String get privacyAdultContentSubtitle => 'Lindungi dari konten dewasa';

  @override
  String get privacyAdultContentSwitch => 'Sembunyikan Konten 18+';

  @override
  String confirmDeleteSelectedItems(Object count) {
    return 'Apakah Anda yakin ingin menghapus $count item yang dipilih?';
  }

  @override
  String confirmDeleteSingleItem(Object item) {
    return 'Anda yakin ingin menghapus \"$item\"?';
  }

  @override
  String get formAnilistNotFound => 'Hasil yang cocok tidak ditemukan';

  @override
  String get globalMonthJan => 'Jan';

  @override
  String get globalMonthFeb => 'Feb';

  @override
  String get globalMonthMar => 'Mar';

  @override
  String get globalMonthApr => 'Apr';

  @override
  String get globalMonthMay => 'Mei';

  @override
  String get globalMonthJun => 'Jun';

  @override
  String get globalMonthJul => 'Jul';

  @override
  String get globalMonthAug => 'Agu';

  @override
  String get globalMonthSep => 'Sep';

  @override
  String get globalMonthOct => 'Okt';

  @override
  String get globalMonthNov => 'Nov';

  @override
  String get globalMonthDec => 'Des';

  @override
  String get globalDayMonday => 'Senin';

  @override
  String get globalDayTuesday => 'Selasa';

  @override
  String get globalDayWednesday => 'Rabu';

  @override
  String get globalDayThursday => 'Kamis';

  @override
  String get globalDayFriday => 'Jumat';

  @override
  String get globalDaySaturday => 'Sabtu';

  @override
  String get globalDaySunday => 'Minggu';

  @override
  String get globalProgressTypeChapter => 'Chapter';

  @override
  String get globalProgressTypeEpisode => 'Episode';

  @override
  String get globalCancel => 'Batal';

  @override
  String get globalContinue => 'Lanjutkan';

  @override
  String get globalSave => 'Simpan';

  @override
  String get globalEdit => 'Edit';

  @override
  String get globalStatus => 'Status';

  @override
  String get globalType => 'Jenis';

  @override
  String get globalGenre => 'Genre';

  @override
  String get globalTitle => 'Judul';

  @override
  String get globalDescription => 'Deskripsi';

  @override
  String get globalNotes => 'Catatan';

  @override
  String get globalRating => 'Rating';

  @override
  String get globalDelete => 'Hapus';

  @override
  String get globalClose => 'Tutup';

  @override
  String get globalPin => 'PIN';

  @override
  String get globalPinned => 'Sematkan';

  @override
  String get globalUnpin => 'Lepas semat';

  @override
  String get globalNone => 'Tidak ada';

  @override
  String get homeFilterSortUpdatedLatest => 'Terbaru';

  @override
  String get homeFilterSortUpdatedOldest => 'Terlama';

  @override
  String get homeFilterSortTitleAtoZ => 'Judul (A-Z)';

  @override
  String get homeFilterSortTitleZtoA => 'Judul (Z-A)';

  @override
  String get homeFilterSortRatingHighest => 'Rating (Tertinggi)';

  @override
  String get homeFilterSortRatingLowest => 'Rating (Terendah)';

  @override
  String get homeFilterSortProgressMost => 'Progres (Terbanyak)';

  @override
  String get homeFilterSortProgressLeast => 'Progres (Terdikit)';

  @override
  String get homeFilterSortReleaseDateNewest => 'Tanggal Rilis (Terbaru)';

  @override
  String get homeFilterSortReleaseDateOldest => 'Tanggal Rilis (Terlama)';

  @override
  String get statusOriginalOngoing => 'Sedang Berjalan';

  @override
  String get statusOriginalFinished => 'Selesai';

  @override
  String get statusOriginalUpcoming => 'Belum Dimulai';

  @override
  String get statusUserPlanToWatch => 'Rencana Ditonton';

  @override
  String get statusUserWatching => 'Sedang Menonton';

  @override
  String get statusUserPlanToRead => 'Rencana Dibaca';

  @override
  String get statusUserReading => 'Sedang Membaca';

  @override
  String get statusUserOnHold => 'Tertunda';

  @override
  String get statusUserDropped => 'Ditinggalkan';

  @override
  String get statusUserPlan => 'Membaca / Menonton';

  @override
  String get statusUserCompleted => 'Selesai';

  @override
  String get statusOriginal => 'Status Asli';

  @override
  String get statusUser => 'Status Saya';
}

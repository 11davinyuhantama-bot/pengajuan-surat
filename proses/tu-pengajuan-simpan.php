<?php
require_once __DIR__.'/../config/auth.php';require_role(['tu']);
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Location: ../tu/pengajuan.php');exit;}
csrf_check();
try{
    $studentId=(int)($_POST['siswa_user_id']??0);$typeId=(int)($_POST['jenis_surat_id']??0);$need=trim($_POST['keperluan']??'');
    if(!$studentId||!$typeId||$need==='')throw new RuntimeException('Siswa, jenis surat, dan keperluan wajib diisi.');
    $student=$pdo->prepare("SELECT id FROM users WHERE id=? AND role='siswa'");$student->execute([$studentId]);if(!$student->fetch())throw new RuntimeException('Siswa tidak ditemukan.');
    $type=$pdo->prepare("SELECT id FROM jenis_surat WHERE id=? AND status='aktif'");$type->execute([$typeId]);if(!$type->fetch())throw new RuntimeException('Jenis surat tidak aktif atau tidak tersedia.');
    $file=upload_file();$pdo->beginTransaction();$temporary='TMP-'.bin2hex(random_bytes(12));
    $insert=$pdo->prepare("INSERT INTO pengajuan_surat(kode_registrasi,user_id,jenis_surat_id,keperluan,lampiran,status) VALUES(?,?,?,?,?,'Menunggu Verifikasi TU')");
    $insert->execute([$temporary,$studentId,$typeId,$need,$file]);$id=(int)$pdo->lastInsertId();$code=sprintf('REG-%s-%04d',date('Y'),$id);
    $pdo->prepare('UPDATE pengajuan_surat SET kode_registrasi=? WHERE id=?')->execute([$code,$id]);
    activity($pdo,$id,(int)user()['id'],'','Menunggu Verifikasi TU','Pengajuan dibuat oleh TU atas nama siswa.');
    $pdo->commit();flash('success','Pengajuan untuk siswa berhasil dikirim. Nomor registrasi: '.$code);
}catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();flash('danger',$e->getMessage());}
header('Location: ../tu/daftar-pengajuan.php');exit;

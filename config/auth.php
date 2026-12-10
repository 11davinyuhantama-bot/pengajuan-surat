<?php
declare(strict_types=1);
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_set_cookie_params(['httponly'=>true,'secure'=>!empty($_SERVER['HTTPS']),'samesite'=>'Lax']);
    session_start();
}
require_once __DIR__.'/database.php';
function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function csrf(): string { if (empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function csrf_check(): void { if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) { http_response_code(403); exit('Token keamanan tidak valid. Muat ulang halaman.'); } }
function require_login(): void { if (empty($_SESSION['user'])) { header('Location: /sistem_pengajuan_surat/login.php'); exit; } }
function require_role(array $roles): void { require_login(); if (!in_array($_SESSION['user']['role'], $roles, true)) { http_response_code(403); exit('Anda tidak memiliki akses ke halaman ini.'); } }
function user(): array { return $_SESSION['user'] ?? []; }
function go_home(): void { $r=user()['role']??''; header('Location: /sistem_pengajuan_surat/'.(['siswa'=>'siswa/dashboard.php','tu'=>'tu/dashboard.php','pejabat'=>'pejabat/dashboard.php','admin'=>'admin/dashboard.php'][$r]??'login.php')); exit; }
function flash(string $type,string $message): void { $_SESSION['flash']=[$type,$message]; }
function status_list(): array { return ['Menunggu Verifikasi TU','Perlu Perbaikan','Menunggu Persetujuan','Disetujui','Ditolak TU','Ditolak Pejabat','Selesai']; }
function reg_code(PDO $pdo): string { $year=date('Y'); $q=$pdo->prepare("SELECT COUNT(*) FROM pengajuan_surat WHERE YEAR(tanggal_pengajuan)=?"); $q->execute([$year]); return sprintf('REG-%s-%04d',$year,(int)$q->fetchColumn()+1); }
function activity(PDO $pdo,int $pid,int $uid,string $old,string $new,string $note=''): void { $s=$pdo->prepare('INSERT INTO riwayat_pengajuan(pengajuan_id,user_id,status_sebelumnya,status_baru,catatan,waktu) VALUES(?,?,?,?,?,NOW())'); $s->execute([$pid,$uid,$old,$new,$note]); }
function upload_file(string $field='lampiran'): ?string { if (empty($_FILES[$field]['name'])) return null; $f=$_FILES[$field]; if ($f['error']!==UPLOAD_ERR_OK || $f['size']>2*1024*1024) throw new RuntimeException('Berkas wajib valid dan maksimal 2 MB.'); $ext=strtolower(pathinfo($f['name'],PATHINFO_EXTENSION)); $allowed=['pdf'=>['application/pdf'],'jpg'=>['image/jpeg'],'jpeg'=>['image/jpeg'],'png'=>['image/png']]; $mime=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']); if (!isset($allowed[$ext]) || !in_array($mime,$allowed[$ext],true)) throw new RuntimeException('Format berkas harus PDF, JPG, atau PNG.'); $name=bin2hex(random_bytes(20)).'.'.$ext; $dest=dirname(__DIR__).'/uploads/'.$name; if (!move_uploaded_file($f['tmp_name'],$dest)) throw new RuntimeException('Gagal menyimpan berkas.'); return $name; }

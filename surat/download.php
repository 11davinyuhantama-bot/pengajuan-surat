<?php
require_once __DIR__.'/../config/auth.php';
require_login();
$id=(int)($_GET['id']??0);
$s=$pdo->prepare('SELECT p.*,u.nama,st.nis,st.kelas,j.nama_surat,n.nomor_lengkap FROM pengajuan_surat p JOIN users u ON u.id=p.user_id JOIN siswa st ON st.user_id=u.id JOIN jenis_surat j ON j.id=p.jenis_surat_id JOIN nomor_surat n ON n.pengajuan_id=p.id WHERE p.id=? AND p.status IN ("Disetujui","Selesai")');
$s->execute([$id]);$p=$s->fetch();
if(!$p){http_response_code(404);exit('Surat tidak tersedia.');}
if(user()['role']==='siswa'&&(int)$p['user_id']!==(int)user()['id']){http_response_code(403);exit('Akses ditolak.');}
$logo=__DIR__.'/../assets/img/logo-sekolah.jpg';
$autoload=__DIR__.'/../vendor/autoload.php';
if(is_file($autoload)){
    require $autoload;
    $logoTag=is_file($logo)?'<img src="data:image/jpeg;base64,'.base64_encode(file_get_contents($logo)).'" style="width:75px;height:90px;object-fit:contain">':'';
    $esc=static fn($v)=>htmlspecialchars((string)$v,ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');
    $html='<div style="text-align:center;border-bottom:3px double #111;padding-bottom:12px">'.$logoTag.'<h2 style="margin:0">SMK PGRI 2</h2><div>Jl. Pendidikan No. 1 · Indonesia</div></div><h3 style="text-align:center;text-decoration:underline;margin-top:30px">'.$esc(mb_strtoupper($p['nama_surat'])).'</h3><p style="text-align:center">Nomor: '.$esc($p['nomor_lengkap']).'</p><p>Yang bertanda tangan di bawah ini menerangkan bahwa:</p><p>Nama: <b>'.$esc($p['nama']).'</b><br>NIS: '.$esc($p['nis']).'<br>Kelas: '.$esc($p['kelas']).'</p><p>Adalah benar siswa pada instansi kami.</p><p>Surat keterangan ini dibuat untuk keperluan '.$esc($p['keperluan']).'.</p><p>Demikian surat ini dibuat agar dapat dipergunakan sebagaimana mestinya.</p><p style="text-align:right;margin-top:60px">Tempat, '.date('d F Y').'<br>Kepala Sekolah<br><br><br><b>(Nama Kepala Sekolah)</b></p><small>Draf siap tanda tangan; bukan tanda tangan elektronik resmi.</small>';
    $d=new Dompdf\Dompdf();$d->loadHtml($html,'UTF-8');$d->setPaper('A4');$d->render();$d->stream('surat-'.$id.'.pdf');exit;
}
?><!doctype html><html lang="id"><meta charset="utf-8"><title>Surat <?=e($p['kode_registrasi'])?></title><style>body{font:16px Arial;max-width:800px;margin:50px auto;line-height:1.7}.kop{display:flex;align-items:center;justify-content:center;gap:18px;text-align:center;border-bottom:3px double;padding-bottom:12px}.kop img{height:95px}h2,h3,p.center{text-align:center}hr{border:2px solid}@media print{body{margin:20mm auto}}</style><body><div class="kop"><img src="../assets/img/logo-sekolah.jpg" alt="Logo SMK PGRI 2"><div><h2>SMK PGRI 2</h2><p>Jl. Pendidikan No. 1 · Indonesia</p></div></div><h3><u><?=e(mb_strtoupper($p['nama_surat']))?></u></h3><p class="center">Nomor: <?=e($p['nomor_lengkap'])?></p><p>Yang bertanda tangan di bawah ini menerangkan bahwa:</p><p>Nama: <?=e($p['nama'])?><br>NIS: <?=e($p['nis'])?><br>Kelas: <?=e($p['kelas'])?></p><p>Adalah benar siswa pada instansi kami.</p><p>Surat ini dibuat untuk keperluan <?=e($p['keperluan'])?>.</p><p>Demikian surat ini dibuat agar dapat dipergunakan sebagaimana mestinya.</p><p style="text-align:right;margin-top:60px">Tempat, <?=e(date('d F Y'))?><br>Kepala Sekolah<br><br><br>(Nama Kepala Sekolah)</p><small>Draf siap tanda tangan; bukan tanda tangan elektronik resmi.</small><script>window.print()</script></body></html>

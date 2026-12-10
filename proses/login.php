<?php
require_once __DIR__.'/../config/auth.php';
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Location: ../login.php');exit;}
csrf_check();
$rfid=trim($_POST['rfid_code']??'');$u=null;
if($rfid!==''){
    // RFID is enabled for the administrator account only.
    $column=$pdo->query("SHOW COLUMNS FROM users LIKE 'rfid_code'")->fetch();
    if(!$column){flash('warning','Database belum diperbarui untuk login RFID. Jalankan ALTER TABLE users ADD COLUMN rfid_code VARCHAR(50) NULL UNIQUE; lalu set kode RFID admin.');header('Location: ../login.php');exit;}
    $s=$pdo->prepare("SELECT id,nama,username,password,role FROM users WHERE rfid_code=? AND role='admin' LIMIT 1");
    $s->execute([$rfid]);$u=$s->fetch();
}else{
    $name=trim($_POST['username']??'');$pass=(string)($_POST['password']??'');
    if($name!==''&&$pass!==''){$s=$pdo->prepare('SELECT id,nama,username,password,role FROM users WHERE username=? LIMIT 1');$s->execute([$name]);$candidate=$s->fetch();if($candidate&&password_verify($pass,$candidate['password']))$u=$candidate;}
}
if(!$u){flash('danger','Data login atau kode RFID tidak valid.');header('Location: ../login.php');exit;}
session_regenerate_id(true);unset($u['password']);$_SESSION['user']=$u;go_home();

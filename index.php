<?php require_once __DIR__.'/config/auth.php'; if(empty($_SESSION['user'])){header('Location: login.php');exit;} go_home();

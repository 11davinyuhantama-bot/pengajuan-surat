<?php // Endpoint kompatibilitas: penerbitan surat hanya melalui persetujuan pejabat.
require_once __DIR__.'/../config/auth.php';require_role(['pejabat']);header('Location: ../pejabat/persetujuan.php');exit;

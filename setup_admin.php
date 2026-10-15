<?php
// Jalankan sekali setelah impor SQL: buka http://localhost/inventaris-kampus/setup_admin.php
require_once __DIR__.'/config.php';
$hash=password_hash('Admin123!',PASSWORD_DEFAULT);
$stmt=$pdo->prepare("UPDATE users SET password=? WHERE email='admin@inventaris.local'");$stmt->execute([$hash]);
echo '<!doctype html><meta charset="utf-8"><title>Setup admin</title><p>Password admin demo berhasil disiapkan.</p><p>Email: <b>admin@inventaris.local</b></p><p>Password: <b>Admin123!</b></p><p><b>Segera hapus file setup_admin.php setelah berhasil login.</b></p><p><a href="login.php">Buka halaman login</a></p>';

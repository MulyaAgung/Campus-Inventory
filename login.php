<?php
require_once __DIR__.'/config.php';
if (!empty($_SESSION['user'])) { header('Location: dashboard.php'); exit; }
$error='';
if ($_SERVER['REQUEST_METHOD']==='POST') {
    if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) $error='Sesi formulir kedaluwarsa. Muat ulang halaman.';
    else {
        $email=filter_var(trim($_POST['email'] ?? ''), FILTER_VALIDATE_EMAIL);
        $password=$_POST['password'] ?? '';
        if (!$email || $password==='') $error='Masukkan email dan kata sandi yang valid.';
        else {
            $stmt=$pdo->prepare('SELECT id,nama,email,password,role FROM users WHERE email=? LIMIT 1'); $stmt->execute([$email]); $user=$stmt->fetch();
            if ($user && password_verify($password,$user['password'])) { session_regenerate_id(true); unset($user['password']); $_SESSION['user']=$user; header('Location: dashboard.php'); exit; }
            $error='Email atau kata sandi salah.';
        }
    }
}
if (empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32));
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Masuk — Inventaris Kampus</title><link rel="stylesheet" href="assets/style.css"></head><body class="login-page"><main class="login-shell"><section class="login-art"><div class="brand-mark">IK</div><p class="eyebrow">SISTEM MANAJEMEN KAMPUS</p><h1>Inventaris rapi,<br>aktivitas terkendali.</h1><p>Kelola barang, pantau peminjaman, dan dokumentasikan setiap transaksi dalam satu tempat.</p><div class="art-footer">Sistem Peminjaman Inventaris · UDINUS</div></section><section class="login-form"><div class="mobile-brand"><div class="brand-mark">IK</div><strong>Inventaris Kampus</strong></div><p class="eyebrow">SELAMAT DATANG</p><h2>Masuk ke akun</h2><p class="muted">Gunakan akun administrator untuk melanjutkan.</p><?php if($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?><form method="post" class="stack-form"><input type="hidden" name="csrf" value="<?=e($_SESSION['csrf'])?>"><label>Email<input type="email" name="email" placeholder="admin@inventaris.local" required autocomplete="username" value="<?=e($_POST['email'] ?? '')?>"></label><label>Kata sandi<input type="password" name="password" placeholder="Masukkan kata sandi" required autocomplete="current-password"></label><button class="btn primary full" type="submit">Masuk ke dashboard <span>→</span></button></form><div class="demo-hint"><strong>Akun demo awal</strong><br>Email: admin@inventaris.local<br>Kata sandi: Admin123!</div><p class="login-note">Untuk penggunaan nyata, ubah kata sandi demo setelah login.</p></section></main></body></html>

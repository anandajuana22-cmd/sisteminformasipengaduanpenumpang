<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sistem Pengaduan Pelanggan</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f4f4f4;
}

header{
    background:#0066cc;
    color:white;
    padding:20px;
    text-align:center;
}

nav{
    background:#004c99;
    padding:10px;
    text-align:center;
}

nav a{
    color:white;
    text-decoration:none;
    margin:0 15px;
    font-weight:bold;
}

.container{
    width:90%;
    max-width:700px;
    margin:30px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    margin-bottom:20px;
    color:#0066cc;
}

label{
    display:block;
    margin-top:15px;
    margin-bottom:5px;
    font-weight:bold;
}

input,
select,
textarea{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
}

textarea{
    resize:vertical;
}

button{
    margin-top:20px;
    width:100%;
    padding:12px;
    background:#0066cc;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#004999;
}

footer{
    text-align:center;
    padding:15px;
    margin-top:30px;
    background:#0066cc;
    color:white;
}
</style>

</head>
<body>

<header>
    <h1>Sistem Informasi Pengaduan Pelanggan</h1>
    <p>Melayani Pengaduan dengan Cepat dan Mudah</p>
</header>

<nav>
    <a href="#">Beranda</a>
    <a href="#">Pengaduan</a>
    <a href="#">Kontak</a>
</nav>

<div class="container">

    <h2>Form Pengaduan Pelanggan</h2>

    <form>

        <label>Nama Lengkap</label>
        <input type="text" placeholder="Masukkan nama Anda" required>

        <label>Email</label>
        <input type="email" placeholder="Masukkan email" required>

        <label>Nomor HP</label>
        <input type="tel" placeholder="08xxxxxxxxxx" required>

        <label>Kategori Pengaduan</label>
        <select required>
            <option value="">-- Pilih Kategori --</option>
            <option>Pelayanan</option>
            <option>Produk</option>
            <option>Pembayaran</option>
            <option>Pengiriman</option>
            <option>Lainnya</option>
        </select>

        <label>Judul Pengaduan</label>
        <input type="text" placeholder="Masukkan judul pengaduan" required>

        <label>Deskripsi Pengaduan</label>
        <textarea rows="6" placeholder="Tuliskan pengaduan Anda..." required></textarea>

        <label>Upload Bukti</label>
        <input type="file">

        <button type="submit">
            Kirim Pengaduan
        </button>

    </form>

</div>

<footer>
    © 2026 Sistem Informasi Pengaduan Pelanggan
</footer>

</body>
</html>

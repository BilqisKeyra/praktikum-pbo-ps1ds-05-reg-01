<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Tambah Barang</title>
</head>
<body>
    <h2>Tambah Barang</h2>
    <form method="post" action="BarangServlet">
        Nama Barang: <input type="text" name="nama" required /><br /><br />
        <input type="submit" value="Simpan" />
    </form>
    <a href="daftarbarang.jsp">Lihat Daftar Barang</a>
</body>
</html>
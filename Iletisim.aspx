<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Iletisim.aspx.cs" Inherits="PersonelYonetim.Iletisim" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>İletişim - OKÜ</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f6f9; margin: 0; display: flex; flex-direction: column; min-height: 100vh; }
        .navbar { background-color: #b30000; color: white; padding: 15px 50px; display: flex; justify-content: space-between; align-items: center; }
        .nav-links a { color: white; text-decoration: none; margin-left: 25px; font-weight: 500; transition: 0.3s; }
        .nav-links a:hover { color: #ffd700; }
        .content-wrapper { flex: 1; padding: 40px; display: flex; justify-content: center; }
        .container { width: 50%; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); border-top: 5px solid #b30000; }
        .contact-item { display: flex; align-items: center; margin-bottom: 20px; font-size: 16px; color: #444; }
        .contact-item i { font-size: 24px; color: #b30000; margin-right: 15px; width: 30px; text-align: center; }
        .footer { background-color: #222; color: #aaa; text-align: center; padding: 25px; font-size: 13px; border-top: 4px solid #b30000; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="logo"><i class="fas fa-university"></i> OKÜ PERSONEL</div>
            <div class="nav-links">
                <a href="Default.aspx"><i class="fas fa-home"></i> Ana Sayfa</a>
                <a href="Default.aspx"><i class="fas fa-users"></i> Personel Listesi</a>
                <a href="Hakkimizda.aspx"><i class="fas fa-info-circle"></i> Hakkımızda</a>
                <a href="Iletisim.aspx"><i class="fas fa-envelope"></i> İletişim</a>
            </div>
        </div>

        <div class="content-wrapper">
            <div class="container">
                <h2 style="text-align:center; color:#333;">İletişim Bilgileri</h2>
                <hr style="margin-bottom:30px; border:0; border-top:1px solid #eee;" />
                
                <div class="contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <span><strong>Adres:</strong> Osmaniye Korkut Ata Üniversitesi, Karacaoğlan Yerleşkesi, 80000 Osmaniye</span>
                </div>
                
                <div class="contact-item">
                    <i class="fas fa-phone-alt"></i>
                    <span><strong>Telefon:</strong> +90 328 827 10 00</span>
                </div>

                <div class="contact-item">
                    <i class="fas fa-envelope"></i>
                    <span><strong>E-Posta:</strong> info@osmaniye.edu.tr</span>
                </div>

                <div style="margin-top:40px; text-align:center;">
                    <img src="https://www.osmaniye.edu.tr/images/logo.png" alt="OKÜ Logo" style="width:120px; opacity:0.8;" />
                </div>
            </div>
        </div>

        <div class="footer">
            <p>&copy; 2026 Osmaniye Korkut Ata Üniversitesi</p>
        </div>
    </form>
</body>
</html>

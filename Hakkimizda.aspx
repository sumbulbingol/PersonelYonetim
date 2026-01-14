<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hakkimizda.aspx.cs" Inherits="PersonelYonetim.Hakkimizda" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hakkımızda - OKÜ</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f4f6f9;
            margin: 0; padding: 0;
            min-height: 100vh; display: flex; flex-direction: column;
        }
        .navbar {
            background-color: #b30000; color: white; padding: 15px 50px;
            display: flex; justify-content: space-between; align-items: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .logo { font-size: 22px; font-weight: 700; display: flex; align-items: center; gap: 10px; letter-spacing: 1px; }
        .nav-links a {
            color: white; text-decoration: none; margin-left: 25px;
            font-weight: 500; font-size: 15px; transition: 0.3s; opacity: 0.9;
        }
        .nav-links a:hover { color: #ffd700; opacity: 1; }
        
        .content-wrapper { flex: 1; padding: 40px; display: flex; justify-content: center; }
        
        .ana-kutu {
            background-color: #ffffff; width: 60%; max-width: 900px;
            padding: 50px; border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            border-top: 5px solid #b30000;
        }
        
        h2 { color: #333; text-align: center; font-weight: 700; margin-bottom: 20px; }
        p { color: #555; line-height: 1.8; font-size: 16px; margin-bottom: 15px; }
        
        .footer {
            background-color: #222; color: #aaa; text-align: center;
            padding: 25px; font-size: 13px; border-top: 4px solid #b30000;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; flex-direction:column; min-height:100vh;">
        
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
            <div class="ana-kutu">
                <h2><i class="fas fa-info-circle" style="color:#b30000;"></i> Hakkımızda</h2>
                <hr style="border:0; border-top:1px solid #eee; margin:20px 0;" />
                
                <p>
                    <strong>Osmaniye Korkut Ata Üniversitesi Personel Yönetim Sistemi</strong>, üniversitemiz bünyesindeki akademik ve idari personelin 
                    kayıtlarını dijital ortamda güvenli, hızlı ve düzenli bir şekilde tutmak amacıyla geliştirilmiştir.
                </p>
                
                <p>
                    Bu proje, Bilgisayar Mühendisliği Bölümü öğrencileri tarafından <strong>ASP.NET Web Forms</strong> teknolojisi kullanılarak tasarlanmıştır. 
                    Amacımız, modern web teknolojilerini kullanarak kullanıcı dostu bir yönetim paneli sunmaktır.
                </p>

                <div style="background-color:#fff3cd; padding:15px; border-left:5px solid #ffc107; margin-top:30px; border-radius:5px;">
                    <strong>🎯 Misyonumuz:</strong> Teknolojiyi en verimli şekilde kullanarak üniversite idari süreçlerini hızlandırmak.
                </div>
            </div>
        </div>

        <div class="footer">
            <p>&copy; 2026 Osmaniye Korkut Ata Üniversitesi - Personel Yönetim Sistemi</p>
        </div>

    </form>
</body>
</html>

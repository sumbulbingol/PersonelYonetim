<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PersonelYonetim.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ana Sayfa - OKÜ Personel</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f6f9; margin: 0; display: flex; flex-direction: column; min-height: 100vh; }
        .navbar { background-color: #b30000; color: white; padding: 15px 50px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .logo { font-size: 22px; font-weight: 700; display: flex; align-items: center; gap: 10px; letter-spacing: 1px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 25px; font-weight: 500; font-size: 15px; transition: 0.3s; opacity: 0.9; }
        .nav-links a:hover { color: #ffd700; opacity: 1; }
        
        .content-wrapper { flex: 1; padding: 40px; display: flex; justify-content: center; }
        .ana-kutu { background-color: #ffffff; width: 60%; max-width: 800px; padding: 50px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); border-top: 5px solid #b30000; }
        
        .baslik { color: #333; text-align: center; font-weight: 700; margin-bottom: 30px; }
        .etiket { font-weight: 600; color: #555; display: block; margin-bottom: 5px; margin-top: 15px; }
        .txt, .ddl { width: 100%; padding: 12px 15px; margin-bottom: 5px; border: 1px solid #ddd; border-radius: 8px; font-family: 'Poppins', sans-serif; background-color: #f9f9f9; box-sizing: border-box; }
        .btn-kaydet { background-color: #28a745; width: 100%; margin-top: 20px; padding: 15px; border: none; border-radius: 8px; color: white; font-weight: bold; cursor: pointer; font-size: 16px; }
        .footer { background-color: #222; color: #aaa; text-align: center; padding: 25px; font-size: 13px; border-top: 4px solid #b30000; }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; flex-direction:column; min-height:100vh;">
        
        <div class="navbar">
            <div class="logo"><i class="fas fa-university"></i> OKÜ PERSONEL</div>
            <div class="nav-links">
                <a href="Default.aspx"><i class="fas fa-home"></i> Ana Sayfa (Kayıt)</a>
                <a href="PersonelListesi.aspx"><i class="fas fa-users"></i> Personel Listesi</a>
                <a href="Hakkimizda.aspx"><i class="fas fa-info-circle"></i> Hakkımızda</a>
                <a href="Iletisim.aspx"><i class="fas fa-envelope"></i> İletişim</a>
            </div>
        </div>

        <div class="content-wrapper">
            <div class="ana-kutu">
                <h2 class="baslik">Yeni Personel Kaydı</h2>
                <hr style="border:0; border-top:1px solid #eee; margin-bottom:30px;" />

                <div style="display: flex; gap: 20px;">
                    <div style="flex: 1;">
                        <span class="etiket">Personel Adı:</span>
                        <asp:TextBox ID="txtAd" runat="server" CssClass="txt" placeholder="Ad giriniz..."></asp:TextBox>
                    </div>
                    <div style="flex: 1;">
                        <span class="etiket">Personel Soyadı:</span>
                        <asp:TextBox ID="txtSoyad" runat="server" CssClass="txt" placeholder="Soyad giriniz..."></asp:TextBox>
                    </div>
                </div>

                <span class="etiket">Fakülte:</span>
                <asp:DropDownList ID="ddlFakulte" runat="server" CssClass="ddl">
                    <asp:ListItem Value="" Text="Fakülte Seçiniz..." Selected="True" Disabled="True"></asp:ListItem>
                    <asp:ListItem Value="Mühendislik Fakültesi">Mühendislik Fakültesi</asp:ListItem>
                    <asp:ListItem Value="Fen Edebiyat Fakültesi">Fen Edebiyat Fakültesi</asp:ListItem>
                    <asp:ListItem Value="İktisadi ve İdari Bilimler Fakültesi">İktisadi ve İdari Bilimler Fakültesi</asp:ListItem>
                    <asp:ListItem Value="Sağlık Bilimleri Fakültesi">Sağlık Bilimleri Fakültesi</asp:ListItem>
                    <asp:ListItem Value="İlahiyat Fakültesi">İlahiyat Fakültesi</asp:ListItem>
                    <asp:ListItem Value="Mimarlık Tasarım ve Güzel Sanatlar Fakültesi">Mimarlık Tasarım ve Güzel Sanatlar Fakültesi</asp:ListItem>
                    <asp:ListItem Value="Kadirli Uygulamalı Bilimler Fakültesi">Kadirli Uygulamalı Bilimler Fakültesi</asp:ListItem>
                </asp:DropDownList>

                <span class="etiket">Bölüm:</span>
                <asp:DropDownList ID="ddlBolum" runat="server" CssClass="ddl">
                    <asp:ListItem Value="" Text="Bölüm Seçiniz..." Selected="True" Disabled="True"></asp:ListItem>
                    <asp:ListItem Value="Bilgisayar Mühendisliği">Bilgisayar Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="Yazılım Mühendisliği">Yazılım Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="Elektrik-Elektronik Mühendisliği">Elektrik-Elektronik Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="Makine Mühendisliği">Makine Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="İnşaat Mühendisliği">İnşaat Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="Endüstri Mühendisliği">Endüstri Mühendisliği</asp:ListItem>
                    <asp:ListItem Value="Yönetim Bilişim Sistemleri">Yönetim Bilişim Sistemleri</asp:ListItem>
                    <asp:ListItem Value="İşletme">İşletme</asp:ListItem>
                    <asp:ListItem Value="Hemşirelik">Hemşirelik</asp:ListItem>
                    <asp:ListItem Value="Ebelik">Ebelik</asp:ListItem>
                    <asp:ListItem Value="Mimarlık">Mimarlık</asp:ListItem>
                </asp:DropDownList>

                <asp:Button ID="btnKaydet" runat="server" OnClick="btnKaydet_Click" Text="KAYDET" CssClass="btn btn-kaydet" />
            </div>
        </div>

        <div class="footer"><p>&copy; 2026 Osmaniye Korkut Ata Üniversitesi</p></div>
    </form>
</body>
</html>
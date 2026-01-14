<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PersonelYonetim.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Giriş Yap</title>
    <style>
        body { background-color: #2c3e50; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .login-kutu {
            background-color: white;
            width: 300px;
            margin: 150px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0,0,0,0.5);
            text-align: center;
        }
        .txt { width: 90%; padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 5px; }
        .btn { width: 100%; padding: 10px; background-color: #27ae60; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        .btn:hover { background-color: #2ecc71; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-kutu">
            <h2 style="color:#333;">Yönetici Girişi</h2>
            <hr />
            <br />
            
            <asp:TextBox ID="txtKullanici" runat="server" CssClass="txt" Placeholder="Kullanıcı Adı"></asp:TextBox>
            <br />
            <asp:TextBox ID="txtSifre" runat="server" CssClass="txt" TextMode="Password" Placeholder="Şifre"></asp:TextBox>
            <br /><br />
            
            <asp:Button ID="btnGiris" runat="server" Text="GİRİŞ YAP" CssClass="btn" OnClick="btnGiris_Click" />
            
            <br /><br />
            <asp:Label ID="lblMesaj" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>
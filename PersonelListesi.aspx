<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PersonelListesi.aspx.cs" Inherits="PersonelYonetim.PersonelListesi" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Personel Yönetim Paneli</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 20px; background-color: #f4f4f9; }
        .panel { background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .baslik { color: #333; border-bottom: 2px solid #007bff; padding-bottom: 10px; margin-bottom: 20px; }
        .form-satir { margin-bottom: 10px; }
        .etiket { display: inline-block; width: 80px; font-weight: bold; }
        .kutu { padding: 5px; border: 1px solid #ccc; border-radius: 4px; width: 200px; }
        .btn { cursor: pointer; padding: 8px 15px; color: white; border: none; border-radius: 4px; font-size: 14px; }
        .btn-kaydet { background-color: #28a745; }
        .btn-ara { background-color: #007bff; }
        .grid-tablo { width: 100%; border-collapse: collapse; background-color: white; }
        .grid-tablo th { background-color: #007bff; color: white; padding: 10px; text-align: left; }
        .grid-tablo td { padding: 8px; border-bottom: 1px solid #ddd; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="panel">
            <h2 class="baslik">Yeni Personel Ekle</h2>
            
            <div class="form-satir">
                <span class="etiket">Ad:</span> 
                <asp:TextBox ID="txtAd" runat="server" CssClass="kutu"></asp:TextBox>
            </div>
            
            <div class="form-satir">
                <span class="etiket">Soyad:</span> 
                <asp:TextBox ID="txtSoyad" runat="server" CssClass="kutu"></asp:TextBox>
            </div>
            
            <div class="form-satir">
                <span class="etiket">Fakülte:</span> 
                <asp:DropDownList ID="ddlFakulte" runat="server" CssClass="kutu">
                    <asp:ListItem Text="Seçiniz..." Value="" />
                    <asp:ListItem Text="Mühendislik Fakültesi" Value="Mühendislik Fakültesi" />
                    <asp:ListItem Text="İktisadi ve İdari Bilimler" Value="İktisadi ve İdari Bilimler" />
                    <asp:ListItem Text="Eğitim Fakültesi" Value="Eğitim Fakültesi" />
                    <asp:ListItem Text="Hukuk Fakültesi" Value="Hukuk Fakültesi" />
                    <asp:ListItem Text="Tıp Fakültesi" Value="Tıp Fakültesi" />
                </asp:DropDownList>
            </div>
            
            <div class="form-satir">
                <span class="etiket">Bölüm:</span> 
                <asp:DropDownList ID="ddlBolum" runat="server" CssClass="kutu">
                    <asp:ListItem Text="Seçiniz..." Value="" />
                    <asp:ListItem Text="Bilgisayar Mühendisliği" Value="Bilgisayar Mühendisliği" />
                    <asp:ListItem Text="Elektrik-Elektronik Müh." Value="Elektrik-Elektronik Müh." />
                    <asp:ListItem Text="İşletme" Value="İşletme" />
                    <asp:ListItem Text="İktisat" Value="İktisat" />
                    <asp:ListItem Text="Yönetim Bilişim Sistemleri" Value="Yönetim Bilişim Sistemleri" />
                    <asp:ListItem Text="Hukuk" Value="Hukuk" />
                </asp:DropDownList>
            </div>
            
            <br />
            <asp:Button ID="btnKaydet" runat="server" Text="Kaydet" OnClick="btnKaydet_Click" CssClass="btn btn-kaydet" />
        </div>

        <div class="panel">
            <h2 class="baslik">Personel Listesi</h2>
            <div style="margin-bottom: 15px;">
                <asp:TextBox ID="txtAra" runat="server" Placeholder="Ad, Soyad veya Bölüm ara..." CssClass="kutu"></asp:TextBox>
                <asp:Button ID="btnAra" runat="server" Text="Ara" OnClick="btnAra_Click" CssClass="btn btn-ara" />
                <asp:Button ID="btnHepsiniGoster" runat="server" Text="Hepsini Göster" OnClick="btnHepsiniGoster_Click" CssClass="btn" BackColor="#6c757d" />
            </div>

            <asp:GridView ID="gridPersoneller" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" 
                CssClass="grid-tablo" OnRowCancelingEdit="gridPersoneller_RowCancelingEdit" 
                OnRowEditing="gridPersoneller_RowEditing" OnRowUpdating="gridPersoneller_RowUpdating">
                <Columns>
                    <asp:CommandField ShowEditButton="True" HeaderText="İşlemler" ButtonType="Button">
                        <ControlStyle BackColor="#17a2b8" ForeColor="White" BorderStyle="None" />
                    </asp:CommandField>
                    <asp:BoundField DataField="Ad" HeaderText="Ad" />
                    <asp:BoundField DataField="Soyad" HeaderText="Soyad" />
                    <asp:BoundField DataField="Fakulte" HeaderText="Fakülte" />
                    <asp:BoundField DataField="Bolum" HeaderText="Bölüm" />
                    <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>

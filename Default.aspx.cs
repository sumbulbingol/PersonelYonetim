using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace PersonelYonetim
{
    public partial class Default : System.Web.UI.Page
    {
        // YENİ ADRESİN: #212E2923
        string adres = @"Data Source=np:\\.\pipe\LOCALDB#212E2923\tsql\query;Initial Catalog=SirketDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) TabloyuOtomatikOnar();
        }

        void TabloyuOtomatikOnar()
        {
            try
            {
                using (SqlConnection baglanti = new SqlConnection(adres))
                {
                    baglanti.Open();
                    string sql = @"IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Personeller' AND COLUMN_NAME = 'Fakulte')
                        BEGIN
                            IF OBJECT_ID('dbo.Personeller', 'U') IS NOT NULL DROP TABLE dbo.Personeller;
                            CREATE TABLE [dbo].[Personeller] (
                                [Id] INT IDENTITY (1, 1) NOT NULL,
                                [Ad] NVARCHAR (50) NULL,
                                [Soyad] NVARCHAR (50) NULL,
                                [Fakulte] NVARCHAR (100) NULL,
                                [Bolum] NVARCHAR (100) NULL,
                                PRIMARY KEY CLUSTERED ([Id] ASC)
                            );
                        END";
                    using (SqlCommand cmd = new SqlCommand(sql, baglanti)) cmd.ExecuteNonQuery();
                }
            }
            catch { }
        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            if (txtAd.Text.Trim() == "" || txtSoyad.Text.Trim() == "" || ddlFakulte.SelectedValue == "" || ddlBolum.SelectedValue == "")
            {
                Response.Write("<script>alert('❌ Lütfen tüm alanları doldurun!');</script>");
                return;
            }

            try
            {
                using (SqlConnection baglanti = new SqlConnection(adres))
                {
                    baglanti.Open();
                    string sql = "INSERT INTO Personeller (Ad, Soyad, Fakulte, Bolum) VALUES (@Ad, @Soyad, @Fak, @Bol)";
                    using (SqlCommand cmd = new SqlCommand(sql, baglanti))
                    {
                        cmd.Parameters.AddWithValue("@Ad", txtAd.Text);
                        cmd.Parameters.AddWithValue("@Soyad", txtSoyad.Text);
                        cmd.Parameters.AddWithValue("@Fak", ddlFakulte.SelectedValue);
                        cmd.Parameters.AddWithValue("@Bol", ddlBolum.SelectedValue);
                        cmd.ExecuteNonQuery();
                    }
                }
                Response.Redirect("PersonelListesi.aspx");
            }
            catch (Exception hata) { Response.Write("<script>alert('Hata: " + hata.Message.Replace("'", "") + "');</script>"); }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace PersonelYonetim
{
    public partial class PersonelListesi : System.Web.UI.Page
    {
        // GITHUB İÇİN STANDART ADRES:
        // Bu adres genel standarttır. Projeyi indiren kişi kendi bilgisayarında veritabanını oluşturarak çalıştırabilir.
        // Senin bilgisayarındaki özel "pipe" adresi yerine bunu kullanıyoruz.
        string adres = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SirketDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) Listele();
        }

        void Listele()
        {
            try
            {
                using (SqlConnection baglanti = new SqlConnection(adres))
                {
                    baglanti.Open();
                    SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Personeller", baglanti);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gridPersoneller.DataSource = dt;
                    gridPersoneller.DataBind();
                }
            }
            catch (Exception hata)
            {
                // Hata mesajını ekranda göster (GitHub versiyonunda da hata yönetimi olsun)
                Response.Write("<script>alert('Hata: " + hata.Message.Replace("'", "") + "');</script>");
            }
        }

        // KAYDETME İŞLEMİ (Seçmeli Kutulardan / DropDownList'ten veri alır)
        protected void btnKaydet_Click(object sender, EventArgs e)
        {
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

                        // DropDownList'ten seçilen değeri alıyoruz
                        cmd.Parameters.AddWithValue("@Fak", ddlFakulte.SelectedValue);
                        cmd.Parameters.AddWithValue("@Bol", ddlBolum.SelectedValue);

                        cmd.ExecuteNonQuery();
                    }
                }
                // Temizlik
                txtAd.Text = ""; txtSoyad.Text = "";
                ddlFakulte.SelectedIndex = 0; ddlBolum.SelectedIndex = 0;
                Listele();
            }
            catch (Exception hata) { Response.Write("<script>alert('Kaydetme Hatası: " + hata.Message.Replace("'", "") + "');</script>"); }
        }

        protected void btnAra_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection baglanti = new SqlConnection(adres))
                {
                    baglanti.Open();
                    string sql = "SELECT * FROM Personeller WHERE Ad LIKE '%'+@p+'%' OR Soyad LIKE '%'+@p+'%' OR Fakulte LIKE '%'+@p+'%' OR Bolum LIKE '%'+@p+'%'";
                    SqlDataAdapter da = new SqlDataAdapter(sql, baglanti);
                    da.SelectCommand.Parameters.AddWithValue("@p", txtAra.Text);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gridPersoneller.DataSource = dt;
                    gridPersoneller.DataBind();
                }
            }
            catch { }
        }

        protected void btnHepsiniGoster_Click(object sender, EventArgs e)
        {
            txtAra.Text = "";
            Listele();
        }

        // GÜNCELLEME İŞLEMİ (Grid üzerindeki satırları günceller)
        protected void gridPersoneller_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gridPersoneller.DataKeys[e.RowIndex].Value);
                // Grid üzerindeki hücrelerden veriyi alıyoruz
                TextBox tAd = (TextBox)gridPersoneller.Rows[e.RowIndex].Cells[1].Controls[0];
                TextBox tSoyad = (TextBox)gridPersoneller.Rows[e.RowIndex].Cells[2].Controls[0];
                TextBox tFak = (TextBox)gridPersoneller.Rows[e.RowIndex].Cells[3].Controls[0];
                TextBox tBol = (TextBox)gridPersoneller.Rows[e.RowIndex].Cells[4].Controls[0];

                using (SqlConnection baglanti = new SqlConnection(adres))
                {
                    baglanti.Open();
                    string sql = "UPDATE Personeller SET Ad=@Ad, Soyad=@Soyad, Fakulte=@Fak, Bolum=@Bol WHERE Id=@Id";
                    using (SqlCommand cmd = new SqlCommand(sql, baglanti))
                    {
                        cmd.Parameters.AddWithValue("@Ad", tAd.Text);
                        cmd.Parameters.AddWithValue("@Soyad", tSoyad.Text);
                        cmd.Parameters.AddWithValue("@Fak", tFak.Text);
                        cmd.Parameters.AddWithValue("@Bol", tBol.Text);
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
                gridPersoneller.EditIndex = -1;
                Listele();
            }
            catch { }
        }

        protected void gridPersoneller_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gridPersoneller.EditIndex = -1;
            Listele();
        }

        protected void gridPersoneller_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gridPersoneller.EditIndex = e.NewEditIndex;
            Listele();
        }
    }
}
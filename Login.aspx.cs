using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PersonelYonetim
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // İŞTE EKSİK OLAN KISIM BURASIYDI:
        protected void btnGiris_Click(object sender, EventArgs e)
        {
            string kAdi = txtKullanici.Text;
            string sifre = txtSifre.Text;

            // Kullanıcı Adı: admin, Şifre: 123
            if (kAdi == "admin" && sifre == "123")
            {
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblMesaj.Text = "Hatalı kullanıcı adı veya şifre!";
            }
        }
    }
}
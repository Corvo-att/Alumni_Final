using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Drawing;
using System.Text.RegularExpressions;

namespace Alumni_ERU
{
    public partial class reg : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateGraduationYears();
            }

        }

        private void PopulateGraduationYears()
        {
            int currentYear = DateTime.Now.Year;

            for (int year = currentYear; year >= currentYear - 50; year--)
            {
                graduationYear.Items.Add(new ListItem(year.ToString(), year.ToString()));
            }
        }
        protected void reg_btn_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                // Clear previous error messages
                lblPasswordError.Text = "";

                // Validate passwords match
                if (password_reg.Text != confirmPassword.Text)
                {
                    lblPasswordError.Text = "Passwords do not match!";
                    return;
                }

                if (password_reg.Text.Length < 8)
                {
                    lblPasswordError.Text = "Password must be at least 8 characters long!";
                    return;
                }

                string emailAddress = email.Text.Trim();
                string std_id = ExtractFirstSixDigitsRegex(emailAddress);

                DataTable dt_stdData = DB_Link.getBy("register", "stdnt_id", std_id);
                if (dt_stdData.Rows.Count == 0)
                {

                    DB_Link dB_Link = new DB_Link();
                    dB_Link.insrt_reg(firstName.Text, lastName.Text, email.Text, password_reg.Text, major.Text, graduationYear.Text, degree.Text, std_id);
                    user_ver.Text = "Registeration Completed Successfully";
                    user_ver.ForeColor = Color.Red;
                    user_ver.Visible = true;
                    Clean();

                }
                else
                {


                    user_ver.Text = "You are already Registered Here";
                    user_ver.ForeColor = Color.Red;
                    user_ver.Visible = true;
                    Clean();

                }


                Response.Redirect("index.aspx");


            }
        }



        private string ExtractFirstSixDigitsRegex(string email)
        {
            if (string.IsNullOrEmpty(email))
                return string.Empty;

            // Match exactly 6 consecutive digits
            Match match = Regex.Match(email, @"\d{6}");

            return match.Success ? match.Value : string.Empty;
        }

        protected void cvTerms_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms.Checked;
        }



        void Clean()
        {

            firstName.Text = string.Empty;
            lastName.Text = string.Empty;
            email.Text = string.Empty;
            password_reg.Text = string.Empty;
            confirmPassword.Text = string.Empty;
            major.Text = string.Empty;
            graduationYear.SelectedIndex = 0;
            degree.SelectedIndex = 0;
            chkTerms.Checked = false;
            lblPasswordError.Text = string.Empty;
        }





    }
}
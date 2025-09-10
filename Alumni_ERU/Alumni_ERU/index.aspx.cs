using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Alumni_ERU
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void signin_btn_Click1(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (ValidateLogin(email, password))
            {
                Response.Redirect("dsh_brd.html");
            }
            else
            {
                lblMessage.Text = "Invalid email or password.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        private bool ValidateLogin(string email, string password)
        {
            try
            {

                using (SqlConnection al_connect = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString))
                {
                    al_connect.Open();

                    string query = "SELECT stdnt_id FROM register WHERE stdnt_acdmc_email = @Email AND pass = @Password";

                    using (SqlCommand al_command = new SqlCommand(query, al_connect))
                    {
                        al_command.Parameters.AddWithValue("@Email", email);
                        al_command.Parameters.AddWithValue("@Password", password);

                        SqlDataReader reader = al_command.ExecuteReader();

                        if (reader.Read())
                        {
                            // Email exists and password matches
                            int studentId = Convert.ToInt32(reader["stdnt_id"]);

                            // Store in session
                            Session["StudentID"] = studentId;
                            Session["UserEmail"] = email;

                            reader.Close();
                            return true;
                        }
                        reader.Close();
                    }
                }
            }
            catch (Exception)
            {
                lblMessage.Text = "Login error. Please try again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }

            return false;
        }



    }
}
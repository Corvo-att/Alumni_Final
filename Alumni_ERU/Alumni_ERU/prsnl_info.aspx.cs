using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Helpers;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Alumni_ERU
{
    public partial class prsnl_info : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Remove the automatic modal trigger on page load
            // ClientScript.RegisterStartupScript(this.GetType(), "showSuccess", "handleFormSubmission(true);", true);
        }

        protected void submit_prsnl_btn_Click(object sender, EventArgs e)
        {
            // Show success modal on form submission
            ClientScript.RegisterStartupScript(this.GetType(), "showSuccess", "handleFormSubmission(true);", true);

            // Check if student already exists by National ID
            DataTable dt_stdData = DB_Link.getBy("student", "stdnt_ntnl_id", nationalId.Text);
            if (dt_stdData.Rows.Count == 0)
            {
                // Student doesn't exist, proceed with registration
                try
                {
                    string birthDate = Request.Form["birthDate"];
                    string studentId = Get_id();

                    // Only proceed if we got a valid student ID
                    if (!string.IsNullOrEmpty(studentId))
                    {
                        DB_Link dB_Link = new DB_Link();
                        dB_Link.insrt_prsnl_info(studentId, nationalId.Text, personalEmail.Text, phoneNumber.Text, address.Text, birthDate);
                        prsnl_ver.Text = "Data Entered Successfully";
                        prsnl_ver.ForeColor = Color.Green;
                        prsnl_ver.Visible = true;
                        Response.Redirect("verification.html");
                    }
                    else
                    {
                        prsnl_ver.Text = "Error: Could not process student information";
                        prsnl_ver.ForeColor = Color.Red;
                        prsnl_ver.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    prsnl_ver.Text = "Error: " + ex.Message; // Need to Remove or log at launch 
                    prsnl_ver.ForeColor = Color.Red;
                    prsnl_ver.Visible = true;
                }
                finally
                {
                    Clean();
                }
            }
            else
            {
                // Student already exists
                prsnl_ver.Text = "You are already Registered Here";
                prsnl_ver.ForeColor = Color.Red;
                prsnl_ver.Visible = true;
                Clean();
                Response.Redirect("dsply_dsh_brd.aspx");
            }



            // Local function to clear form fields
            void Clean()
            {
                nationalId.Text = string.Empty;
                personalEmail.Text = string.Empty;
                address.Text = string.Empty;
                phoneNumber.Text = string.Empty;

            }
        }




        protected string Get_id()
        {
            try
            {
                // Option 1: Get from session if student is logged in
                if (Session["StudentId"] != null)
                {
                    return Session["StudentId"].ToString();
                }

                // Option 2: Get from session email and query database
                if (Session["StudentEmail"] != null)
                {
                    string email = Session["StudentEmail"].ToString();

                    using (SqlConnection al_connect = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString))
                    {
                        al_connect.Open();
                        string sql = "SELECT stdnt_id FROM register WHERE stdnt_acdmc_email = @Email";

                        using (SqlCommand command = new SqlCommand(sql, al_connect))
                        {
                            command.Parameters.AddWithValue("@Email", email);
                            object result = command.ExecuteScalar();

                            if (result != null)
                            {
                                return result.ToString().Trim();
                            }
                        }
                    }
                }

                // If no session data is available, return empty string
                return string.Empty;
            }
            catch (Exception ex)
            {
                // Log the error
                System.Diagnostics.Debug.WriteLine("Error in Get_id: " + ex.Message);
                return string.Empty;
            }
        }


    }

}



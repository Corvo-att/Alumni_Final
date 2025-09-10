using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace Alumni_ERU
{
    public partial class dsply_dsh_brd : System.Web.UI.Page
    {
        DB_Link db = new DB_Link();
        private string currentStudentId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // For demo purposes, using a session or static student ID
                // In a real application, this would come from login session
                if (Session["StudentId"] != null)
                {
                    currentStudentId = Session["StudentId"].ToString();
                }
                else
                {
                    // For testing - you can set a specific student ID
                    currentStudentId = "234002"; // This should match an existing student in your database
                    Session["StudentId"] = currentStudentId;
                }

                LoadStudentData();
                LoadExperienceData();
            }
        }

        private void LoadStudentData()
        {
            try
            {
                // Load personal information from student table
                DataTable studentData = DB_Link.getBy("student", "stdnt_id", currentStudentId);

                if (studentData.Rows.Count > 0)
                {
                    DataRow row = studentData.Rows[0];
                    lblNationalId.Text = !string.IsNullOrEmpty(row["stdnt_ntnl_id"].ToString()) ? row["stdnt_ntnl_id"].ToString() : "Not provided";
                    lblEmail.Text = !string.IsNullOrEmpty(row["stdnt_email"].ToString()) ? row["stdnt_email"].ToString() : "Not provided";
                    lblAddress.Text = !string.IsNullOrEmpty(row["stdnt_adrs"].ToString()) ? row["stdnt_adrs"].ToString() : "Not provided";
                    lblPhone.Text = !string.IsNullOrEmpty(row["stdnt_phone"].ToString()) ? row["stdnt_phone"].ToString() : "Not provided";
                    lblBirthDate.Text = !string.IsNullOrEmpty(row["birth_day"].ToString()) ? row["birth_day"].ToString() : "Not provided";
                    lblAcademicId.Text = currentStudentId;
                }

                // Load academic information from register table
                DataTable regData = DB_Link.getBy("register", "stdnt_id", currentStudentId);

                if (regData.Rows.Count > 0)
                {
                    DataRow row = regData.Rows[0];
                    lblGradYear.Text = !string.IsNullOrEmpty(row["grad_year"].ToString()) ? row["grad_year"].ToString() : "Not provided";
                    lblBachelorDegree.Text = !string.IsNullOrEmpty(row["bach_degre"].ToString()) ? row["bach_degre"].ToString() : "Not provided";
                    lblGradMajor.Text = !string.IsNullOrEmpty(row["grad_major"].ToString()) ? row["grad_major"].ToString() : "Not provided";
                    lblGradProject.Text = !string.IsNullOrEmpty(row["grad_project_nm"].ToString()) ? row["grad_project_nm"].ToString() : "Not provided";
                }
            }
            catch (Exception ex)
            {
                // Handle error - you might want to show a user-friendly message
                Response.Write("<script>alert('Error loading student data: " + ex.Message + "');</script>");
            }
        }

        private void LoadExperienceData()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT je.job_id, je.job_type, je.j_strt_date, je.j_end_date, 
                                           je.org_name, je.org_addrs, je.org_phone, je.other_info
                                    FROM job_exp je
                                    INNER JOIN has_link hl ON je.job_id = hl.job_id
                                    WHERE hl.stdnt_id = @studentId
                                    ORDER BY je.j_strt_date DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@studentId", currentStudentId);

                        connection.Open();
                        SqlDataAdapter adapter = new SqlDataAdapter(command);
                        DataTable experienceData = new DataTable();
                        adapter.Fill(experienceData);

                        rptExperience.DataSource = experienceData;
                        rptExperience.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle error
                Response.Write("<script>alert('Error loading experience data: " + ex.Message + "');</script>");
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                int jobId = Convert.ToInt32(btn.CommandArgument);

                string connectionString = ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // First delete from has_link table
                    string deleteLinkQuery = "DELETE FROM has_link WHERE job_id = @jobId AND stdnt_id = @studentId";
                    using (SqlCommand cmd = new SqlCommand(deleteLinkQuery, connection))
                    {
                        cmd.Parameters.AddWithValue("@jobId", jobId);
                        cmd.Parameters.AddWithValue("@studentId", currentStudentId);
                        cmd.ExecuteNonQuery();
                    }

                    // Then delete from job_exp table
                    string deleteJobQuery = "DELETE FROM job_exp WHERE job_id = @jobId";
                    using (SqlCommand cmd = new SqlCommand(deleteJobQuery, connection))
                    {
                        cmd.Parameters.AddWithValue("@jobId", jobId);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Reload the experience data
                LoadExperienceData();

                Response.Write("<script>alert('Experience deleted successfully!');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error deleting experience: " + ex.Message + "');</script>");
            }
        }
    }
}
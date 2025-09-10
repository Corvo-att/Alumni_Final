using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;
using System.Data;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Runtime.CompilerServices;

namespace Alumni_ERU
{
    public class DB_Link
    {

        #region Variables
        public static SqlConnection al_connect = new SqlConnection();
        SqlCommand al_command = new SqlCommand();
        string al_sql = "";
        #endregion

        public DB_Link()
        {
            try
            {
                al_connect.ConnectionString = ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString;
                al_connect.Close();
            }
            catch (Exception)
            {
                al_connect.Close();
            }

        }

        // Method to insert Registeration information  

        public void insrt_reg(string stdnt_fname, string stdnt_lname, string stdnt_acdmc_email, string pass, string grad_major, string grad_year, string bach_degre, string stdnt_id)
        {
            al_connect.Open();
            al_command.Connection = al_connect;
            al_sql = "Insert into register (stdnt_fname,stdnt_lname,stdnt_acdmc_email,pass,grad_major,grad_year,bach_degre,stdnt_id) values (N'" + stdnt_fname + "',N'" + stdnt_lname + "',N'" + stdnt_acdmc_email + "',N'" + pass + "',N'" + grad_major + "',N'" + grad_year + "',N'" + bach_degre + "',N'" + stdnt_id + "')";
            al_command.CommandText = al_sql;
            al_command.ExecuteNonQuery();
            al_connect.Close();

        }

        // Method to insert personal information  
        public void insrt_prsnl_info(string stdnt_id,string stdnt_ntnl_id, string stdnt_email, string stdnt_phone, string stdnt_adrs, string birth_day)
        {
            al_connect.Open();
            al_command.Connection = al_connect;
            al_sql = "Insert into student (stdnt_id,stdnt_ntnl_id,stdnt_email,stdnt_phone,stdnt_adrs,birth_day) values (N'" +  stdnt_id + "',N'" + stdnt_ntnl_id + "',N'" + stdnt_email + "',N'" + stdnt_phone + "',N'" + stdnt_adrs + "',N'" + birth_day  + "')";
            al_command.CommandText = al_sql;
            al_command.ExecuteNonQuery();
            al_connect.Close();

        }

        // Method to insert job experience <improved to avoid SQL injections>
        public int insrt_job_exp(bool job_type, string j_strt_date, string j_end_date, string org_name, string org_addrs, string org_phone, string other_info)
        {
            int jobId = 0;
            try
            {
                al_connect.Open();
                al_command.Connection = al_connect;
                al_sql = @"INSERT INTO job_exp (job_type, j_strt_date, j_end_date, org_name, org_addrs, org_phone, other_info) 
                          VALUES (@job_type, @j_strt_date, @j_end_date, @org_name, @org_addrs, @org_phone, @other_info);
                          SELECT SCOPE_IDENTITY();";

                al_command.CommandText = al_sql;
                al_command.Parameters.Clear();
                al_command.Parameters.AddWithValue("@job_type", job_type);
                al_command.Parameters.AddWithValue("@j_strt_date", j_strt_date);
                al_command.Parameters.AddWithValue("@j_end_date", j_end_date);
                al_command.Parameters.AddWithValue("@org_name", org_name);
                al_command.Parameters.AddWithValue("@org_addrs", org_addrs);
                al_command.Parameters.AddWithValue("@org_phone", org_phone);
                al_command.Parameters.AddWithValue("@other_info", string.IsNullOrEmpty(other_info) ? (object)DBNull.Value : other_info);

                object result = al_command.ExecuteScalar();
                if (result != null)
                {
                    jobId = Convert.ToInt32(result);
                }

                al_connect.Close();
            }
            catch (Exception ex)
            {
                if (al_connect.State == ConnectionState.Open)
                    al_connect.Close();
                throw new Exception("Error inserting job experience: " + ex.Message);
            }
            return jobId;
        }

        // Method to link job experience to student
        public void insrt_has_link(string stdnt_id, int job_id)
        {
            try
            {
                al_connect.Open();
                al_command.Connection = al_connect;
                al_sql = "INSERT INTO has_link (stdnt_id, job_id) VALUES (@stdnt_id, @job_id)";

                al_command.CommandText = al_sql;
                al_command.Parameters.Clear();
                al_command.Parameters.AddWithValue("@stdnt_id", stdnt_id);
                al_command.Parameters.AddWithValue("@job_id", job_id);

                al_command.ExecuteNonQuery();
                al_connect.Close();
            }
            catch (Exception ex)
            {
                if (al_connect.State == ConnectionState.Open)
                    al_connect.Close();
                throw new Exception("Error linking experience to student: " + ex.Message);
            }
        }

        // Method to delete job experience
        public void delete_job_exp(int job_id, string stdnt_id)
        {
            try
            {
                al_connect.Open();
                al_command.Connection = al_connect;

                // First delete from has_link table
                al_sql = "DELETE FROM has_link WHERE job_id = @job_id AND stdnt_id = @stdnt_id";
                al_command.CommandText = al_sql;
                al_command.Parameters.Clear();
                al_command.Parameters.AddWithValue("@job_id", job_id);
                al_command.Parameters.AddWithValue("@stdnt_id", stdnt_id);
                al_command.ExecuteNonQuery();

                // Then delete from job_exp table
                al_sql = "DELETE FROM job_exp WHERE job_id = @job_id";
                al_command.CommandText = al_sql;
                al_command.Parameters.Clear();
                al_command.Parameters.AddWithValue("@job_id", job_id);
                al_command.ExecuteNonQuery();

                al_connect.Close();
            }
            catch (Exception ex)
            {
                if (al_connect.State == ConnectionState.Open)
                    al_connect.Close();
                throw new Exception("Error deleting job experience: " + ex.Message);
            }
        }

        // Method to get student experience data
        public DataTable getStudentExperience(string stdnt_id)
        {
            DataTable dt = new DataTable();
            try
            {
                al_connect.Open();
                string sqlQuery = @"SELECT je.job_id, je.job_type, je.j_strt_date, je.j_end_date, 
                                          je.org_name, je.org_addrs, je.org_phone, je.other_info
                                   FROM job_exp je
                                   INNER JOIN has_link hl ON je.job_id = hl.job_id
                                   WHERE hl.stdnt_id = @stdnt_id
                                   ORDER BY je.j_strt_date DESC";

                SqlCommand cmd = new SqlCommand(sqlQuery, al_connect);
                cmd.Parameters.AddWithValue("@stdnt_id", stdnt_id);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
                al_connect.Close();
            }
            catch (Exception ex)
            {
                if (al_connect.State == ConnectionState.Open)
                    al_connect.Close();
                throw new Exception("Error retrieving student experience: " + ex.Message);
            }
            return dt;
        }

        //Used to Check Reapting Entry
        public static DataTable getBy(string tablename, string cond, string val)
        {

            DataTable dt = new DataTable();
            al_connect.ConnectionString = ConfigurationManager.ConnectionStrings["AlumniConnectString"].ConnectionString;
            al_connect.Open();
            string sqlQuery = "SELECT * FROM " + tablename + " WHERE " + cond + " = N'" + val + "'";
            SqlDataAdapter da = new SqlDataAdapter(sqlQuery, al_connect);
            da.Fill(dt);
            al_connect.Close();
            return dt;
        }




    }
}
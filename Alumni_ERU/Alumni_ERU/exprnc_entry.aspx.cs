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
    public partial class exprnc_entry : System.Web.UI.Page
    {
        DB_Link dbLink = new DB_Link();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize page if needed
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate form fields
                if (ValidateForm())
                {
                    // Insert experience data into database
                    InsertExperienceData();

                    // Show success message and redirect
                    ShowSuccessMessage();
                    Response.Redirect("dsply_dsh_brd.aspx");
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage("An error occurred while saving: " + ex.Message);
            }
        }

        private bool ValidateForm()
        {
            bool isValid = true;
            string errorMessage = "";

            // Validate start date
            if (string.IsNullOrEmpty(txtStartDate.Text))
            {
                errorMessage += "Start date is required.<br/>";
                isValid = false;
            }

            // Validate end date
            if (string.IsNullOrEmpty(txtEndDate.Text))
            {
                errorMessage += "End date is required.<br/>";
                isValid = false;
            }

            // Validate date range
            if (!string.IsNullOrEmpty(txtStartDate.Text) && !string.IsNullOrEmpty(txtEndDate.Text))
            {
                DateTime startDate, endDate;
                if (DateTime.TryParse(txtStartDate.Text, out startDate) &&
                    DateTime.TryParse(txtEndDate.Text, out endDate))
                {
                    if (startDate > endDate)
                    {
                        errorMessage += "Start date cannot be later than end date.<br/>";
                        isValid = false;
                    }
                }
            }

            // Validate organization sector
            if (ddlOrgSector.SelectedValue == "")
            {
                errorMessage += "Organization sector is required.<br/>";
                isValid = false;
            }

            // Validate organization name
            if (string.IsNullOrEmpty(txtOrgName.Text.Trim()))
            {
                errorMessage += "Organization name is required.<br/>";
                isValid = false;
            }

            // Validate organization address
            if (string.IsNullOrEmpty(txtOrgAddress.Text.Trim()))
            {
                errorMessage += "Organization address is required.<br/>";
                isValid = false;
            }

            // Validate phone number
            if (string.IsNullOrEmpty(txtOrgPhone.Text.Trim()))
            {
                errorMessage += "Organization phone is required.<br/>";
                isValid = false;
            }
            else if (!IsValidPhoneNumber(txtOrgPhone.Text.Trim()))
            {
                errorMessage += "Please enter a valid phone number.<br/>";
                isValid = false;
            }

            if (!isValid)
            {
                ShowErrorMessage(errorMessage);
            }

            return isValid;
        }

        private void InsertExperienceData()
        {
            // Get experience type (0 for training, 1 for job)
            bool jobType = hdnExperienceType.Value == "job";

            // Prepare data for insertion
            string startDate = txtStartDate.Text;
            string endDate = txtEndDate.Text;
            string orgName = txtOrgName.Text.Trim();
            string orgAddress = txtOrgAddress.Text.Trim() + " (Sector: " + ddlOrgSector.SelectedItem.Text + ")";
            string orgPhone = ddlCountryCode.SelectedValue + txtOrgPhone.Text.Trim();
            string otherInfo = txtOtherInfo.Text.Trim();

            // Insert into job_exp table using DB_Link
            int jobId = dbLink.insrt_job_exp(jobType, startDate, endDate, orgName, orgAddress, orgPhone, otherInfo);

            // TODO: Link this experience to the current student
            
             string studentId = Session["StudentId"].ToString(); 
             dbLink.insrt_has_link(studentId, jobId);
        }

        private void ShowSuccessMessage()
        {
            ClientScript.RegisterStartupScript(this.GetType(), "Success",
                "alert('Experience saved successfully!');", true);
        }

        private void ShowErrorMessage(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "Error",
                "alert('" + message.Replace("'", "\\'").Replace("<br/>", "\\n") + "');", true);
        }

        private bool IsValidPhoneNumber(string phone)
        {
            // Basic phone validation - digits only, minimum 7 characters
            return Regex.IsMatch(phone, @"^\d{7,15}$");
        }
    }
}
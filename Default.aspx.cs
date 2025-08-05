using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text;
        string password = txtPassword.Text;

        // Define your SQL connection string
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Mech24"].ConnectionString;

        // Create SQL query to check user credentials
        string query = "SELECT * FROM UserManagement WHERE UserName=@Username AND Password=@Password";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    // Add parameters to avoid SQL injection
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password);

                    var result = cmd.ExecuteScalar();

                    // Check if result is null and cast to int, else set to 0
                    int userCount = (result != DBNull.Value) ? Convert.ToInt32(result) : 0;


                    if (userCount > 0)
                    {
                        // User found, proceed to the next page or action
                        Response.Redirect("admin/Home.aspx");
                    }
                    {
                        // Invalid login
                        lblError.Text = "Invalid username or password.";
                        lblError.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle exceptions
                lblError.Text = "Error: " + ex.Message;
                lblError.Visible = true;
            }
        }
    }
}
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <title>MECH24 - Login</title>
  <style>
      body {
          font-family: Arial, sans-serif;
          background-color: #f4f4f4;
          display: flex;
          justify-content: center;
          align-items: center;
          height: 100vh;
          margin: 0;
      }

      .login-container {
          background-color: white;
          padding: 40px;
          border-radius: 8px;
          box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
          width: 300px;
      }

      .login-container h3 {
          text-align: center;
      }
        .login-container h2 {
    text-align: center;
   /* width:300px;*/
    /*height:150px;*/
}

      .form-group {
          margin-bottom: 15px;
      }

      .form-group label {
          display: block;
          font-weight: bold;
      }

      .form-group input {
          width: 100%;
          padding: 10px;
          margin-top: 5px;
          border-radius: 5px;
          border: 1px solid #ddd;
      }

      .form-group input[type="submit"] {
          background-color: #4CAF50;
          color: white;
          border: none;
          cursor: pointer;
          font-size: 16px;
      }

      .form-group input[type="submit"]:hover {
          background-color: #45a049;
      }

      .error-message {
          color: red;
          font-size: 14px;
          text-align: center;
      }
  </style>
</head>
<body>
  
    <div class="login-container">
        <form id="loginForm" runat="server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
      <asp:ScriptManager ID="ScriptManager1" runat="server" />
        
      <h2>MECH24</h2>
     <h3>Login</h3>
     
        <div class="form-group">
             <label for="txtUsername">Username</label>
             <asp:TextBox ID="txtUsername" runat="server" Style="width: 270px;" CssClass="form-control" />
         </div>
         <div class="form-group">
             <label for="txtPassword">Password</label>
             <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" Style="width: 270px;" TextMode="Password" />
         </div>
         <div class="form-group">
             <asp:Button ID="btnLogin" runat="server" Text="Login" Style="width: 295px;" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
         </div>
         <div class="error-message">
             <asp:Label ID="lblError" runat="server" Visible="false" />
         </div>
   </ContentTemplate>
</asp:UpdatePanel>
       
    </form>
    </div>

</body>
</html>

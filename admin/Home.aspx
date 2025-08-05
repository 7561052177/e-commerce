<%@ Page Language="C#" MasterPageFile="~/admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="admin_Home" %>



    <asp:content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
      
    </asp:content>


    <asp:content ContentPlaceHolderID ="ContentPlaceHolder1" runat="server">

            <asp:ScriptManager ID="ScriptManager1" runat="server">
            </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePnl" runat="server">
            <ContentTemplate>

                <h2> Purchase </h2>

                <table>
                    <tr>
                          <td>
                              <asp:Label ID="LabelPurNo" runat="server" Text="Label"></asp:Label>

                          </td>
                          <td>
                              <asp:TextBox ID="TextPurNo" runat="server"></asp:TextBox>

                         </td>
                          <td>
                              <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                         </td>
                        <td>
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                </table>

            </ContentTemplate>
        </asp:UpdatePanel>
               
    </asp:content>
      
  

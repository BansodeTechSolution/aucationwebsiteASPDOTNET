<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <p>
        <br />
    <link href="style.css" rel="Stylesheet" />

<img src="images/loginuser.png" alt="login iCon" class="user" style="margin-top:7%" />

<div class="loginbox" style="  text-align: center;">

<br />
<%--<h2>Log In Here</h2>--%>
<asp:Label ID="Label3"  Text="User Type" CssClass="lblemail" runat="server"></asp:Label>
    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="txtemail" 
        BackColor="#CCCCFF" >
        <asp:ListItem>USER</asp:ListItem>
        <asp:ListItem>SELLER</asp:ListItem>
    </asp:DropDownList>
<asp:Label ID="lblemail"  Text="UserName" CssClass="lblemail" runat="server"></asp:Label>
<asp:TextBox ID="txtemail"  runat="server" CssClass="txtemail"></asp:TextBox>
<asp:Label ID="lblpass" Text="Password" CssClass="lblpass" runat="server"></asp:Label>
<asp:TextBox ID="txtpass" runat="server" CssClass="txtpass" TextMode="Password"></asp:TextBox>
<br />
    <asp:Label ID="lblerror" runat="server" Text="" ForeColor="Red"></asp:Label>
    <br />
    <asp:Button ID="btnsubmit" runat="server" Text="LOGIN" cssclass="btnsubmit" 
        onclick="btnsubmit_Click"/>
    <br />
  <a href="forgotpass.aspx">  <asp:Label  ID="btnforgotlink" runat="server" Text="Forgot Passoword" CssClass="btnforgot" ></asp:Label></a>
   
    <br />
        <br />
 <a href="reg.aspx"><asp:Label  ID="btnRegLink" runat="server" Text="NEW REGISTRSTION" CssClass="btnreg" ></asp:Label></a>
   

</div>

    </p>
</asp:Content>


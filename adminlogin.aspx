<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeFile="adminlogin.aspx.cs" Inherits="adminlogin" %>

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

    
<asp:Label ID="lblemail"  Text="Admin Name" CssClass="lblemail" runat="server"></asp:Label>
<asp:TextBox ID="txtemail"  runat="server" CssClass="txtemail" 
        ></asp:TextBox>
<asp:Label ID="lblpass" Text="Password" CssClass="lblpass" runat="server"></asp:Label>
<asp:TextBox ID="txtpass" runat="server" CssClass="txtpass" TextMode="Password"></asp:TextBox>
<br />
    <asp:Label ID="lblerror" runat="server" Text="" ForeColor="Red"></asp:Label>
    <br />
    <asp:Button ID="btnsubmit" runat="server" Text="LOGIN" cssclass="btnsubmit" 
        onclick="btnsubmit_Click"/>
    <br />
 

</div>

    </p>
</asp:Content>


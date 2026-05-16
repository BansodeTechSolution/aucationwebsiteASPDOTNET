<%@ Page Title="" Language="C#" MasterPageFile="~/sellerMasterPage.master" AutoEventWireup="true" CodeFile="sellerviewprofile.aspx.cs" Inherits="sellerviewprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<center>
<div class="regbox">
<br /><br /><br /><br />
<img src="images/loginuser.png" alt="login iCon" class="user" />
<br />
<table width=100%>
<tr >

<h2>UPDATE IN HERE</h2>
</tr>


<tr>
<td><asp:Label ID="lblfname"  Text="Full Name" CssClass="lblemail" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtfname"  runat="server" CssClass="txtemail" 
        ></asp:TextBox></td>
</tr>

<tr>
<td><asp:Label ID="lblmobile"  Text="Mobile No." CssClass="lblemail" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtmobile"  runat="server" CssClass="txtemail"></asp:TextBox></td>
</tr>
<tr>
<td><asp:Label ID="Label2"  Text="Gender" CssClass="lblemail" runat="server"></asp:Label></td>
<td>
    <asp:RadioButton ID="RadioButton1" runat="server" Text="Male" GroupName="g"/>
    <asp:RadioButton ID="RadioButton2" runat="server" Text="Female" GroupName="g"/>
</td>
</tr>
<tr>
<td><asp:Label ID="lbladdress"  Text="Address" CssClass="lblemail" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtaddress" runat="server" CssClass="txtpass" TextMode="MultiLine"></asp:TextBox></td>
</tr>
<tr>
<td><asp:Label ID="lblemail"  Text="Email" CssClass="lblemail" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtemail"  runat="server" CssClass="txtemail" ReadOnly="True"></asp:TextBox></td>
</tr>
<tr>
<td><asp:Label ID="Label1" Text="Password" CssClass="lblpass" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtpass" runat="server" CssClass="txtpass" TextMode="Password"></asp:TextBox></td>
</tr>
<tr>
<td><asp:Label ID="lblpass" Text="Confirm Password" CssClass="lblpass" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtcpass" runat="server" CssClass="txtpass" TextMode="Password"></asp:TextBox></td>
</tr>
<tr >
<td colspan=2>
    <asp:Label ID="lblerror" runat="server" Text="" ForeColor="Red"></asp:Label>
<br />

 <asp:Button ID="btnsubmit" runat="server" Text="UPDATE HERE" 
        cssclass="btnsubmit" onclick="btnsubmit_Click"/></td>
</tr>
</table>


    <br />
   
    <br />
    </div>
</center>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="reg.aspx.cs" Inherits="reg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link href="style.css" rel="Stylesheet" />
    <br />
<div class="regbox">
<br /><br /><br /><br />
<img src="images/loginuser.png" alt="login iCon" class="user" />
<br />

<table width=100%>
<tr >

<h2>Registration In Here</h2>
</tr>
<tr>
<td><asp:Label ID="Label3"  Text="User Type" CssClass="lblemail" runat="server"></asp:Label></td>
<td> 
    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="txtemail">
        <asp:ListItem>USER</asp:ListItem>
        <asp:ListItem>SELLER</asp:ListItem>
    </asp:DropDownList>
</td>
</tr>

<tr>
<td><asp:Label ID="lblfname"  Text="Full Name" CssClass="lblemail" runat="server"></asp:Label></td>
<td><asp:TextBox ID="txtfname"  runat="server" CssClass="txtemail"></asp:TextBox></td>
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
<td><asp:TextBox ID="txtemail"  runat="server" CssClass="txtemail"></asp:TextBox></td>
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

 <asp:Button ID="btnsubmit" runat="server" Text="Register Here" 
        cssclass="btnsubmit" onclick="btnsubmit_Click"/></td>
</tr>
</table>


    <br />
   
    <br />
  
   

</div>
</asp:Content>


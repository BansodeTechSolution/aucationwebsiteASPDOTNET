<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="forgotpass.aspx.cs" Inherits="forgotpass" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">

    <link href="style.css" rel="Stylesheet" />
    <center>    <table width="40%" align="center" >
    <tr align="center">
<td colspan="2">
            <br />
   
            <br />
            <br />
            <br />
                <br />
   
            <br />
    </td>
</tr>
<tr align="center">
<td colspan="2">
    <h2><asp:Label ID="Label1" runat="server" Text="FORGOT PASSWORD FORM" ForeColor="Red"></asp:Label></h2></td>
</tr>
<tr align="center">
<td>
<asp:Label ID="Label3"  Text="User Type" CssClass="lblemail" runat="server"></asp:Label></td>
<td>    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="txtemail" 
        BackColor="#CCCCFF" >
        <asp:ListItem>USER</asp:ListItem>
        <asp:ListItem>SELLER</asp:ListItem>
    </asp:DropDownList>
</td>
</tr>
<tr align="center">
<td>
    <asp:Label ID="Label2" runat="server" CssClass="lblemail" Text="EMAIL ADDRESS"></asp:Label></td>
    <td><asp:TextBox ID="TextBox1" runat="server" CssClass="txtemail" ></asp:TextBox>
    <br />
    <asp:RegularExpressionValidator ID="regexEmailValid" runat="server" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
    ControlToValidate="TextBox1" ErrorMessage="Invalid Email Format" ForeColor="Red"></asp:RegularExpressionValidator>
    </td>
</tr>
<tr align="center">
<td colspan="2">
   

    </td>
</tr>
<tr align="center">
<td>
    <asp:Label ID="Label7" runat="server" CssClass="lblemail" Text="MOBILE NUMBER"></asp:Label></td>
    <td><asp:TextBox ID="TextBox4" runat="server" CssClass="txtemail"></asp:TextBox>
    <br />
 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Mobile Number"
    ForeColor="Red" ControlToValidate="TextBox4"></asp:RequiredFieldValidator>
    </td>

</tr>
<tr align="center">
<td colspan="2">
            <br />
    </td>
</tr>
<tr align="center">
<td colspan="2">
    <asp:Button ID="Button1" runat="server" Text="RECOVER PASSWORD"  cssclass="btnsubmit"
                 Font-Bold="True" Font-Italic="False" Height="25px" 
        onclick="Button1_Click" /></td>
</tr>


<tr align="center">
<td colspan="2" class="style1">
   <a href="login.aspx"> <asp:Label ID="Label5" CssClass="btnreg" runat="server" Text="LOGIN HERE"></asp:Label></a> </td>
</tr>
<tr align="center">
<td colspan="2">
    <asp:Label ID="lblerror" runat="server" Text=""></asp:Label></td>
</tr>


</table>
</center>

</asp:Content>



<%@ Page Title="" Language="C#" MasterPageFile="~/userMasterPage.master" AutoEventWireup="true" CodeFile="userfeedbackform.aspx.cs" Inherits="userfeedbackform" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <link href="style.css" rel="Stylesheet" />
 <div class="loginbox" style="  text-align: center;">
    <table width="100%"><tr align="center"><td>
<table style="height: 174px; width: 59%">
<tr align="center">
<td colspan="2"><asp:Label ID="Label1" runat="server" Text="FEEDBACK FORM" CssClass="lbl"></asp:Label>

<br /></td></tr>
<br />
<tr align="center">
<td><asp:Label ID="Label2" runat="server" Text="EMAIL ADDRESS" CssClass="lbl"></asp:Label></td>
<td><asp:TextBox ID="TextBox1" ReadOnly="true" runat="server" Width="174px" CssClass="txt"></asp:TextBox></td></tr>
<tr align="center">
<td><asp:Label ID="Label3" runat="server" Text="ANY SUGGESTION" CssClass="lbl"></asp:Label></td>
<td><asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" CssClass="txt"></asp:TextBox></td></tr>
<tr align="center">
<td colspan="2"><asp:Button ID="Button1" runat="server" Text="SUBMIT" 
        CssClass="btnsubmit" onclick="Button1_Click" /></td></tr>
<tr align="center"><td  colspan="2"><asp:Button ID="Button2" runat="server" 
        Text="CLEAR"  CssClass="btnsubmit" onclick="Button2_Click"/></td></tr>
</table>
</td></tr>
<tr align="center"><td colspan="2"> 
    <asp:Label ID="lblerror" runat="server" Text=""></asp:Label></td></tr>

</table>
</div>
</asp:Content>


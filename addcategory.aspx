<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeFile="addcategory.aspx.cs" Inherits="addcategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <center><br /><br /><br />
<table width="40%" style="height:40%;">
<tr align="center">
<td align="center" colspan="2">
<asp:Label ID="Label1" runat="server" Text="ADD CATIGORY" Font-Bold="True" Font-Italic="True">
</asp:Label>
<br /><br /><br />
</td>
</tr>
<tr align="center"><td align="center"><asp:Label ID="Label2" runat="server" Text="NAME"></asp:Label></td>
<td align="center"><asp:TextBox ID="TextBox1" runat="server" Width="237px"></asp:TextBox></td></tr>
<tr align="center" ><td colspan="2">
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Name Of Category" ControlToValidate="TextBox1" ForeColor="Red">
</asp:RequiredFieldValidator></td></tr>
<tr><td align="center" colspan="2" >
    <asp:Button ID="Submit" runat="server" 
        Text="ADDED" onclick="Submit_Click" CssClass="btnsubmit" />
        </td>
</tr>
<tr><td align="center" colspan="2" >
    <asp:Label ID="lblerror" runat="server" Font-Bold="True" Font-Italic="True" 
        ForeColor="Red"></asp:Label></td>
</tr>
</table>
<center>
        <asp:GridView ID="GridView1" runat="server" AllowSorting="True" 
            AutoGenerateColumns="False" BackColor="White" BorderColor="#CC9966" 
            BorderStyle="None" BorderWidth="1px" CellPadding="4" 
            DataSourceID="SqlDataSource1" Height="180px" Width="522px">
            <Columns>
                <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" 
                    ReadOnly="True" SortExpression="id" />
                <asp:BoundField DataField="category" HeaderText="category" 
                    SortExpression="category" />
            </Columns>
            <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
            <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
            <RowStyle BackColor="White" ForeColor="#330099" />
            <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
            <SortedAscendingCellStyle BackColor="#FEFCEB" />
            <SortedAscendingHeaderStyle BackColor="#AF0101" />
            <SortedDescendingCellStyle BackColor="#F6F0C0" />
            <SortedDescendingHeaderStyle BackColor="#7E0000" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:con %>" 
            SelectCommand="SELECT * FROM [category]"></asp:SqlDataSource>
</center>
</asp:Content>


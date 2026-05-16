<%@ Page Title="" Language="C#" MasterPageFile="~/sellerMasterPage.master" AutoEventWireup="true" CodeFile="sellersold.aspx.cs" Inherits="sellersold" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<center>
    <asp:GridView ID="GridView1" runat="server" Width="100%" 
        AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource1" 
        ForeColor="#333333" GridLines="None">
        <AlternatingRowStyle BackColor="White" />
        <Columns>
            <asp:BoundField DataField="orderid" HeaderText="orderid" 
                SortExpression="orderid" />
            <asp:BoundField DataField="sno" HeaderText="sno" 
                SortExpression="sno" />
            <asp:BoundField DataField="productid" HeaderText="productid" 
                SortExpression="productid" />
            <asp:BoundField DataField="productname" HeaderText="productname"              
                SortExpression="productname" />
            <asp:BoundField DataField="price" HeaderText="price"        
                SortExpression="price" />
            <asp:BoundField DataField="Quantity" HeaderText="Quantity" 
                SortExpression="Quantity" />
            <asp:BoundField DataField="dateoforder" HeaderText="dateoforder" 
                SortExpression="dateoforder" />
            <asp:BoundField DataField="orderaddress" HeaderText="orderaddress" 
                SortExpression="orderaddress" />
            <asp:BoundField DataField="mobilenumber" HeaderText="mobilenumber" 
                SortExpression="mobilenumber" />
            <asp:BoundField DataField="username" HeaderText="username" 
                SortExpression="username" />
        </Columns>
        <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
        <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
        <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
        <SortedAscendingCellStyle BackColor="#FDF5AC" />
        <SortedAscendingHeaderStyle BackColor="#4D0000" />
        <SortedDescendingCellStyle BackColor="#FCF6C0" />
        <SortedDescendingHeaderStyle BackColor="#820000" />
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:con %>" 
        
        SelectCommand="SELECT * FROM [orderdetails] WHERE productid= (select productid from sellLogintable where ([email] = @email))">
        <SelectParameters>
            <asp:SessionParameter Name="email" SessionField="email" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</center>
</asp:Content>


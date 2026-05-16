<%@ Page Title="" Language="C#" MasterPageFile="~/sellerMasterPage.master" AutoEventWireup="true" CodeFile="sellerhome.aspx.cs" Inherits="sellerhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

 <center><table style="width: 63%" border="0" cellpadding="1" cellspacing="0">
<tr>
    <td align="left" valign="top">
        <img id="imgtop" runat="server" src="~/images/advertise.png" alt="one" height="180" style="width: 270px" />
    </td>
    <td align="right" style="text-align:justify; width:200px">
       
            <asp:Label ID="Label2" runat="server" Font-Names="Verdana" Font-Size="Small" Font-Bold="False" Font-Italic="False" Width="355px" Height="150px"
            Text="An online auction (or also electronic auction or e-auction or eAuction) is an auction which is held over the internet.Like auctions in general, online auctions come in a variety of types like ascending English auctions, descending Dutch auctions, first-price sealed-bid, Vickrey auctions and others, which are sometimes not mutually exclusive.[4]" >
               </asp:Label>
       
    </td>
</tr>
<tr>
    <td colspan="2" style="height:5">
        &nbsp;</td>
</tr>
<tr>
    <td style="height: 169px">
        <div style="text-align:justify">
            &nbsp;<img id="imgbottom" runat="server" src="~/images/aucationonline.jpg" alt="one" width="270" height="180" /></div>
    </td>
        <td align="right" valign="top" style="text-align:justify; width:200px; height: 169px;">
            <asp:Label ID="Label3" runat="server" Font-Names="Verdana" Font-Size="Small" Font-Bold="False" Font-Italic="False" Width="355px" Height="150px"
            Text="The scope and reach of these auctions have been propelled by the Internet to a level beyond what the initial purveyors had anticipated.[5] This is mainly because online auctions break down and remove the physical limitations of traditional auctions such as geography, presence, time, space, and a small target audience.[5] This influx in reachability has also made it easier to commit unlawful actions within an auction.In 2002, online auctions were projected to account for 30% of all online e-commerce due to the rapid expansion of the popularity of the form of electronic commerce.Online auctions include business to business (B2B), business to consumer (B2C), and consumer to consumer (C2C) auctions.">
         
                </asp:Label></td>
</tr>
    <tr>
        <td colspan="2">
            <p style="text-align: justify">
                <span style="font-family: Verdana"><span style="font-size: 9pt">
                Our web site is updated regularly with information, new products and gift ideas
                so do return to see our latest gifts by post. If you dont have time to look through
                now then why not click to

                <script language="JavaScript">
<!--                    Begin
                    function addbookmark() {
                        bookmarkurl = "http://www.gifts-cabin.co.uk"
                        bookmarktitle = "The Gifts Cabin"
                        if (document.all)
                            window.external.AddFavorite(bookmarkurl, bookmarktitle)
                    }
// End -->
                </script>

                </span></span>

                <a href="javascript:addbookmark()"><font color="#0000c0"><span style="font-size: 9pt;
                    font-family: Verdana">Add " Shoppee" to your
                    list of favourites </span></font></a>
            </p>
        </td>
    </tr>
</table>
</center>


</asp:Content>


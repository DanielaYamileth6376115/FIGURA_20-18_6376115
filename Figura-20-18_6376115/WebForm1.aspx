<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura_20_18_6376115.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:Label ID="Label1" runat="server" Text="Category"></asp:Label>
        <br />
        <asp:SqlDataSource ID="sdsDropDownListCategory" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlay %>" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CategoryID,Category
FROM Category
ORDER BY Category;"></asp:SqlDataSource>
        <br />
        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="sdsDropDownListCategory" DataTextField="Category" DataValueField="CategoryID">
        </asp:DropDownList>
        <br />
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlay%>" SelectCommand="SELECT ProductID,Product
FROM Product
WHERE CategoryID=@CategoryID
ORDER BY Product;">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="CategoryID" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
        <br />
        <asp:Label ID="Label2" runat="server" Text="Product"></asp:Label>
        <br />
        <asp:ListBox ID="ListBox1" runat="server" DataSourceID="SqlDataSource2" DataTextField="Product" DataValueField="ProductID" Rows="7"></asp:ListBox>
    </form>
</body>
</html>

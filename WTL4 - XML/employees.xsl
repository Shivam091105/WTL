<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<!-- Root template -->
<xsl:template match="/">
<html>
<body>

<h2>Employee Table</h2>

<table border="1">
<tr bgcolor="yellow">
    <th>ID</th>
    <th>Name</th>
    <th>Department</th>
    <th>Salary</th>
    <th>Photo</th>
</tr>

<!-- APPLY TEMPLATES -->
<xsl:apply-templates select="employees/employee">
    <xsl:sort select="salary" data-type="number"/>
</xsl:apply-templates>

</table>

</body>
</html>
</xsl:template>

<!-- Employee template -->
<xsl:template match="employee">

<!-- Condition -->
<xsl:if test="salary &gt; 30000">

<tr>

<!-- choose condition -->
<xsl:choose>
    <xsl:when test="salary &gt; 50000">
        <td bgcolor="green"><xsl:value-of select="@emp_id"/></td>
    </xsl:when>
    <xsl:otherwise>
        <td bgcolor="red"><xsl:value-of select="@emp_id"/></td>
    </xsl:otherwise>
</xsl:choose>

<td><xsl:apply-templates select="name"/></td>
<td><xsl:apply-templates select="department"/></td>
<td><xsl:apply-templates select="salary"/></td>
<td>
    <xsl:if test="@photo">
        <img src="{@photo}" width="60" height="60"/>
    </xsl:if>
</td>

</tr>

</xsl:if>

</xsl:template>

<!-- Individual element templates -->
<xsl:template match="name">
    <xsl:value-of select="."/>
</xsl:template>

<xsl:template match="department">
    <xsl:value-of select="."/>
</xsl:template>

<xsl:template match="salary">
    <xsl:value-of select="."/>
</xsl:template>

</xsl:stylesheet>
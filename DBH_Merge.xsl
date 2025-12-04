<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text" encoding="UTF-8"/>
<xsl:strip-space elements="*"/>

	<xsl:template match="/">
		 <!-- Print the header -->
        <xsl:text>Level_Code,Reference,Parent,Label_English&#10;</xsl:text>
        
        <!-- Iterate over each category element -->
        <xsl:for-each select="/aggregated/wd:Report_Data/wd:Report_Entry">
            <xsl:value-of select="Level_Code"/>
            <xsl:text>,</xsl:text>
            <xsl:value-of select="Reference"/>
            <xsl:text>,</xsl:text>
            <xsl:value-of select="Parent"/>
            <xsl:text>,</xsl:text>
            <xsl:value-of select="Label_English"/>
            <xsl:text>&#10;</xsl:text>
        </xsl:for-each>
	</xsl:template>
</xsl:stylesheet>
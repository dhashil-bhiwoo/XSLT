<?xml version="1.0"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" xmlns:csv="csv:csv" exclude-result-prefixes="wd">
    <xsl:output method="text" encoding="utf-8"/>
    <xsl:strip-space elements="*"/>
     
    <xsl:variable name="delimiter" select="','"/>
    
    <csv:columns>
        <column>wd:object</column>
        <column>wd:cNumber</column>
        <column>wd:cName</column>
        <column>wd:company</column>
        <column>wd:supplier</column>
        <column>wd:aEvent</column>
        <column>wd:bpType</column>
        <column>wd:bpTran</column>
        <column>wd:aPersons</column>
        <column>wd:initiator</column>
        <column>wd:step</column>
        <column>wd:assignDate</column>
        <column>wd:daysAssign</column>
        <column>wd:daysPast</column>
        <column>wd:daysInitiated</column>
        <column>wd:dateInitiated</column>
        <column>wd:due</column>
    </csv:columns>

    <xsl:template match="/aggregated">

                
        <!-- Output rows for each matched wd:Report_Entry -->
        <xsl:apply-templates select="wd:Report_Data/wd:Report_Entry"/>
    </xsl:template>
    
    <xsl:template match="wd:events">
       <!-- Apply identity transform on child elements of wd:events-->
        <xsl:apply-templates select="*"/>
    </xsl:template>

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()" />
        </xsl:copy>
    </xsl:template>

    <xsl:template match="wd:Report_Entry">
        <xsl:variable name="wd:Report_Entry" select="."/>
        
        <!-- Loop through the columns in order  -->
        <xsl:for-each select="document('')/*/csv:columns/*">
            <!-- Extract the column name and value  -->
            <xsl:variable name="column" select="."/>
            <xsl:variable name="value" select="$wd:Report_Entry/*[name() = $column]"/>
            
            <!-- Quote the value if required -->
            <xsl:choose>
                <xsl:when test="contains($value, '&quot;')">
                    <xsl:variable name="x" select="replace($value, '&quot;',  '&quot;&quot;')"/>
                    <xsl:value-of select="concat('&quot;', $x, '&quot;')"/>
                </xsl:when>
                <xsl:when test="contains($value, $delimiter)">
                    <xsl:value-of select="concat('&quot;', $value, '&quot;')"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="$value"/>
                </xsl:otherwise>
            </xsl:choose>
            
            <!-- Add the delimiter unless we are the last expression -->
            <xsl:if test="position() != last()">
                <xsl:value-of select="$delimiter"/>
            </xsl:if>
        </xsl:for-each>
        
        <!-- Add a newline at the end of the record -->
        <xsl:text>&#xa;</xsl:text>
    </xsl:template>
    
</xsl:stylesheet>
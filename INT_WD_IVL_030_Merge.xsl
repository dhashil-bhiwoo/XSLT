<?xml version="1.0"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday.report/INT_WD_IVL_030" xmlns:csv="csv:csv" exclude-result-prefixes="wd">
  <xsl:output method="text" encoding="utf-8"/>
  <xsl:strip-space elements="*"/>
  
  <xsl:variable name="delimiter" select="';'"/>
  
  <csv:columns>
    <column>wd:Level_Code</column>
    <column>wd:Reference</column>
    <column>wd:Parent</column>
    <column>wd:Label_English</column>
  </csv:columns>
  
  <xsl:template match="/aggregated">
        
    <xsl:text>Level_Code;Reference;Parent;Label_English&#xa;</xsl:text>
    
    <!-- Output rows for each matched wd:Report_Entry -->
    <xsl:apply-templates select="wd:Report_Data/wd:Report_Entry">
      <xsl:sort select="wd:Level_Code" data-type="text" order="ascending"/>
    </xsl:apply-templates>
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
          <!-- <xsl:when test="contains($value, '&quot;')">
          <xsl:variable name="x" select="replace($value, '&quot;',  '&quot;&quot;')"/>
          <xsl:value-of select="concat('&quot;', $x, '&quot;')"/>
        </xsl:when> -->
        <xsl:when test="contains($value, $delimiter)">
          <xsl:value-of select="replace($value, $delimiter,  '&#160;')"/><!--  concat('&quot;', $value, '&quot;')"/> -->
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$value"/>
          <!-- <xsl:value-of select="substring(name, 1, 4)"/> -->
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
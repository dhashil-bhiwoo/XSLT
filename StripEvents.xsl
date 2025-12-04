<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    version="2.0">
   
    <xsl:template match="*/wd:Report_Entry">
        <xsl:copy-of select="/wd:events/*"/>
    </xsl:template>
    
</xsl:stylesheet>
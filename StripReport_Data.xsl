<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs wd"
    xmlns:wd="urn:com.workday/bsvc"
    version="2.0">
    <xsl:output omit-xml-declaration="yes" method="xml" version="1.0"  encoding="utf-8" indent="yes"/>
    
    <xsl:template match="/">
        <xsl:copy-of select="/wd:Report_Data/*"/>
    </xsl:template>
    
</xsl:stylesheet>
<?xml version="1.0"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday.report/INT_Supplier_Payment_Status" xmlns:csv="csv:csv" exclude-result-prefixes="wd">
  <xsl:output method="text" encoding="utf-8"/>
  <xsl:strip-space elements="*"/>
  
  <xsl:variable name="delimiter" select="';'"/>
  
  <xsl:template match="wd:Report_Data">
    <xsl:text>PAY_CODE;PAY_DATE;PAY_AMOUNT;UNIT_CODE_CURRENCY;PAY_REF;STATUS_CODE;PAYINV_INVOICE_CODE;PAYINV_SUP_NAME;PAYINV_AMOUNT;INVOICE_CODE_CALCULATED&#13;&#10;</xsl:text>
    <xsl:apply-templates select="wd:Report_Entry"/>
  </xsl:template>
  
  <xsl:template match="wd:Report_Entry">
    <!-- Count total wd:Invoice elements for comparison -->
    <xsl:variable name="totalInvoices" select="count(wd:Invoice)"/>

    <!-- Output rows for each matched wd:Report_Entry/wd:Invoice -->
    <xsl:for-each select="wd:Invoice">
      <xsl:value-of select="../wd:PAY_CODE"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="../wd:PAY_DATE"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="../wd:PAY_AMOUNT"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="../wd:UNIT_CODE_CURRENCY"/>
      <xsl:value-of select="$delimiter"/>
      <!--<xsl:value-of select="../wd:PAY_REF"/>-->
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="../wd:STATUS_CODE"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="wd:PAYINV_INVOICE_CODE"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="../wd:Supplier/wd:PAYINV_SUP_NAME"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="wd:PAYINV_AMOUNT"/>
      <xsl:value-of select="$delimiter"/>
      <xsl:value-of select="wd:INVOICE_CODE_CALCULATED"/>

      <!-- Add a newline at the end of the record -->
      <xsl:text>&#13;&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
  
</xsl:stylesheet>
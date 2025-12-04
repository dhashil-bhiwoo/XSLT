<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday/bsvc" xmlns:cus="urn:com.workday/cus"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs">
    <!-- Define keys for fast lookup -->
    <xsl:key name="companyToCountry"
        match="//wd:CompanyToCountry/wd:entry"
        use="substring-after(@keyName, 'wd:')" />
    
    <!-- Get Advance Amount Ledger to be split into parts -->
    <xsl:variable name="advAmtLedger"
        select="AggregatedData/wd:AttributeConfiguration/wd:Advance_Amount_Ledger/wd:entry" />
    <!-- //*[local-name()='Row' = and namespace-uri()='urn:schemas-microsoft-com:office:spreadsheet']
<xsl:variable name="advAmtLedger2"
		select="/iso:AggregatedData/wd:AttributeConfiguration/wd:Advance_Amount_Ledger/wd:entry" />
<xsl:variable name="advAmtLedger3"
		select="//wd:Advance_Amount_Ledger/wd:entry" />
<xsl:variable name="advAmtLedger4"
		select="/wd:Advance_Amount_Ledger/wd:entry" />
<xsl:variable name="advAmtLedger5"
		select="./wd:Advance_Amount_Ledger/wd:entry" /> -->
    
    <!-- Template to match the root element and apply templates to the root's 
		children -->
    <xsl:template match="/">
        <root>
            <xsl:apply-templates
                select="node()/*[not(self::AggregatedData)]" />
        </root>
    </xsl:template>
    
    <!-- Template to process the wd:AttributeConfiguration element -->
    <xsl:template match="wd:AttributeConfiguration" />
    
    <!-- Template to process the cus:root element -->
    <xsl:template match="cus:root">
        <xsl:apply-templates select="cus:row" />
    </xsl:template>
    
    <!-- Template to process each cus:row element -->
    <xsl:template match="cus:row">
        <xsl:variable name="amtCred"
            select="xs:decimal(cus:CREDIT)" as="xs:decimal" />
        <xsl:variable name="amtDeb"
            select="xs:decimal(cus:DEBIT)" as="xs:decimal" />
        <xsl:choose>
            <!-- <xsl:when test="cus:T20 = $advAmtLedger and ($amtDeb > 1 or $amtCred 
> 1)"> -->
            <xsl:when test="cus:T20 = $advAmtLedger">
                <!-- Retrieve the matching Country -->
                <xsl:variable name="pmsCode" select="cus:PMS_CODE" />
                <xsl:variable name="country"
                    select="key('companyToCountry', $pmsCode)/wd:finalVal" />
                
                <!-- Dynamically select the appropriate ledger percentage based on Country -->
                <xsl:variable name="ledgerPercentage"
                    select="concat('wd:', $country, '_Ledger_Percentage')" />
                <cus:row_to_explode>
                    <xsl:copy-of select="@*|node()" />
                    <cus:ledgers>
                        <xsl:for-each
                            select="//wd:AttributeConfiguration/*[name()=$ledgerPercentage]/wd:entry">
                            <cus:newLine>
                                <cus:ledger>
                                    <xsl:value-of select="./wd:rawKey" />
                                </cus:ledger>
                                <cus:ledgerPercent>
                                    <xsl:value-of select="./wd:finalVal" />
                                </cus:ledgerPercent>
                                <cus:amount>
                                    <xsl:if test="$amtCred > 0 ">
                                        <xsl:value-of
                                            select="round(xs:decimal($amtCred) * ./wd:finalVal) div 100" />
                                    </xsl:if>
                                    <xsl:if test="$amtDeb > 0 ">
                                        <xsl:value-of
                                            select="round(xs:decimal($amtDeb) * ./wd:finalVal) div 100" />
                                    </xsl:if>
                                </cus:amount>
                            </cus:newLine>
                        </xsl:for-each>
                    </cus:ledgers>
                </cus:row_to_explode>
            </xsl:when>
            <xsl:otherwise>
                <!-- If not advance amount Ledger, just copy the row as is -->
                <advLedger><xsl:value-of select="$advAmtLedger" /></advLedger>
                <!-- 
<advLedger2><xsl:value-of select="$advAmtLedger2" /></advLedger2>
<advLedger3><xsl:value-of select="$advAmtLedger3" /></advLedger3>
<advLedger4><xsl:value-of select="$advAmtLedger4" /></advLedger4>
<advLedger5><xsl:value-of select="$advAmtLedger5" /></advLedger5> -->
                
                <xsl:copy>
                    <xsl:apply-templates select="@*|node()" />
                </xsl:copy>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Identity template to copy all other elements and attributes -->
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()" />
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>
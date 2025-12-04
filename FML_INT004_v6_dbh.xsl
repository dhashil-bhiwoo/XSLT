<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:gesmes="http://www.gesmes.org/xml/2002-08-01" 
xmlns:ecb="http://www.ecb.int/vocabulary/2002-08-01/eurofxref" 
xmlns="urn:com.workday/CurrencyConnector" 
xsi:schemaLocation="urn:com.workday/CurrencyConnector schema.xsd" 
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">

	<xsl:output method="xml" version="1.0" encoding="utf-8" indent="yes"/>
	<!--ADN - FML-11 - DBH-->
    <!--Generate Currency Rate connector XML file from ECB XML file-->
	<!-- Static values -->
	<xsl:variable name="CalculateInverseRate" select="1"/>
	<xsl:variable name="CalculateCrossRates" select="1"/>
	<xsl:variable name="CrossRatesAnchorCurrency" select="'EUR'"/>
	<xsl:variable name="FromCurrency" select="'EUR'"/>
	<xsl:variable name="CurrencyRateType" select="'Current'"/>	
	
	<xsl:template match="/gesmes:Envelope">
		<CurrencyConnectorRequest>
			<CalculateInverseRate>1</CalculateInverseRate>
			<CalculateCrossRates>1</CalculateCrossRates>
			<CrossRatesAnchorCurrency>EUR</CrossRatesAnchorCurrency>
			<xsl:apply-templates select="ecb:Cube/ecb:Cube"/>
		</CurrencyConnectorRequest>
	</xsl:template>
	
	<xsl:template match="ecb:Cube/ecb:Cube">
		<xsl:variable name="timestamp" select="ecb:Cube/ecb:Cube/@time"/>
			<xsl:for-each select="ecb:Cube">
				<CurrencyConversionRateData>
					<EffectiveTimestamp>
						<xsl:value-of select="../@time"/>
					</EffectiveTimestamp>
					<FromCurrency>EUR</FromCurrency>
					<TargetCurrency>
						<xsl:value-of select="@currency"/>
					</TargetCurrency>
					<CurrencyRateType>Current</CurrencyRateType>
					<CurrencyRate>
						<xsl:value-of select="@rate"/>
					</CurrencyRate>
				</CurrencyConversionRateData>
			</xsl:for-each>
	</xsl:template>
	
</xsl:stylesheet>
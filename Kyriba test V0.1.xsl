<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:etv="urn:com.workday/etv" 
 xmlns:xs="http://www.w3.org/2001/XMLSchema" 
 xmlns:iso="urn:iso:std:iso:20022:tech:xsd:pain.001.001.03" 
 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
 xmlns="urn:iso:std:iso:20022:tech:xsd:pain.001.001.03" 
 version="2.0" 
 exclude-result-prefixes="iso xsi xs etv">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:strip-space elements="*"/>
	
	<!-- Getting payment category into a variable to allow for reuse at different levels -->
	<xsl:variable name="PaymentCat" select="iso:CstmrCdtTrfInitn/iso:PmtInf/iso:CdtTrfTxInf/iso:CalculatedField[@name='PaymentCategory']" />
	
	<!-- Copy all elements. By default, transform every node and attribute into a copy of itself.-->
	<xsl:template match="@*|node()">
		<xsl:copy>
			<!-- recurse if no explicit matching template -->
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>
	
	

	
	<!-- Removing tags of CalculatedField from Original Generated file -->
	<xsl:template match="iso:CalculatedField"/>


	<!-- Retrieving TransactionCode from CF named "TransactionCode" -->
	<xsl:template match="iso:CdtTrfTxInf/iso:PmtTpInf">
        <PmtTpInf>
			<SvcLvl>		
				<Cd>
					<xsl:value-of select="../iso:CalculatedField[@name='TransactionCode']"/>
				</Cd>
			</SvcLvl>
			
			<xsl:choose>
				<xsl:when test="../iso:CalculatedField[@name='PaymentCategory']='Supplier Payment'" >
					<CashFlowTag>TagToRetrieveFromSupplier</CashFlowTag>
				</xsl:when>
				<xsl:when test="../iso:CalculatedField[@name='PaymentCategory']='Ad Hoc Payment'">
					<CashFlowTag>TagToRetrieveFromSpendCat</CashFlowTag>
				</xsl:when>	
			</xsl:choose>
			
			
			
	    </PmtTpInf>
    </xsl:template>



   
   <!-- Manage Purpose Code via transformation --> 
   <!-- Purpose Code -->
				<!-- IF Vendor Bank account Country=Japan AND Payment type=Domestic THEN "OTHR" -->
				<!-- IF Vendor Bank account Country=Singapore AND Payment type=Domestic THEN "OTHR" -->

   <xsl:template match="iso:CdtTrfTxInf/iso:Purp">    
      <xsl:copy>  
		<xsl:choose>
			<xsl:when test="((../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry = ('JP','SG')) and (../iso:CalculatedField[@name='PaymentType']='Domestic'))" >
				<Cd>OTHR</Cd>
			</xsl:when>
			<xsl:when test="((../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry != ('JP','SG')) and (../iso:CalculatedField[@name='PaymentType']!='Domestic'))">
				<Cd>OTHR</Cd>
			</xsl:when>		
		</xsl:choose>	
      </xsl:copy>
   </xsl:template>
   
   
   
   <!-- Type d'agence bancaire -->
	<!-- IF Vendor Bank account Country=Japan AND Payment type=Domestic THEN "Other" -->
	<!-- <IdentifierType>Other</IdentifierType> -->
	<!-- Identifiant d'agence bancaire -->
	<!-- IF Vendor country=Japan AND Payment type=Domestic THEN calculate value base on the vendor account type -->
	<!-- <IdentifierValue>04</IdentifierValue> -->
   

	 <xsl:template match="iso:CdtTrfTxInf/iso:CdtrAgt">  
		 <CdtrAgt>
			
			<xsl:copy-of select = "*"/>
				<xsl:choose> 
					<xsl:when test="((iso:FinInstnId/iso:PstlAdr/iso:Ctry = ('JP')) and (../iso:CalculatedField[@name='PaymentType']='Domestic'))" > 
						<IdentifierType>Other</IdentifierType>
						<IdentifierValue etv:map="IdentifierValueADN" etv:direction="out"><xsl:value-of select="../iso:CalculatedField[@name='AccountTypeParentReferenceValue']"/></IdentifierValue>
					</xsl:when>
				</xsl:choose>	 
		</CdtrAgt>
	</xsl:template>
	
</xsl:stylesheet>

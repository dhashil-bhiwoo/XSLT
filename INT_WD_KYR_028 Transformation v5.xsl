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
	
	
	<!-- Copy all elements. By default, transform every node and attribute into a copy of itself.-->
	<xsl:template match="@*|node()">
		<xsl:copy>
			<!-- recurse if no explicit matching template -->
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>
	
	<!-- Removing tags of CalculatedField from Original Generated file -->
	<!-- <xsl:template match="iso:CalculatedField"/> -->


	<!-- Retrieving TransactionCode from CF named "TransactionCode" -->
	<xsl:template match="iso:CdtTrfTxInf/iso:PmtTpInf">
        <PmtTpInf>
			<xsl:copy-of select = "*"/> <!-- Keep CtgyPurp -->
					
			<Transaction>		
				<Cd>
					<xsl:value-of select="../iso:CalculatedField[@name='TransactionCode']"/>
				</Cd>
			</Transaction>
			
			<xsl:choose>
				<xsl:when test="../iso:CalculatedField[@name='PaymentCategory']='Supplier Payment'" >
					<CashFlowTag>
						<Cd><xsl:value-of select="../iso:CalculatedField[@name='CashFlowTagSupplier']"/></Cd>
					</CashFlowTag>
				</xsl:when>
				<xsl:when test="../iso:CalculatedField[@name='PaymentCategory']='Ad Hoc Payment'">
					<CashFlowTag>
						<Cd><xsl:value-of select="../iso:CalculatedField[@name='CashFlowTag']"/></Cd>
					</CashFlowTag>
				</xsl:when>	
				<xsl:when test="../iso:CalculatedField[@name='PaymentCategory']='Intercompany Payment'">
					<CashFlowTag>
						<Cd><xsl:value-of select="../iso:CalculatedField[@name='CashFlowTag']"/></Cd>
					</CashFlowTag>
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
			<xsl:when test="((../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry = ('JP','SG')) and (../iso:CalculatedField[@name='PaymentType']=('Singapore Domestic Wire','Japan Domestic Wire')))" >
			<!-- ADI 22072024 - Removed LU from hardcoded list -->
				<Cd>OTHR</Cd>
			</xsl:when>
			<!--<xsl:when test="((../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry != ('JP','SG','LU')) and (../iso:CalculatedField[@name='PaymentType']!='Domestic'))">
				<Cd>OTHR</Cd>
			</xsl:when>	-->	
		</xsl:choose>	
      </xsl:copy>
   </xsl:template>    

   
   
   <!-- Type d'agence bancaire -->
	<!-- IF Vendor Bank account Country=Japan AND Payment type=Domestic THEN "Other" -->
	<!-- <IdentifierType>Other</IdentifierType> -->
	<!-- Identifiant d'agence bancaire -->
	<!-- IF Vendor country=Japan AND Payment type=Domestic THEN calculate value base on the vendor account type -->
	<!-- <IdentifierValue>04</IdentifierValue> -->
  

	<xsl:template match="iso:CdtTrfTxInf/iso:CdtrAgt/iso:FinInstnId/iso:ClrSysMmbId">
		<xsl:copy>
		  <xsl:apply-templates select="@*"/>
			<xsl:choose> 
				<xsl:when test="((../iso:PstlAdr/iso:Ctry = ('JP')) and (../../../iso:CalculatedField[@name='PaymentType']='Japan Domestic Wire'))" > 
					<MmbId etv:map="IdentifierValueADN" etv:direction="out"><xsl:value-of select="../../../iso:CalculatedField[@name='AccountTypeParentReferenceValue']"/></MmbId>
				</xsl:when>
				<xsl:when test="((../iso:PstlAdr/iso:Ctry != ('JP')) and (../../../iso:CalculatedField[@name='PaymentType']!='Japan Domestic Wire'))" > 
					<xsl:copy-of select = "*"/>
				</xsl:when>
			</xsl:choose>
		</xsl:copy>
	</xsl:template>
  
  
	<xsl:template match="iso:CdtTrfTxInf/iso:CdtrAgt">
		<xsl:copy>
		<xsl:apply-templates select="@*"/>  
		<xsl:choose>	
			<xsl:when test="((iso:FinInstnId/iso:PstlAdr/iso:Ctry = ('JP')) 
							and (../iso:CalculatedField[@name='PaymentType']='Japan Domestic Wire'))" >
				<IdentifierValue>Other</IdentifierValue>		
			</xsl:when>
		</xsl:choose>
		
		<xsl:apply-templates select="* except iso:FinInstnId"/>  
		<xsl:apply-templates select="iso:FinInstnId"/>  
		</xsl:copy>
	</xsl:template>
  
  
	
	
	
	
	<!-- For intercompany payments, the ID of the bank account is sent. Otherwise, the IBAN or the account number are sent. <CdtrAcct>-->
	<xsl:template match="iso:CdtTrfTxInf/iso:CdtrAcct/iso:Id">    
      <xsl:copy>  
		<xsl:choose>
			<xsl:when test="(../iso:CalculatedField[@name='PaymentCategory']='Intercompany Payment')" >
				<IBAN><xsl:value-of select="iso:IBAN"/></IBAN>
			</xsl:when>
			<xsl:when test="((../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry != ('JP','SG')) and (../iso:CalculatedField[@name='PaymentType']!=('Singapore Domestic Wire','Japan Domestic Wire')))">
				<IBAN>OTHR</IBAN>
			</xsl:when>		
		</xsl:choose>	
      </xsl:copy>
   </xsl:template>
   
   
   
  

<!-- For DbtrAcct 
  Replace <IBAN> tag inside <Id> with <Othr> and another <Id> tag with the IBAN -->
  <!-- Bank account Id, it's the "code compte" in Kyriba  -->
 <!-- if <xsl:value-of select="iso:IBAN"/> not empty then > -->

  
  
	   <xsl:template match="iso:DbtrAcct/iso:Id">
		<xsl:copy> 
			<!--<xsl:if test="normalize-space(iso:IBAN) = ''">-->
				<Othr>
					<Id><xsl:value-of select="../../iso:CdtTrfTxInf/iso:CalculatedField[@name='BankAccountId']"/></Id>
				</Othr>
			<!--</xsl:if>-->
		</xsl:copy>
	   </xsl:template>   
	   
	 <!-- For CdtrAcct   -->
	 <!-- IBAN or Account Number or Bank Account ID (for interco) -->
	 <!-- For intercompany payments, the ID of the bank account is sent. 
	 Otherwise, the IBAN or the account number are sent. -->
	 <!-- ADI - if interco - bring BankID, if not interco & IBAN empty, leave as is 
	 use choose -->
	 <!-- ADI 22072024 - Added 'International Intercompany Wire EUR','International Intercompany Wire USD' -->
	   <xsl:template match="iso:CdtTrfTxInf/iso:CdtrAcct/iso:Id">
		<xsl:copy> 
			<Othr>
			<xsl:if test="../../iso:CalculatedField[@name='PaymentType'] = ('International Intercompany Wire','International Intercompany Wire EUR','International Intercompany Wire USD')">
				<Id><xsl:value-of select="../../iso:CalculatedField[@name='BankAccountId']"/></Id>
			</xsl:if>
			<xsl:if test="../../iso:CalculatedField[@name='PaymentType'] != ('International Intercompany Wire','International Intercompany Wire EUR','International Intercompany Wire USD') and normalize-space(iso:IBAN) != ''">
				<Id><xsl:value-of select="iso:IBAN"/></Id>
			</xsl:if>
			<xsl:if test="../../iso:CalculatedField[@name='PaymentType'] != ('International Intercompany Wire','International Intercompany Wire EUR','International Intercompany Wire USD') and normalize-space(iso:IBAN) = ''">
				<Id><xsl:value-of select="iso:Othr/iso:Id"/></Id>
			</xsl:if>
			</Othr>
		</xsl:copy>
	   </xsl:template>  

<!--Instruction for Debtor Agent  -->
 <!-- use receiving purpose code BankInstructionReceivingPurposeCode
 - if empty - take originating else, no tags -->
		
   <xsl:template match="iso:CdtTrfTxInf">
	<xsl:copy>	 
		<xsl:apply-templates select="@* | node()"/>
        
		<!--<xsl:if test="normalize-space(iso:CalculatedField[@name='BankInstructionDbtr']) != ''"> 
         <InstrForDbtrAgt>
		 <xsl:value-of select="iso:CalculatedField[@name='BankInstructionDbtr']"/>
		 </InstrForDbtrAgt>          
        </xsl:if> --> 
		<!-- ADI 22072024 - add condition: Country = JP, Currency != JPY , payment type: International -->
			<xsl:choose>          
				<xsl:when test="normalize-space(iso:CalculatedField[@name='BankInstructionReceivingPurposeCode']) != ''">
					<Freetext2>
					<xsl:value-of select="iso:CalculatedField[@name='BankInstructionReceivingPurposeCode']"/>
					</Freetext2> 
				</xsl:when>
				<xsl:when test="normalize-space(iso:CalculatedField[@name='BankInstructionDbtr']) != ''">
					<Freetext2>
					<xsl:value-of select="iso:CalculatedField[@name='BankInstructionDbtr']"/>
					</Freetext2> 
				</xsl:when>
			</xsl:choose>

		
	</xsl:copy>
   </xsl:template>


	<!-- RemittanceInfo -->
	<!-- Removing tags of RmtInf if already exists -->
	<xsl:template match="iso:RmtInf"/>
	
	<xsl:template match="iso:CdtTrfTxInf">    
      <xsl:copy>  
		<xsl:apply-templates select="@* | node()"/>
		
		<!-- ADI 22072024 Always output creditor and amount info -->
		<!--
		<xsl:if test="normalize-space(iso:CalculatedField[@name='Override Ustrd POP']) != ''">			
			<RmtInf>
			<Ustrd><xsl:value-of select="iso:CalculatedField[@name='Override Ustrd POP']"/></Ustrd>
			</RmtInf>
		</xsl:if>
		
		<xsl:if test="normalize-space(iso:CalculatedField[@name='Override Ustrd POP']) = ''">			
			
			<RmtInf>
			<Ustrd>Creditor: <xsl:value-of select="iso:Cdtr/iso:Nm"/> Amount: <xsl:value-of select="iso:Amt"/> <xsl:value-of select="iso:Amt/iso:InstdAmt/@Ccy"/></Ustrd>
			</RmtInf>
		</xsl:if>
		-->
		<RmtInf>
			<Ustrd>Creditor: <xsl:value-of select="iso:Cdtr/iso:Nm"/> Amount: <xsl:value-of select="iso:Amt"/> <xsl:value-of select="iso:Amt/iso:InstdAmt/@Ccy"/></Ustrd>
			<!-- Bring Supplier Name + Amount (CdtTrfTxInf/Amt) -->
		</RmtInf>
		
		<!-- For Charge Bearer -->
		<xsl:if test="normalize-space(iso:CalculatedField[@name='ChargeBearer']) != ''"> 
         <ChrgBr>
			<xsl:if test="normalize-space(iso:CalculatedField[@name='ChargeBearer']) = 'SHAR'">1</xsl:if>  
			<xsl:if test="normalize-space(iso:CalculatedField[@name='ChargeBearer']) = 'DEBT'">2</xsl:if> 
			<xsl:if test="normalize-space(iso:CalculatedField[@name='ChargeBearer']) = 'CRED'">3</xsl:if> 
		 </ChrgBr>          
        </xsl:if> 
        <xsl:if test="normalize-space(iso:CalculatedField[@name='ChargeBearer']) = ''"> 
         <ChrgBr>1</ChrgBr>      <!-- ADI 22072024 Change default value from SHAR to 1 -->    
        </xsl:if>
	  </xsl:copy>
	</xsl:template>

	<!-- InstrForDbtrAgt to rename to Freetext2 -->
	<!--
	<xsl:template match="iso:CdtTrfTxInf/iso:InstrForDbtrAgt">
        <Freetext2><xsl:apply-templates select="@*|node()" /></Freetext2>
    </xsl:template>
	-->
	
	 <!-- For CdtrAcct - add tag for    -->
	 <!-- Copy data from <Id>SUP-0000126</Id> to new path <Cdtr><InternalId><Id> -->
	 
	   <xsl:template match="iso:CdtTrfTxInf/iso:Cdtr/iso:Id">
		<xsl:copy> 
			<!--<xsl:apply-templates select="@* | node()"/>-->
			<InternalId>
					<Id><xsl:value-of select="../iso:Id/iso:OrgId/iso:Othr/iso:Id"/></Id>
			</InternalId>
		</xsl:copy>
	   </xsl:template>  
	
	
	
	
	<xsl:template match="iso:CdtTrfTxInf/iso:Purp">
    <xsl:if test="../iso:CdtrAgt/iso:FinInstnId/iso:PstlAdr/iso:Ctry != ('JP','SG')"> 
	<!-- ADI 22072024 - Removed LU from hardcoded list -->
      <xsl:apply-templates select="@*"/> </xsl:if>
  </xsl:template>
	
	
</xsl:stylesheet>
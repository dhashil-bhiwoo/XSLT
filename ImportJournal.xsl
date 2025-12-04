<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" exclude-result-prefixes="xsl this xsd ctx jmap jt tube"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:ctx="java:com.capeclear.mediation.MediationContext" xmlns:jmap="java:java.util.Map"
	xmlns:jt="http://saxon.sf.net/java-type"
	xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
	xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
	xmlns:this="urn:this-stylesheet">
	<xsl:output indent="yes" method="xml" />
	
	<!--
	<xsl:param name="Account.Set" />
	<xsl:param name="Location" />
	<xsl:param name="Currency.Rate.Type" />
	<xsl:param name="Journal.Source" />
	
	  -->
	

   <!-- 
	<xsl:variable name="ctx" select="tube:getCurrentMediationContext()" />

	<xsl:variable name="CompanyCurrency"
		select="ctx:getProperty($ctx, 'Company.Currency.Map')" as="jt:java.util.Map" />
    -->

	<!-- XSLT Entry Point Match -->
	<xsl:template match="Journal">


		<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
			xmlns:xsd="http://www.w3.org/2001/XMLSchema">
			<env:Body>
				<wd:Import_Accounting_Journal_Request
					xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="true" wd:version="v40.1"
					wd:Create_Journal_with_Errors="true">

					<wd:Business_Process_Parameters>
						<wd:Auto_Complete>true</wd:Auto_Complete>
						<wd:Comment_Data>
							<wd:Comment> Loaded by the integration - INT011 Journal Inbound</wd:Comment>
						</wd:Comment_Data>
					</wd:Business_Process_Parameters>

					<wd:Accounting_Journal_Data>

						<wd:Accounting_Journal_ID>
							<xsl:value-of select="Header-Key" />
						</wd:Accounting_Journal_ID>

						<wd:Company_Reference>
							<wd:ID wd:type="Company_Reference_ID">
								<xsl:value-of select="Company" />
							</wd:ID>
						</wd:Company_Reference>

						<wd:Ledger_Type_Reference>
							<wd:ID wd:type="Ledger_Type_ID">Actuals</wd:ID>
						</wd:Ledger_Type_Reference>

						<wd:Accounting_Date>
							<!-- <xsl:value-of select="concat(substring(POSTING-PERIOD,7,4),'-',substring(POSTING-PERIOD,4,2),'-',substring(POSTING-PERIOD,1,2))" 
								/> -->

							<!-- <xsl:value-of -->
							<!-- select="xs:date(concat(substring(Accounting-Date,7,4),'-',substring(Accounting-Date,1,2),'-',substring(Accounting-Date,4,2)))" 
								/> -->

							<xsl:value-of select="Accounting-Date" />
						</wd:Accounting_Date>
						<wd:Journal_Source_Reference>
							<wd:ID wd:type="Journal_Source_ID">
								<xsl:value-of select="$Journal.Source" />
							</wd:ID>
						</wd:Journal_Source_Reference>
						<wd:Submit>true</wd:Submit>
						<!-- <wd:Include_Tax_Lines>true</wd:Include_Tax_Lines> -->
						<wd:Journal_Entry_Memo>
							<xsl:value-of select="Header-Memo" />
						</wd:Journal_Entry_Memo>
						<wd:Currency_Rate_Type_Reference>
							<wd:ID wd:type=" Currency_Rate_Type_ID ">
								<xsl:value-of select="$Currency.Rate.Type" />
							</wd:ID>
						</wd:Currency_Rate_Type_Reference>
						<wd:Currency_Reference>
							<wd:ID wd:type=" Currency_ID ">
								<xsl:value-of select="jmap:get($CompanyCurrency,string(Company))" />
							</wd:ID>
						</wd:Currency_Reference>
						<wd:External_Reference_ID>
							<xsl:value-of select="Header-External-Ref-ID" />
						</wd:External_Reference_ID>

						<xsl:for-each select="Line">
							<wd:Journal_Entry_Line_Replacement_Data>

								<!-- <wd:Line_Company_Reference> -->
								<!-- <wd:ID wd:type="Company_Reference_ID"> -->
								<!-- <xsl:value-of select="ENTITY_ID" /> -->
								<!-- </wd:ID> -->
								<!-- </wd:Line_Company_Reference> -->
								<wd:Ledger_Account_Reference>
									<wd:ID wd:type="Ledger_Account_ID" wd:parent_id="{$Account.Set}"
										wd:parent_type="Account_Set_ID">
										<xsl:value-of select="Ledger-Account" />
									</wd:ID>
								</wd:Ledger_Account_Reference>

								<wd:Budget_Date>
									<!-- <xsl:value-of -->
									<!-- select="xs:date(concat(substring(Budget-Date,7,4),'-',substring(Budget-Date,1,2),'-',substring(Budget-Date,4,2)))" 
										/> -->
									<xsl:value-of select="Budget-Date" />

								</wd:Budget_Date>

								<wd:Currency_Reference>
									<wd:ID wd:type=" Currency_ID ">
										<xsl:value-of select="Currency" />
									</wd:ID>
								</wd:Currency_Reference>

								<xsl:if test="Debit-Amount != ''">
									<wd:Debit_Amount>
										<xsl:value-of select="format-number(Debit-Amount, '#.###')" />
									</wd:Debit_Amount>
								</xsl:if>

								<xsl:if test="Credit-Amount != ''">
									<wd:Credit_Amount>
										<xsl:value-of select="format-number(Credit-Amount, '#.###')" />
									</wd:Credit_Amount>
								</xsl:if>

								<wd:Memo>
									<xsl:value-of select="Memo" />
								</wd:Memo>

								<xsl:choose>
									<xsl:when test="Cost-Center != ''">
										<wd:Worktags_Reference>
											<wd:ID wd:type="Cost_Center_Reference_ID">
												<xsl:value-of select="Cost-Center" />
											</wd:ID>
										</wd:Worktags_Reference>
									</xsl:when>
								</xsl:choose>

								<xsl:if test="Spend-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Spend_Category_ID">
											<xsl:value-of select="Spend-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Customer != ''">
									<wd:Worktags_Reference>
									
									<!--  <wd:ID wd:type="Customer_ID"> -->
										<wd:ID wd:type="Customer_Reference_ID">
										
										
											<xsl:value-of select="Customer" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Product-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Worktag_1_ID">
											<xsl:value-of select="Product-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Refund-Pay-Type != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Worktag_3_ID">
											<xsl:value-of select="Refund-Pay-Type" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Supplier != ''">
								
								
								
									<wd:Worktags_Reference>
									<!--  <wd:ID wd:type="Supplier_ID">  -->
										<wd:ID wd:type="Supplier_Reference_ID">
											<xsl:value-of select="Supplier" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Intercompany-Affiliate != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Revenue_Category_ID">
											<xsl:value-of select="Intercompany-Affiliate" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Revenue-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Revenue_Category_ID">
											<xsl:value-of select="Revenue-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Product-Provider != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Organization_Reference_ID">
											<xsl:value-of select="Product-Provider" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>
								<wd:External_Reference_ID>
									<xsl:value-of select="Line-External-Reference-ID" />
								</wd:External_Reference_ID>

							</wd:Journal_Entry_Line_Replacement_Data>
							
							
								<wd:Journal_Entry_Line_Replacement_Data>

								<!-- <wd:Line_Company_Reference> -->
								<!-- <wd:ID wd:type="Company_Reference_ID"> -->
								<!-- <xsl:value-of select="ENTITY_ID" /> -->
								<!-- </wd:ID> -->
								<!-- </wd:Line_Company_Reference> -->
								<wd:Ledger_Account_Reference>
									<wd:ID wd:type="Ledger_Account_ID" wd:parent_id="{$Account.Set}"
										wd:parent_type="Account_Set_ID">
										<xsl:value-of select="Ledger-Account" />
									</wd:ID>
								</wd:Ledger_Account_Reference>

								<wd:Budget_Date>
									<!-- <xsl:value-of -->
									<!-- select="xs:date(concat(substring(Budget-Date,7,4),'-',substring(Budget-Date,1,2),'-',substring(Budget-Date,4,2)))" 
										/> -->
									<xsl:value-of select="Budget-Date" />

								</wd:Budget_Date>

								<wd:Currency_Reference>
									<wd:ID wd:type=" Currency_ID ">
										<xsl:value-of select="Currency" />
									</wd:ID>
								</wd:Currency_Reference>

								<xsl:if test="Debit-Amount =''">
									<wd:Debit_Amount>
										<xsl:value-of select="format-number(Debit-Amount, '0.000')" />
									</wd:Debit_Amount>
								</xsl:if>

								<xsl:if test="Credit-Amount != ''">
									<wd:Credit_Amount>
										<xsl:value-of select="format-number(Credit-Amount, '0.000')" />
									</wd:Credit_Amount>
								</xsl:if>

								<wd:Memo>
									<xsl:value-of select="Memo" />
								</wd:Memo>

								<xsl:choose>
									<xsl:when test="Cost-Center != ''">
										<wd:Worktags_Reference>
											<wd:ID wd:type="Cost_Center_Reference_ID">
												<xsl:value-of select="Cost-Center" />
											</wd:ID>
										</wd:Worktags_Reference>
									</xsl:when>
								</xsl:choose>

								<xsl:if test="Spend-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Spend_Category_ID">
											<xsl:value-of select="Spend-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Customer != ''">
									<wd:Worktags_Reference>
									
									<!--  <wd:ID wd:type="Customer_ID"> -->
										<wd:ID wd:type="Customer_Reference_ID">
										
										
											<xsl:value-of select="Customer" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Product-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Worktag_1_ID">
											<xsl:value-of select="Product-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Refund-Pay-Type != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Worktag_3_ID">
											<xsl:value-of select="Refund-Pay-Type" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Supplier != ''">
								
								
								
									<wd:Worktags_Reference>
									<!--  <wd:ID wd:type="Supplier_ID">  -->
										<wd:ID wd:type="Supplier_Reference_ID">
											<xsl:value-of select="Supplier" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Intercompany-Affiliate != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Revenue_Category_ID">
											<xsl:value-of select="Intercompany-Affiliate" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Revenue-Category != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Revenue_Category_ID">
											<xsl:value-of select="Revenue-Category" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>

								<xsl:if test="Product-Provider != ''">
									<wd:Worktags_Reference>
										<wd:ID wd:type="Custom_Organization_Reference_ID">
											<xsl:value-of select="Product-Provider" />
										</wd:ID>
									</wd:Worktags_Reference>
								</xsl:if>
								<wd:External_Reference_ID>
									<xsl:value-of select="Line-External-Reference-ID" />
								</wd:External_Reference_ID>

							</wd:Journal_Entry_Line_Replacement_Data>
							

						</xsl:for-each>
					</wd:Accounting_Journal_Data>
				</wd:Import_Accounting_Journal_Request>
			</env:Body>
		</env:Envelope>
	</xsl:template>
</xsl:stylesheet>

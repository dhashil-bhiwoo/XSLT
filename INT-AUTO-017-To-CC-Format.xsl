<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0"
	xmlns:ns="urn:iso:std:iso:20022:tech:xsd:pain.001.001.03">
	<xsl:output method="xml" indent="no" />

	<xsl:param name="p.Filename" />

	<xsl:template match="ns:root">
		<JournalConnectorFileData
			xmlns="urn:com.workday/JournalConnector"
			xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
			xmlns:jc="urn:com.workday/JournalConnector" jc:addOnly="true"
			jc:CreateJournalwithErrors="true">

<!-- 			<AccountingJournalReferenceID
				jc:type="Accounting_Journal_ID">
				<xsl:value-of select="$p.Filename" />
			</AccountingJournalReferenceID>
 -->
			<AccountingJournalData>
	<!-- 			<AccountingJournalID>
					<xsl:value-of select="$p.Filename" />
				</AccountingJournalID>
 -->
				<Submit>1</Submit>

				<CompanyReferenceID
					jc:type="Company_Reference_ID">
					<xsl:value-of select="ns:row[1]/ns:CompanyReferenceID" />
				</CompanyReferenceID>

				<Currency>
					<xsl:value-of select="ns:row[1]/ns:Currency" />
				</Currency>
				
				<LedgerType>ACTUALS</LedgerType>
				
				<AccountingDate>
					<xsl:value-of select="ns:row[1]/ns:AccountingDate" />
				</AccountingDate>
				
				<JournalSource>
					<xsl:value-of select="'Integration_Opera'" />
				</JournalSource>
				
				<JournalEntryMemo>
					<xsl:value-of select="$p.Filename" />
				</JournalEntryMemo>

				<xsl:for-each select="ns:row">
					<JournalEntryLineReplacementData>
						<xsl:variable name="villaid">
							<xsl:value-of
								select="concat(ns:PMS_CODE,'_',ns:ROOM)" />
						</xsl:variable>

						<LedgerAccountReferenceID
							jc:type="Ledger_Account_ID"
							jc:parentId="Soneva_Child_Account_Set"
							jc:parentType="Account_Set_ID">
							<xsl:value-of select="ns:T20" />
						</LedgerAccountReferenceID>

						<xsl:if test="ns:DEBIT != '' and ns:DEBIT != 0">
							<DebitAmount>
								<xsl:value-of select="ns:DEBIT" />
							</DebitAmount>
						</xsl:if>

						<xsl:if test="ns:CREDIT != '' and ns:CREDIT != 0">
							<CreditAmount>
								<xsl:value-of select="ns:CREDIT" />
							</CreditAmount>
						</xsl:if>

						<Currency>
							<xsl:value-of select="ns:CURR" />
						</Currency>

						<Memo>
							<xsl:value-of select="ns:MEMO" />
						</Memo>
						<JournalLineExternalReferenceID>
							<xsl:value-of select="ns:CONF_NO" />
						</JournalLineExternalReferenceID>

						<xsl:if test="ns:T24 !=''">
							<WorktagsReferenceID
								jc:type="Bank_Account_ID">
								<xsl:value-of select="ns:T24" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:T21 !=''">
							<WorktagsReferenceID
								jc:type="Cost_Center_Reference_ID">
								<xsl:value-of select="ns:T21" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:T23 !=''">
							<WorktagsReferenceID
								jc:type="Spend_Category_ID">
								<xsl:value-of select="ns:T23" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:T22 != ''">
							<WorktagsReferenceID
								jc:type="Revenue_Category_ID">
								<xsl:value-of select="ns:T22" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:ROOM != ''">
							<WorktagsReferenceID
								jc:type="Custom_Organization_Reference_ID">
								<xsl:value-of select="$villaid" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:NAME_ID != ''">
							<WorktagsReferenceID jc:type="Customer_ID">
								<xsl:value-of select="ns:NAME_ID" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:AGENT_ID != ''">
							<WorktagsReferenceID
								jc:type="Custom_Worktag_1_ID">
								<xsl:value-of select="ns:AGENT_ID" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:T25 != ''">
							<WorktagsReferenceID
								jc:type="Custom_Worktag_3_ID">
								<xsl:value-of select="ns:T25" />
							</WorktagsReferenceID>
						</xsl:if>

						<xsl:if test="ns:MKT_CODE != ''">
							<WorktagsReferenceID
								jc:type="Custom_Worktag_4_ID">
								<xsl:value-of select="ns:MKT_CODE" />
							</WorktagsReferenceID>
						</xsl:if>
					</JournalEntryLineReplacementData>
				</xsl:for-each>
			</AccountingJournalData>
		</JournalConnectorFileData>
	</xsl:template>
</xsl:stylesheet>
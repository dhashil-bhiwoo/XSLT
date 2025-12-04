<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">

    <!--This line makes the output easier to read. However, it's best practice to remove this line or change it to indent="no" after finalizing your code-->
    <xsl:output indent="yes" method="xml"/>

    <xsl:template match="Invoice">
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:bsvc="urn:com.workday/bsvc">
            <soapenv:Body>
                <wd:Submit_Supplier_Invoice_Request xmlns:wd="urn:com.workday/bsvc"
                    wd:Add_Only="false" wd:version="v42.0">
                    <!-- If Add_Only="false" send everything again. Attention, si il y a un BP Change en cours, ce dernier disparaitra si une requête WS est faite entre temps ! -->
                    <wd:Business_Process_Parameters>
                        <wd:Auto_Complete>true</wd:Auto_Complete>
                    </wd:Business_Process_Parameters>

                    <wd:Supplier_Invoice_Data>
                        <!-- Header -->
                        <wd:Supplier_Invoice_ID>
                            <xsl:value-of select="InvoiceOrAdjusmentID"/>
                        </wd:Supplier_Invoice_ID>
                        <wd:Submit>true</wd:Submit>
                        <wd:Company_Reference>
                            <wd:ID wd:type="Company_Reference_ID">
                                <xsl:value-of select="CompanyID"/>
                            </wd:ID>
                            <!-- mandatory -->
                        </wd:Company_Reference>
                        <wd:Currency_Reference>
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="Currency"/>
                            </wd:ID>
                            <!-- mandatory -->
                        </wd:Currency_Reference>
                        <wd:Supplier_Reference>
                            <wd:ID wd:type="Supplier_Reference_ID">
                                <xsl:value-of select="SupplierID"/>
                            </wd:ID>
                            <!-- mandatory -->
                        </wd:Supplier_Reference>
                        <wd:Invoice_Date>
                            <xsl:value-of select="InvoiceOrAdjusmentDate"/>
                        </wd:Invoice_Date>
                        <!-- mandatory -->
                        <wd:Suppliers_Invoice_Number>
                            <xsl:value-of select="SuppliersInvoiceNumber"/>
                        </wd:Suppliers_Invoice_Number>
                        <wd:Memo>
                            <xsl:value-of select="Memo"/>
                        </wd:Memo>
                        <wd:Payment_Terms_Reference>
                            <wd:ID wd:type="Payment_Terms_ID">
                                <xsl:value-of select="PaymentTerms"/>
                            </wd:ID>
                            <!-- mandatory -->
                        </wd:Payment_Terms_Reference>
                        <xsl:if test="Schedule != ''">
                            <wd:Prepayment_Release_Type_Reference>
                                <wd:ID wd:type="Prepayment_Release_Type_ID">SCHEDULE</wd:ID>
                            </wd:Prepayment_Release_Type_Reference>
                        </xsl:if>

                        <!-- Invoice Line(s) -->
                        <xsl:for-each select="InvoiceLines/InvoiceLine">
                            <wd:Invoice_Line_Replacement_Data>
                                <wd:Supplier_Invoice_Line_ID>
                                    <xsl:value-of select="InvoiceLineID"/>
                                </wd:Supplier_Invoice_Line_ID>
                                <wd:Line_Order>
                                    <xsl:value-of select="position()"/>
                                </wd:Line_Order>
                                <wd:Spend_Category_Reference>
                                    <wd:ID wd:type="Spend_Category_ID">
                                        <xsl:value-of select="SpendCategory"/>
                                    </wd:ID>
                                </wd:Spend_Category_Reference>
                                <wd:Tax_Applicability_Reference>
                                    <wd:ID wd:type="Tax_Applicability_ID">
                                        <xsl:value-of select="TaxApplicability"/>
                                    </wd:ID>
                                </wd:Tax_Applicability_Reference>
                                <wd:Tax_Code_Reference>
                                    <wd:ID wd:type="Tax_Code_ID">
                                        <xsl:value-of select="TaxCode"/>
                                    </wd:ID>
                                </wd:Tax_Code_Reference>
                                <wd:Quantity>
                                    <xsl:value-of select="Quantity"/>
                                </wd:Quantity>
                                <wd:Unit_of_Measure_Reference>
                                    <wd:ID wd:type="UN_CEFACT_Common_Code_ID">
                                        <xsl:value-of select="UnitOfMeasure"/>
                                    </wd:ID>
                                </wd:Unit_of_Measure_Reference>
                                <wd:Unit_Cost>
                                    <xsl:value-of select="UnitCost"/>
                                </wd:Unit_Cost>
                                <wd:Extended_Amount>
                                    <xsl:value-of select="UnitCost * Quantity"/>
                                </wd:Extended_Amount>
                                <wd:Prepaid>
                                    <xsl:value-of
                                        select="translate(Prepaid, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz')"
                                    />
                                </wd:Prepaid>
                                <wd:Memo>
                                    <xsl:value-of select="Line_Memo"/>
                                </wd:Memo>
                                <wd:Worktags_Reference>
                                    <wd:ID wd:type="Cost_Center_Reference_ID">
                                        <xsl:value-of select="CostCenter"/>
                                    </wd:ID>
                                </wd:Worktags_Reference>
                                <wd:Worktags_Reference>
                                    <wd:ID wd:type="Custom_Worktag_3_ID">
                                        <xsl:value-of select="CashFlowTag"/>
                                    </wd:ID>
                                </wd:Worktags_Reference>
                                <!-- Invoice Line Split(S) -->
                                <xsl:if test="Split != ''">
                                    <xsl:for-each select="Split">
                                        <wd:Supplier_Invoice_Split_Line_Data>
                                            <wd:Supplier_Invoice_Line_Split_ID>
                                                <xsl:value-of select="SplitID"/>
                                            </wd:Supplier_Invoice_Line_Split_ID>
                                            <wd:Quantity>0</wd:Quantity>
                                            <wd:Extended_Amount>
                                                <xsl:value-of select="SplitAmount"/>
                                            </wd:Extended_Amount>
                                            <wd:Worktag_Reference>
                                                <wd:ID wd:type="Custom_Worktag_3_ID">
                                                  <xsl:value-of select="CashFlowTag"/>
                                                </wd:ID>
                                            </wd:Worktag_Reference>
                                            <wd:Worktag_Reference>
                                                <wd:ID wd:type="Cost_Center_Reference_ID">
                                                  <xsl:value-of select="CostCenter"/>
                                                </wd:ID>
                                            </wd:Worktag_Reference>
                                        </wd:Supplier_Invoice_Split_Line_Data>
                                    </xsl:for-each>
                                </xsl:if>
                            </wd:Invoice_Line_Replacement_Data>

                            <!-- Supplier Invoice Prepaid Amortization Schedule -->
                            <xsl:variable name="NumberOfInstallments" select="NumberOfInstallments"/>
                            <xsl:variable name="From_Date" select="From_Date"/>
                            <xsl:variable name="InvoiceLineID" select="InvoiceLineID"/>
                            <xsl:variable name="Frequency" select="Frequency"/>
                            <xsl:choose>
                                <xsl:when test="Split != ''"><!-- splitted line cannot have amortization schedule --></xsl:when>
                                <xsl:otherwise>
                                    <xsl:if
                                        test="(translate(Prepaid, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = 'true')">
                                        <wd:Supplier_Invoice_Prepaid_Amortization_Schedule>
                                            <wd:Frequency_Reference>
                                                <wd:ID wd:type="Frequency_Behavior_ID">
                                                    <xsl:value-of select="$Frequency"/>
                                                </wd:ID>
                                            </wd:Frequency_Reference>
                                            <wd:Number_of_Installments>
                                                <xsl:value-of select="$NumberOfInstallments"/>
                                            </wd:Number_of_Installments>
                                            <wd:From_Date>
                                                <xsl:value-of select="$From_Date"/>
                                            </wd:From_Date>
                                            <wd:Prepaid_Supplier_Invoice_Lines>
                                                <wd:Supplier_Invoice_Line_ID>
                                                  <xsl:value-of select="$InvoiceLineID"/>
                                                </wd:Supplier_Invoice_Line_ID>
                                            </wd:Prepaid_Supplier_Invoice_Lines>
                                        </wd:Supplier_Invoice_Prepaid_Amortization_Schedule>
                                    </xsl:if>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>

                        <!-- Attachment Data -->
                        <xsl:if test="Attachment != ''">
                            <wd:Attachment_Data wd:Compressed="true">
                                <xsl:attribute name="wd:Content_Type">
                                    <xsl:value-of select="Attachment/ContentType"/>
                                </xsl:attribute>
                                <xsl:attribute name="wd:Filename">
                                    <xsl:value-of select="Attachment/Filename"/>
                                </xsl:attribute>
                                <xsl:attribute name="wd:Encoding">
                                    <xsl:value-of select="Attachment/Encoding"/>
                                </xsl:attribute>
                                <wd:File_Content>
                                    <xsl:value-of select="Attachment/FileContent"/>
                                </wd:File_Content>
                                <wd:Comment>
                                    <xsl:value-of select="Attachment/Comment"/>
                                </wd:Comment>
                            </wd:Attachment_Data>
                        </xsl:if>
                        
                        <!-- Withholding Tax Code Data -->
                        <xsl:if test="WithholdingTaxOverrides != ''">
                            <xsl:for-each select="WithholdingTaxOverrides/WithholdingTaxOverride">
                        <wd:Withholding_Tax_Code_Data>
                            <wd:Withholding_Tax_Code_Reference>                        
                                <wd:ID wd:type="Withholding_Tax_Code_ID"><xsl:value-of select="WithholdingTaxCode"/></wd:ID>
                            </wd:Withholding_Tax_Code_Reference>
                            <!-- écrasement du montant de la Tax Withholding pour le Total de toutes les lignes ayant le même Tax Code -->
                            <wd:Withholding_Tax_Amount><xsl:value-of select="Amount"/></wd:Withholding_Tax_Amount>
                            <xsl:for-each select="Decompositions/Decomposition">
                            <wd:Withholding_Tax_Rate_Data>
                                <wd:Tax_Rate_Reference>
                                    <wd:ID wd:type="Withholding_Tax_Rate_ID"><xsl:value-of select="TaxRate"/></wd:ID>
                                </wd:Tax_Rate_Reference>
                                <!-- écrasement du montant de la Tax Withholding par Tax Rate (un Tax Code peut être composé de plusieurs Tax Rates) -->
                                <wd:Tax_Amount><xsl:value-of select="Amount"/></wd:Tax_Amount>
                            </wd:Withholding_Tax_Rate_Data>
                            </xsl:for-each>
                        </wd:Withholding_Tax_Code_Data>
                            </xsl:for-each>
                        </xsl:if>

                    </wd:Supplier_Invoice_Data>
                </wd:Submit_Supplier_Invoice_Request>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>

</xsl:stylesheet>

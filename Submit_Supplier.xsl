<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    
    <!--This line makes the output easier to read. However, it's best practice to remove this line or change it to indent="no" after finalizing your code-->
    <xsl:output indent="yes" method="xml"/>
    
    <xsl:template match="Supplier">
        
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:bsvc="urn:com.workday/bsvc">
            <soapenv:Header>
                <bsvc:Workday_Common_Header>
                    <bsvc:Include_Reference_Descriptors_In_Response>1</bsvc:Include_Reference_Descriptors_In_Response>
                </bsvc:Workday_Common_Header>
            </soapenv:Header>
            <soapenv:Body>
                <wd:Submit_Supplier_Request xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="false" wd:version="v42.1">
                    <wd:Business_Process_Parameters>
                        <wd:Auto_Complete>true</wd:Auto_Complete>
                    </wd:Business_Process_Parameters>
                    <wd:Supplier_Data>
                        <wd:Supplier_Reference_ID><xsl:value-of select="Supplier_ID"/></wd:Supplier_Reference_ID>            
                        <wd:Supplier_Name><xsl:value-of select="Supplier_Name"/></wd:Supplier_Name>            
                        <wd:Submit>true</wd:Submit>
                        
                        <!-- Tax IDs -->
                        <wd:Tax_ID_Widget_Data bsvc:Replace_All="true">
                            <xsl:for-each select="Tax_IDs/Tax_ID">
                                <wd:Tax_ID_Data wd:Delete="false">
                                    <wd:Tax_ID_Text><xsl:value-of select="Tax_ID_Text"/></wd:Tax_ID_Text>
                                    <wd:Tax_ID_Type_Reference>
                                        <wd:ID wd:type="Tax_ID_Type"><xsl:value-of select="Tax_ID_Type"/></wd:ID>
                                    </wd:Tax_ID_Type_Reference>
                                    <wd:Transaction_Tax_ID>false</wd:Transaction_Tax_ID>
                                    <wd:Primary_Tax_ID>false</wd:Primary_Tax_ID>
                                </wd:Tax_ID_Data>
                            </xsl:for-each>
                        </wd:Tax_ID_Widget_Data>
                        
                        <!-- Supplier Category -->
                        <wd:Supplier_Category_Reference>
                            <wd:ID wd:type="Supplier_Category_ID"><xsl:value-of select="Supplier_Category"/></wd:ID>
                        </wd:Supplier_Category_Reference>
                        
                        <!-- Tax Authority (Optional)-->
                        <xsl:if test="Tax_Authority != ''">
                            <wd:Tax_Authority_Form_Type_Reference>
                                <bsvc:ID bsvc:type="Tax_Authority_Form_Type"><xsl:value-of select="Tax_Authority"/></bsvc:ID> <!-- 1099_MISC or DAS2 or 1042-S or TDS -->
                            </wd:Tax_Authority_Form_Type_Reference>
                        </xsl:if>
                        
                        <!-- Payment Terms (Optional) -->
                        <xsl:if test="Payment_Terms != ''">
                            <wd:Payment_Terms_Reference>
                                <wd:ID wd:type="Payment_Terms_ID"><xsl:value-of select="Payment_Terms"/></wd:ID>
                            </wd:Payment_Terms_Reference>
                        </xsl:if>
                        
                        <!-- Payment Types -->
                        <xsl:for-each select="Payment_Types_Accepted/Payment_Type_ID">
                            <wd:Payment_Types_Accepted_Reference>
                                <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="."/></wd:ID>
                            </wd:Payment_Types_Accepted_Reference>
                        </xsl:for-each>
                        
                        <!-- Default Payment Type-->
                        <wd:Default_Payment_Type_Reference>
                            <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="Default_Payment_Type/Payment_Type_ID"/></wd:ID>
                        </wd:Default_Payment_Type_Reference>
                        
                        <!-- Emails -->
                        <wd:Business_Entity_Data>					
                            <wd:Business_Entity_Name><xsl:value-of select="Supplier_Name"/></wd:Business_Entity_Name> <!-- must be the same as the Supplier_Name -->	 												
                            <bsvc:Contact_Data>
                                <xsl:for-each select="Emails/Email">
                                    <bsvc:Email_Address_Data bsvc:Delete="false" bsvc:Do_Not_Replace_All="false">
                                        <bsvc:Email_Address><xsl:value-of select="."/></bsvc:Email_Address>
                                        <bsvc:Usage_Data>
                                            <bsvc:Type_Data><!-- bsvc:Primary="true" -->
                                                <bsvc:Type_Reference>
                                                    <wd:ID wd:type="Communication_Usage_Type_ID">BUSINESS</wd:ID>
                                                </bsvc:Type_Reference>
                                            </bsvc:Type_Data>
                                            <bsvc:Use_For_Reference>
                                                <wd:ID wd:type="Communication_Usage_Behavior_ID">BILLING</wd:ID>
                                            </bsvc:Use_For_Reference>
                                        </bsvc:Usage_Data>
                                    </bsvc:Email_Address_Data>
                                </xsl:for-each>
                            </bsvc:Contact_Data>
                        </wd:Business_Entity_Data>
                        
                        <!-- Bank Account -->
                        <wd:Settlement_Account_Widget_Data wd:Replace_All="true"> 
                            <xsl:for-each select="Bank_Accounts/Bank_Account">
                                <wd:Settlement_Account_Data wd:Delete="false">                  
                                    <wd:Country_Reference>
                                        <wd:ID wd:type="ISO_3166-1_Alpha-2_Code"><xsl:value-of select="Country_ISOCode2"/></wd:ID>
                                    </wd:Country_Reference>
                                    <wd:Bank_Account_Nickname><xsl:value-of select="Account_Nickname"/></wd:Bank_Account_Nickname>
                                    <wd:Bank_Account_Type_Reference>
                                        <wd:ID wd:type="Bank_Account_Type_Code">SA</wd:ID> <!-- Hardcode -->
                                    </wd:Bank_Account_Type_Reference>
                                    <wd:Bank_Name><xsl:value-of select="Bank_Name"/></wd:Bank_Name>
                                    <wd:Bank_Account_Number><xsl:value-of select="Bank_Account_Number"/></wd:Bank_Account_Number>
                                    <wd:IBAN><xsl:value-of select="IBAN"/></wd:IBAN>
                                    <wd:SWIFT_Bank_Identification_Code><xsl:value-of select="BIC"/></wd:SWIFT_Bank_Identification_Code>
                                    <xsl:for-each select="Payment_Types/Payment_Type_ID">
                                        <wd:Payment_Types_Reference>
                                            <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="."/></wd:ID>
                                        </wd:Payment_Types_Reference>
                                    </xsl:for-each>           
                                    <bsvc:Inactive>false</bsvc:Inactive>
                                </wd:Settlement_Account_Data> 
                            </xsl:for-each>
                        </wd:Settlement_Account_Widget_Data>
                        
                        <!-- Supplier Status Data -->
                        <bsvc:Supplier_Status_Data>
                            <bsvc:Status_Reference>
                                <bsvc:ID bsvc:type="Business_Entity_Status_Value_ID"><xsl:value-of select="Supplier_Status"/></bsvc:ID>
                            </bsvc:Status_Reference>					
                        </bsvc:Supplier_Status_Data>
                        
                        <!-- Related Worktag -->
                        <!-- <wd:Related_Worktag_Data wd:Replace_All="true">
                            <wd:Related_Worktags_by_Type_Data>
                                <wd:Worktag_Type_Reference>
                                    <wd:ID wd:type="Worktag_Type_ID">CUSTOM_WORKTAG_12</wd:ID>
                                </wd:Worktag_Type_Reference>						
                            </wd:Related_Worktags_by_Type_Data>
                            
                            <wd:Related_Worktags_by_Type_Data>
                                <wd:Worktag_Type_Reference>
                                    <wd:ID wd:type="Worktag_Type_ID">COST_CENTER</wd:ID>
                                </wd:Worktag_Type_Reference>
                                <wd:Default_Worktag_Data wd:Delete_Default_Value="false">
                                    <wd:Default_Worktag_Reference>
                                        <wd:ID wd:type="Cost_Center_Reference_ID">10000</wd:ID>
                                    </wd:Default_Worktag_Reference>
                                </wd:Default_Worktag_Data>
                            </wd:Related_Worktags_by_Type_Data>
                        </wd:Related_Worktag_Data> -->
                        
                        <!-- <wd:Validation_Error>
                            <wd:Message>Worktag Type: Custom Worktag 12  is not allowed for Taggable Type: Supplier</wd:Message>
                            <wd:Detail_Message>Parm Related Worktags by Worktag Type Data Restricted by Related Worktags by Worktag Type Data-Worktag Type: [AWT]  is not allowed for Taggable Type: [TT]- on Related Worktags by Worktag Type Data</wd:Detail_Message>
                            <wd:Xpath>/wd:Submit_Supplier_Request[1]/wd:Supplier_Data[1]/wd:Related_Worktag_Data[1]/wd:Related_Worktags_by_Type_Data[1]</wd:Xpath>
                        </wd:Validation_Error>
                        <wd:Validation_Error>
                            <wd:Message>Worktag Type: Cost Center  is not allowed for Taggable Type: Supplier</wd:Message>
                            <wd:Detail_Message>Parm Related Worktags by Worktag Type Data Restricted by Related Worktags by Worktag Type Data-Worktag Type: [AWT]  is not allowed for Taggable Type: [TT]- on Related Worktags by Worktag Type Data</wd:Detail_Message>
                            <wd:Xpath>/wd:Submit_Supplier_Request[1]/wd:Supplier_Data[1]/wd:Related_Worktag_Data[1]/wd:Related_Worktags_by_Type_Data[2]</wd:Xpath>
                        </wd:Validation_Error> -->
                        
                    </wd:Supplier_Data>
                </wd:Submit_Supplier_Request>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>
</xsl:stylesheet>
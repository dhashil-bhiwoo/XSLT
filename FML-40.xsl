<?xml version='1.0'?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday.report/FEC" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
    xmlns:xtt="urn:com.workday/xtt">
    
    <!--XTT Requires an input of well formed XML. Therefore, our XSLT must output XML and the XTT will handle the final transformation to text.-->
    <xsl:output method="xml" encoding="utf-8"/>
    <!-- <xsl:decimal-format name="euro" decimal-separator=","/> -->
    
    <xsl:template match="/wd:Report_Data">
        <File xtt:separator="&#xd;&#xa;" xtt:align="left" xtt:severity="warning">
            <!-- <xtt:class xtt:name="DTFormatDates" xtt:dateFormat="dd/MM/yyyy"/> -->
            <xtt:class xtt:name="DTFormatCurrency" xtt:numberFormat="#.00" xtt:decimalSeparator="," xtt:groupingSeparator=" "/>
            <Header xtt:separator="&#x9;">
                <HeaderItem1>JournalCode</HeaderItem1>
                <HeaderItem2>JournalLib</HeaderItem2>
                <HeaderItem3>EcritureNum</HeaderItem3>
                <HeaderItem4>EcritureDate</HeaderItem4>
                <HeaderItem5>CompteNum</HeaderItem5>
                <HeaderItem6>CompteLib</HeaderItem6>
                <HeaderItem7>CompAuxNum</HeaderItem7>
                <HeaderItem8>CompAuxLib</HeaderItem8>
                <HeaderItem9>PieceRef</HeaderItem9>
                <HeaderItem10>PieceDate</HeaderItem10>
                <HeaderItem11>EcritureLib</HeaderItem11>
                <HeaderItem12>Debit</HeaderItem12>
                <HeaderItem13>Credit</HeaderItem13>
                <HeaderItem14>EcritureLet</HeaderItem14>
                <HeaderItem15>DateLet</HeaderItem15>
                <HeaderItem16>ValidDate</HeaderItem16>
                <HeaderItem17>Montantdevise</HeaderItem17>
                <HeaderItem18>Idevise</HeaderItem18>
            </Header>
            <xsl:apply-templates select="wd:Report_Entry"/>
        </File>
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry" >
        <Record xtt:separator="&#x9;">
            <JournalCode>
                <xsl:value-of select="wd:Journal_group/wd:JournalCode"/>
            </JournalCode>
            <JournalLib>
                <xsl:value-of select="wd:Journal_group/wd:JournalLib"/>
            </JournalLib>
            <EcritureNum>
                <xsl:value-of select="wd:EcritureNum"/>
            </EcritureNum>
            <EcritureDate>
                <xsl:value-of select="wd:EcritureDate"/>
            </EcritureDate>
            <CompteNum>
                <xsl:value-of select="wd:CompteNum"/>
            </CompteNum>
            <CompteLib>
                <xsl:value-of select="wd:CompteLib"/>
            </CompteLib>
            <CompAuxNum>
                <xsl:value-of select="wd:CompAuxNum"/>
            </CompAuxNum>
            <CompAuxLib>
                <xsl:value-of select="replace(replace(wd:CompAuxLib/@wd:Descriptor,'&#x9;','_'), '&#xA;', '_')"/>
            </CompAuxLib>
            <PieceRef>
                <xsl:value-of select="replace(replace(wd:PieceRef,'&#x9;','_'), '&#xA;', '_')"/>
            </PieceRef>
            <PieceDate>
                <xsl:value-of select="wd:PieceDate"/>
            </PieceDate>
            <EcritureLib>
                <xsl:value-of select="replace(replace(wd:EcritureLib,'&#x9;','_'), '&#xA;', '_')"/>
            </EcritureLib>
            
            <xsl:choose>
                <xsl:when test="wd:Debit != 0">
                    <Debit xtt:class="DTFormatCurrency">
                        <xsl:value-of select="wd:Debit"/>
                    </Debit>
                </xsl:when>
                <xsl:otherwise>
                    <Debit>
                        <xsl:value-of select="wd:Debit"/>
                    </Debit>
                </xsl:otherwise>
            </xsl:choose>
            
            <xsl:choose>
                <xsl:when test="wd:Credit != 0">
                    <Credit xtt:class="DTFormatCurrency">
                        <xsl:value-of select="wd:Credit"/>
                    </Credit>
                </xsl:when>
                <xsl:otherwise>
                    <Credit>
                        <xsl:value-of select="wd:Credit"/>
                    </Credit>
                </xsl:otherwise>
            </xsl:choose>
            
            <!-- <Debit xtt:class="DTFormatCurrency">
                <xsl:value-of select="wd:Debit"/>
            </Debit>
            <Credit xtt:class="DTFormatCurrency">
                <xsl:value-of select="wd:Credit"/>
            </Credit> -->
            <EcritureLet>
                <xsl:value-of select="wd:EcritureLet/@wd:Descriptor"/>
            </EcritureLet>
            <DateLet>
                <xsl:value-of select="wd:DateLet"/>
            </DateLet>
            <ValidDate>
                <xsl:value-of select="wd:ValidDate"/>
            </ValidDate>
            <Montantdevise>
                <xsl:value-of select="wd:Montantdevise"/>
            </Montantdevise>
            <Idevise>
                <xsl:value-of select="wd:Idevise"/>
            </Idevise>
        </Record>
    </xsl:template>
    
</xsl:stylesheet>
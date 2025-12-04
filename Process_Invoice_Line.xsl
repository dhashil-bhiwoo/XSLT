<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="invoice_line">
        <invoice_line>
            <xsl:variable name="v_unit_of_measure" select="upper-case(unit_of_measure)"></xsl:variable>
            <xsl:variable name="v_unit_of_measure_mapped" select="is:integrationMapReverseLookup('Unit_Of_Measure_Map', $v_unit_of_measure)"/>
            
            <spend_category_id><xsl:value-of select="spend_category_id"/></spend_category_id>
            <spend_category_number><xsl:value-of select="spend_category_number"/></spend_category_number>
            <quantity><xsl:value-of select="quantity"/></quantity>
            <unit_cost><xsl:value-of select="unit_cost"/></unit_cost>
            <calc_extended_amount><xsl:value-of select="format-number(quantity*unit_cost,'##.00')"/></calc_extended_amount>
            <unit_of_measure><xsl:value-of select="$v_unit_of_measure_mapped"/></unit_of_measure>
            <amount_to_invoice_without_Tax><xsl:value-of select="amount_to_invoice_without_Tax"/></amount_to_invoice_without_Tax>
            <fta_id><xsl:value-of select="FTA_ID"/></fta_id>
            <fta_value><xsl:value-of select="FTA_value"/></fta_value>
            <calendrier_fournisseur_id><xsl:value-of select="Calendrier_fournisseur_ID"/></calendrier_fournisseur_id>
            <calendrier_fournisseur_value><xsl:value-of select="Calendrier_fournisseur_value"/></calendrier_fournisseur_value>
            <puissance_souscrite_id><xsl:value-of select="Puissance_souscrite_ID"/></puissance_souscrite_id>
            <puissance_souscrite_value><xsl:value-of select="Puissance_souscrite_value"/></puissance_souscrite_value>
        </invoice_line>
    </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="invoice">
        <invoice>
            <supplier_id><xsl:value-of select="supplier_id"/></supplier_id>
            <supplier_name><xsl:value-of select="supplier_name"/></supplier_name>
            <supplier_reference_number><xsl:value-of select="supplier_reference_number"/></supplier_reference_number>
            <invoice_date><xsl:value-of select="invoice_date"/></invoice_date>
            <due_date><xsl:value-of select="due_date"/></due_date>	       
            <invoice_lines_no><xsl:value-of select="count(invoice_line)"/></invoice_lines_no>
            
            <xsl:for-each select="invoice_line">
             <invoice_line>                                 
                 <!--<pdl_id><xsl:value-of select="../../@id"/></pdl_id>-->                 
                 <spend_category_id><xsl:value-of select="spend_category_id"/></spend_category_id>
                 <!--  <spend_category_number><xsl:value-of select="spend_category_number"/></spend_category_number>-->
                 <quantity><xsl:value-of select="quantity"/></quantity>
                 <unit_cost><xsl:value-of select="unit_cost"/></unit_cost>                              
                 <amount_to_invoice_without_Tax><xsl:value-of select="amount_to_invoice_without_tax"/></amount_to_invoice_without_Tax>
                 <fta_id><xsl:value-of select="FTA_ID"/></fta_id>
                 <fta_value><xsl:value-of select="FTA_value"/></fta_value>
                 <calendrier_fournisseur_id><xsl:value-of select="Calendrier_fournisseur_ID"/></calendrier_fournisseur_id>
                 <calendrier_fournisseur_value><xsl:value-of select="Calendrier_fournisseur_value"/></calendrier_fournisseur_value>
                 <puissance_souscrite_id><xsl:value-of select="Puissance_souscrite_ID"/></puissance_souscrite_id>
                 <puissance_souscrite_value><xsl:value-of select="Puissance_souscrite_value"/></puissance_souscrite_value>
             </invoice_line>
                
            </xsl:for-each>
        </invoice>
    </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="xml" indent="yes"/>

  <!-- Root -->
  <xsl:template match="/PurchaseOrder">
    <EnrichedPO>
      <Id><xsl:value-of select="OrderId"/></Id>
      <Customer><xsl:value-of select="CustomerId"/></Customer>
      <Date><xsl:value-of select="OrderDate"/></Date>
      <Lines>
        <xsl:for-each select="Items/Item">
          <Line>
            <SKU><xsl:value-of select="Sku"/></SKU>
            <Quantity><xsl:value-of select="Qty"/></Quantity>
            <UnitPrice><xsl:value-of select="UnitPrice"/></UnitPrice>
            <LineTotal>
              <xsl:value-of select="Qty * UnitPrice"/>
            </LineTotal>
          </Line>
        </xsl:for-each>
      </Lines>
      <!-- intentionally omit Notes -->
    </EnrichedPO>
  </xsl:template>

</xsl:stylesheet>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:sm="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="text"/>
  <xsl:template match="/">
    <xsl:value-of select="/sm:urlset/sm:url/sm:loc"/>
  </xsl:template>
</xsl:stylesheet>

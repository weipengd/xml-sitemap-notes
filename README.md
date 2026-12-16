# Extract every URL from an XML sitemap with XPath and XSLT 1.0

If XPath returns zero rows, inspect the root element. Standard sitemaps declare a default namespace. Bind it to `sm` in your stylesheet and use that prefix on each element.

| Root | XPath | What each result means |
| --- | --- | --- |
| urlset | `/sm:urlset/sm:url/sm:loc` | One page URL |
| sitemapindex | `/sm:sitemapindex/sm:sitemap/sm:loc` | One child sitemap to open separately |

## Try it locally

Run this from the cloned repository with xsltproc installed.

```sh
xsltproc --nonet extract-all.xsl sitemap-example.xml
```

Expected output is `https://example.org/guide`. Add a second url element with a different loc. Compare [the single-value example](extract.xsl) with [the loop](extract-all.xsl). In XSLT 1.0, value-of on a node set prints only the first value. The loop prints one URL per line and never requests the linked pages.

[Read the troubleshooting walkthrough](https://weipengd.github.io/xml-sitemap-notes/) or [test XPath in XML Restore](https://xml.formqivo.com/xpath-tester/?utm_source=github&utm_medium=referral&utm_campaign=sitemap_readme). We publish XML Restore and maintain these examples.

## Does Chrome show raw XML instead of the styled sitemap?

If this example works in `xsltproc` but Chrome shows raw XML, check the stylesheet link and browser support before changing your XPath. If the page instead reports `XSLTProcessor is not defined`, see the [Chrome troubleshooting guide](https://xml.formqivo.com/xsltprocessor-not-defined/?utm_source=github&utm_medium=referral&utm_campaign=sitemap_readme&utm_content=processor_error) for separate steps for site visitors and app maintainers.

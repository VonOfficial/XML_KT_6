<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:key name="teacherKey" match="course" use="teacher"/>
    <xsl:key name="topicKey" match="topic" use="."/>

    <xsl:template match="/">
        <html>
            <body>
                <h1>Наши курсы</h1>

                <h3>Курсы, которые читает Борисов И.О.</h3>
                <ul>
                    <xsl:for-each select="key('teacherKey', 'Борисов И.О.')">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы, которые используют XML</h3>
                <ul>
                    <xsl:for-each select="key('topicKey', 'XML')/../..">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы Борисова с темой XSLT</h3>
                <ul>
                    <xsl:for-each select="key('teacherKey', 'Борисов И.О.')[topics/topic='XSLT']">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
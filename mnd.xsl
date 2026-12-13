<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
 
    <xsl:template match="/">
        <html>
            <head>
                <title>Rapport des mandats</title>
            </head>
            <body>
                <h2>Rapport des mandats</h2>
                <table border="1" cellpadding="6" style="border-collapse:collapse">
                    <tr>
                        <th>Numéro</th>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>État</th>
                        <th>Expéditeur</th>
                        <th>Destinataire</th>
                    </tr>
                    <xsl:apply-templates select="rapport/mandat"/>
                </table>
                <h3>Totaux</h3>
                <table border="1" cellpadding="6" style="border-collapse:collapse">
                    <tr>
                        <th>État</th>
                        <th>Nombre de mandats</th>
                        <th>Montant total</th>
                    </tr>
                    <tr>
                        <td>reçu</td>
                        <td><xsl:value-of select="count(rapport/mandat[@etat='reçu'])"/></td>
                        <td><xsl:value-of select="sum(rapport/mandat[@etat='reçu']/@montant)"/></td>
                    </tr>
                    <tr>
                        <td>non reçu</td>
                        <td><xsl:value-of select="count(rapport/mandat[@etat='non reçu'])"/></td>
                        <td><xsl:value-of select="sum(rapport/mandat[@etat='non reçu']/@montant)"/></td>
                    </tr>
                    <tr>
                        <th>Total</th>
                        <th><xsl:value-of select="count(rapport/mandat)"/></th>
                        <th><xsl:value-of select="sum(rapport/mandat/@montant)"/></th>
                    </tr>
                </table>
            </body>
        </html>
    </xsl:template>
   
    <xsl:template match="mandat">
        <tr>
            <td><xsl:value-of select="@num"/></td>
            <td><xsl:value-of select="@date"/></td>
            <td><xsl:value-of select="@montant"/></td>
            <td><xsl:value-of select="@etat"/></td>
            <td><xsl:apply-templates select="expediteur"/></td>
            <td><xsl:apply-templates select="destinataire"/></td>
        </tr>
    </xsl:template>
 
    <xsl:template match="expediteur | destinataire">
        <xsl:value-of select="concat(@prenom, ' ', @nom)"/>
        <br/>
        <xsl:value-of select="concat('CIN : ', @cin, ' - ', @ville)"/>
    </xsl:template>
    
</xsl:stylesheet>
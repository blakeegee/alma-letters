<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!-- Spacing between paragraphs -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Spacing after each item in the returned list -->
	<xsl:variable name="itemStyle">margin:0 0 15px 0;</xsl:variable>
	<!-- Each field line inside an item (no gap between lines) -->
	<xsl:variable name="fieldStyle">margin:0;</xsl:variable>
	<xsl:template match="/">
		<html>
			<head>
				<xsl:call-template name="generalStyle"/>
			</head>
			<body>
				<xsl:attribute name="style">
					<xsl:call-template name="bodyStyleCss"/>
					<!-- style.xsl -->
				</xsl:attribute>
				<xsl:call-template name="head"/>
				<!-- header.xsl -->
				<xsl:call-template name="senderReceiver"/>
				<!-- SenderReceiver.xsl -->
				<!--<xsl:call-template name="toWhomIsConcerned" />-->
				<!-- mailReason.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<p style="{$rowStyle}">@@inform_returned_items@@ <xsl:value-of select="notification_data/organization_unit/name"/>&#44;&#160;<xsl:value-of select="notification_data/circ_desk_name"/>. We have removed it from your account.</p>
						<p style="{$rowStyle}">
							<b>@@loans@@</b>
						</p>
						<xsl:for-each select="notification_data/items/item_loan">
							<div style="{$itemStyle}">
								<xsl:if test="normalize-space(title)">
									<p style="{$fieldStyle}">
										<strong>@@title@@: </strong>
										<xsl:value-of select="title"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(description)">
									<p style="{$fieldStyle}">
										<strong>@@description@@: </strong>
										<xsl:value-of select="description"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(author)">
									<p style="{$fieldStyle}">
										<strong>@@author@@: </strong>
										<xsl:value-of select="author"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(new_due_date_str)">
									<p style="{$fieldStyle}">
										<strong>@@due_date@@: </strong>
										<xsl:value-of select="new_due_date_str"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(return_date_str)">
									<p style="{$fieldStyle}">
										<strong>@@return_date@@: </strong>
										<xsl:value-of select="return_date_str"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(fine)">
									<p style="{$fieldStyle}">
										<strong>@@fine@@: </strong>
										<xsl:value-of select="fine"/>
									</p>
								</xsl:if>
								<xsl:if test="normalize-space(library_name)">
									<p style="{$fieldStyle}">
										<strong>@@library@@: </strong>
										<xsl:value-of select="library_name"/>
									</p>
								</xsl:if>
							</div>
						</xsl:for-each>
						<br/>
					</div>
				</div>
				<!-- footer.xsl -->
				<xsl:call-template name="lastFooter"/>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

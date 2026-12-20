<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!-- Spacing between paragraphs (replaces the old table's cellpadding="5") -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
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
				<xsl:call-template name="toWhomIsConcerned"/>
				<!-- mailReason.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<p style="{$rowStyle}">@@following_item_requested_on@@ <xsl:value-of select="notification_data/request/create_date"/>, @@can_picked_at@@ :</p>
						<p style="{$rowStyle}">
							<strong>
								<xsl:value-of select="notification_data/request/assigned_unit_name"/>
								<br/>@@circulation_desk@@</strong>
						</p>
						<xsl:if test="notification_data/request/work_flow_entity/expiration_date">
							<p style="{$rowStyle}">@@note_item_held_until@@ <xsl:value-of select="notification_data/request/work_flow_entity/expiration_date"/>.</p>
						</xsl:if>
						<!-- A div rather than a p, since recordTitle may output its own block elements -->
						<div style="{$rowStyle}">
							<xsl:call-template name="recordTitle"/>
							<!-- recordTitle.xsl -->
						</div>
					</div>
				</div>
				<br/>
				<!--<xsl:call-template name="contactUs" />-->
				<!-- footer.xsl; changed from Last Footer by Herbison, 3-14-14 -->
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

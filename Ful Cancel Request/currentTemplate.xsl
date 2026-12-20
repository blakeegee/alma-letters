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
						<p style="{$rowStyle}">
							@@we_cancel_y_req_of@@ <xsl:value-of select="notification_data/request/create_date"/> @@detailed_below@@ :</p>
						<!-- A div rather than a p, since recordTitle outputs its own divs -->
						<div style="{$rowStyle}">
							<xsl:call-template name="recordTitle"/>
							<!-- recordTitle.xsl -->
						</div>
						<xsl:if test="normalize-space(notification_data/request/note)">
							<p style="{$rowStyle}">
								<strong>@@request_note@@: </strong>
								<xsl:value-of select="notification_data/request/note"/>
							</p>
						</xsl:if>
						<xsl:if test="normalize-space(notification_data/request/status_note_display)">
							<p style="{$rowStyle}">
								<strong>@@reason_deleting_request@@: </strong>
								<xsl:value-of select="notification_data/request/status_note_display"/>
							</p>
						</xsl:if>
						<xsl:if test="normalize-space(notification_data/request/cancel_reason)">
							<p style="{$rowStyle}">
								<strong>@@request_cancellation_note@@: </strong>
								<xsl:value-of select="notification_data/request/cancel_reason"/>
							</p>
						</xsl:if>
						<xsl:if test="normalize-space(notification_data/phys_item_display/barcode)">
							<p style="{$rowStyle}">
								<strong>Barcode: </strong>
								<xsl:value-of select="notification_data/phys_item_display/barcode"/>
							</p>
						</xsl:if>
						<xsl:if test="normalize-space(notification_data/phys_item_display/call_number)">
							<p style="{$rowStyle}">
								<strong>Call Number: </strong>
								<xsl:value-of select="notification_data/phys_item_display/call_number"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/request/resource_sharing_request_id != ''">
							<p style="margin:20px 0 10px 0;">
								<strong>Request item through Interlibrary Loan (may take up to two weeks) using one of the following links:</strong>
							</p>
							<p style="{$rowStyle}">
								<a href="https://searchit.libraries.wsu.edu/discovery/blankIll?vid=01ALLIANCE_WSU:WSU">Pullman Library (includes Global, Everett, and Extension), Spokane, and Tri-Cities Patrons</a>
							</p>
							<p style="{$rowStyle}">
								<a href="https://searchit.libraries.wsu.edu/discovery/blankIll?vid=01ALLIANCE_WSU:WSUV">Vancouver Library Patrons</a>
							</p>
						</xsl:if>
						<br/>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

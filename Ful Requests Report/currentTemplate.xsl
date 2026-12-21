<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<!-- Spacing between paragraphs -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Spacing after each request in a list -->
	<xsl:variable name="itemStyle">margin:0 0 15px 0;</xsl:variable>
	<!-- Each field line inside a request (no gap between lines) -->
	<xsl:variable name="fieldStyle">margin:0;</xsl:variable>
	<!-- Section headings (h2 under the h1 letter name; sized like the old h3) -->
	<xsl:variable name="sectionStyle">font-size:1.17em; margin:20px 0 10px 0;</xsl:variable>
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
				<div class="messageArea">
					<div class="messageBody">

						<!-- Not active requests -->
						<xsl:if test="notification_data/non_active_requests/ful_request_interpated">
							<h2 style="{$sectionStyle}">@@not_active@@</h2>
							<p style="{$rowStyle}">@@not_active_description@@</p>
							<xsl:for-each select="notification_data/non_active_requests/ful_request_interpated">
								<div style="{$itemStyle}">
									<xsl:if test="normalize-space(request_type_display)">
										<p style="{$fieldStyle}"><strong>@@type@@: </strong><xsl:value-of select="request_type_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(title_display)">
										<p style="{$fieldStyle}"><strong>@@title@@: </strong><xsl:value-of select="title_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(author_display)">
										<p style="{$fieldStyle}"><strong>@@author@@: </strong><xsl:value-of select="author_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(place_in_queue)">
										<p style="{$fieldStyle}"><strong>@@place_in_queue@@: </strong><xsl:value-of select="place_in_queue"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(pickup_location_display)">
										<p style="{$fieldStyle}"><strong>@@pickup_location@@: </strong><xsl:value-of select="pickup_location_display"/></p>
									</xsl:if>
								</div>
							</xsl:for-each>
						</xsl:if>

						<!-- Requests in process -->
						<xsl:if test="notification_data/process_requests/ful_request_interpated">
							<h2 style="{$sectionStyle}">@@in_process@@</h2>
							<p style="{$rowStyle}">@@in_process_description@@</p>
							<xsl:for-each select="notification_data/process_requests/ful_request_interpated">
								<div style="{$itemStyle}">
									<xsl:if test="normalize-space(request_type_display)">
										<p style="{$fieldStyle}"><strong>@@type@@: </strong><xsl:value-of select="request_type_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(title_display)">
										<p style="{$fieldStyle}"><strong>@@title@@: </strong><xsl:value-of select="title_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(author_display)">
										<p style="{$fieldStyle}"><strong>@@author@@: </strong><xsl:value-of select="author_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(request_status_display)">
										<p style="{$fieldStyle}"><strong>@@status@@: </strong><xsl:value-of select="request_status_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(pickup_location_display)">
										<p style="{$fieldStyle}"><strong>@@pickup_location@@: </strong><xsl:value-of select="pickup_location_display"/></p>
									</xsl:if>
								</div>
							</xsl:for-each>
						</xsl:if>

						<!-- Requests on the hold shelf -->
						<xsl:if test="notification_data/hold_shelf_requests/ful_request_interpated">
							<h2 style="{$sectionStyle}">@@on_hold_shelf@@</h2>
							<p style="{$rowStyle}">@@on_hold_shelf_description@@</p>
							<xsl:for-each select="notification_data/hold_shelf_requests/ful_request_interpated">
								<div style="{$itemStyle}">
									<!--<p style="{$fieldStyle}"><strong>@@type@@: </strong><xsl:value-of select="request_type_display"/></p>-->
									<xsl:if test="normalize-space(title_display)">
										<p style="{$fieldStyle}"><strong>@@title@@: </strong><xsl:value-of select="title_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(author_display)">
										<p style="{$fieldStyle}"><strong>@@author@@: </strong><xsl:value-of select="author_display"/></p>
									</xsl:if>
									<!--<p style="{$fieldStyle}"><strong>@@status@@: </strong><xsl:value-of select="request_status_display"/></p>-->
									<xsl:if test="normalize-space(pickup_location_display)">
										<p style="{$fieldStyle}"><strong>@@pickup_location@@: </strong><xsl:value-of select="pickup_location_display"/></p>
									</xsl:if>
									<xsl:if test="normalize-space(work_flow_entity/expiration_date)">
										<p style="{$fieldStyle}"><strong>Items will be returned to the owning library on: </strong><xsl:value-of select="work_flow_entity/expiration_date"/></p>
									</xsl:if>
								</div>
							</xsl:for-each>
						</xsl:if>

					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

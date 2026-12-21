<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<xsl:variable name="conta1">0</xsl:variable>
	<xsl:variable name="stepType" select="/notification_data/request/work_flow_entity/step_type"/>
	<xsl:variable name="externalRequestId" select="/notification_data/external_request_id"/>
	<xsl:variable name="externalSystem" select="/notification_data/external_system"/>
	<xsl:variable name="isDeposit" select="/notification_data/request/deposit_indicator"/>
	<xsl:variable name="isDigitalDocDelivery" select="/notification_data/digital_document_delivery"/>
	<xsl:variable name="materialType" select="/notification_data/phys_item_display/material_type"/>
	<xsl:variable name="articleTitle" select="/notification_data/incoming_request/title"/>
	<xsl:variable name="chapterTitle" select="/notification_data/request_metadata/chapter_title"/>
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
				<div class="messageArea">
					<div class="messageBody">
						<p style="{$rowStyle}">@@your_request@@.</p>

						<xsl:if test="$isDeposit='true'">
							<p style="{$rowStyle}">@@material@@:</p>
							<p style="{$rowStyle}">
								<a>
									<xsl:attribute name="href">
										<xsl:value-of select="notification_data/item_url"/>
									</xsl:attribute>
									<xsl:value-of select="notification_data/phys_item_display/title"/>
								</a>
							</p>
						</xsl:if>

						<xsl:if test="$isDigitalDocDelivery='true' or $isDeposit='false'">
							<!-- DOCUMENT DELIVERY -->
							<p style="{$rowStyle}">@@material@@: <xsl:value-of select="notification_data/phys_item_display/title"/></p>
							<xsl:if test="normalize-space($articleTitle) and $materialType='Journal'">
								<p style="{$rowStyle}">Article Title: <xsl:value-of select="$articleTitle"/></p>
							</xsl:if>
							<xsl:if test="normalize-space($chapterTitle) and $materialType='Book'">
								<p style="{$rowStyle}">Chapter Title: <xsl:value-of select="$chapterTitle"/></p>
							</xsl:if>
							<xsl:if test="normalize-space($externalRequestId)">
								<!-- Show only the part after "//" (e.g. "2//01ALLIANCEWSU0318516" becomes "01ALLIANCEWSU0318516") -->
								<p style="{$rowStyle}">@@the_request_relates@@: <xsl:choose>
										<xsl:when test="contains($externalRequestId, '//')"><xsl:value-of select="substring-after($externalRequestId, '//')"/></xsl:when>
										<xsl:otherwise><xsl:value-of select="$externalRequestId"/></xsl:otherwise>
									</xsl:choose></p>
							</xsl:if>
							<xsl:if test="/notification_data/url_list[string]">
								<p style="{$rowStyle}">@@attached_are_the_urls@@:</p>
								<xsl:for-each select="/notification_data/attachments_list/attachments">
									<xsl:if test="url">
										<p style="{$rowStyle}">
											<a>
												<xsl:attribute name="href">
													<xsl:value-of select="url"/>
												</xsl:attribute>
												<xsl:value-of select="url"/>
											</a>
										</p>
									</xsl:if>
								</xsl:for-each>
							</xsl:if>
						</xsl:if>

						<p style="margin:20px 0 10px 0;">Note: please save the attached scan and/or email for your records.</p>
						<p style="margin:20px 0 10px 0;">@@department@@</p>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

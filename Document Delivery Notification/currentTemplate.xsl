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
	<xsl:variable name="fileUploaded" select="/notification_data/file_uploaded"/>
	<!-- Do not remove Exlibris work around created varible to alter current SAML delivery page -->
	<xsl:variable name="SAML_URL">
		<xsl:value-of select="notification_data/download_url_saml"/>
	</xsl:variable>
	<xsl:variable name="DOCID">
		<xsl:value-of select='substring-after($SAML_URL,"digitalDoc=")'/>
	</xsl:variable>
	<xsl:variable name="GOOD_SAML_URL">
		<!-- <xsl:value-of select='concat("https://alliance-wsu.alma.exlibrisgroup.com/services/login?auth=SAML&amp;idpCode=SAML_OKTA_PRIMOVE&amp;digitalDoc=",$DOCID)'/> -->
		<xsl:value-of select='concat("https://searchit.libraries.wsu.edu/services/login?auth=SAML&amp;idpCode=SAML_OKTA_PRIMOVE&amp;institution=01ALLIANCE_WSU&amp;digitalDoc=",$DOCID)'/>
	</xsl:variable>
	<!-- GOOD_SAML_URL select ends -->
	<!-- Spacing between paragraphs (same as the other letters) -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<xsl:template match="/">
		<html>
			<xsl:if test="notification_data/languages/string">
				<xsl:attribute name="lang">
					<xsl:value-of select="notification_data/languages/string"/>
				</xsl:attribute>
			</xsl:if>
			<head>
				<title>
					<xsl:value-of select="notification_data/general_data/subject"/>
				</title>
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
						<xsl:if test="normalize-space(notification_data/phys_item_display/title)">
							<p style="{$rowStyle}">
								<strong>@@title@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/title"/>
							</p>
						</xsl:if>
						<xsl:if test="((notification_data/download_url_local != '' ) or (notification_data/download_url_saml != '') or (notification_data/download_url_cas != ''))">
							<p style="{$rowStyle}">@@to_see_the_resource@@</p>
						</xsl:if>
						<xsl:if test="notification_data/download_url_saml != ''">
							<p style="{$rowStyle}">
								<a>
									<xsl:attribute name="href">
										<xsl:value-of select="$GOOD_SAML_URL"/>
									</xsl:attribute>@@for_saml_users@@@@click_here@@</a>
							</p>
							<p style="{$rowStyle}">Or, download the document from Search It &gt; My Account &gt; Requests.</p>
						</xsl:if>
						<xsl:choose>
							<xsl:when test="notification_data/borrowing_document_delivery_max_num_of_views != ''">
								<p style="{$rowStyle}">@@max_num_of_views@@</p>
							</xsl:when>
							<xsl:when test="(notification_data/request/document_delivery_max_num_of_views != '') and ((notification_data/download_url_local != '' ) or (notification_data/download_url_saml != '') or (notification_data/download_url_cas != ''))">
								<p style="{$rowStyle}">@@max_num_of_views@@</p>
							</xsl:when>
						</xsl:choose>
						<xsl:if test="/notification_data/url_list/string">
							<p style="{$rowStyle}">@@attached_are_the_urls@@:</p>
							<xsl:for-each select="/notification_data/url_list/string">
								<p style="{$rowStyle}">
									<a>
										<xsl:attribute name="href">
											<xsl:value-of select="."/>
										</xsl:attribute>
										<xsl:value-of select="."/>
									</a>
								</p>
							</xsl:for-each>
						</xsl:if>
						<p style="{$rowStyle}">Please contact Washington State University Libraries at the following email if you require assistance with accessing the delivered material: libraries.ill@wsu.edu (or reply to this email).</p>
						<p style="{$rowStyle}">
							<strong>Notice of Copyright: </strong>Washington State Libraries follow and protect the Copyright Law of the United States (Title 17, US Code), specifically governing copies of any copyrighted material.  Persons requesting copies are liable for any infringement.</p>
						<p style="{$rowStyle}">@@sincerely@@<br/>@@department@@</p>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

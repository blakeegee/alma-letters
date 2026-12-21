<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!--  Spacing between paragraphs  -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!--  Each field line inside a block (no gap between lines)  -->
	<xsl:variable name="fieldStyle">margin:0;</xsl:variable>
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
					<!--  style.xsl  -->
				</xsl:attribute>
				<xsl:call-template name="head"/>
				<!--  header.xsl  -->
				<xsl:call-template name="toWhomIsConcerned"/>
				<!--  mailReason.xsl  -->
				<div class="messageArea">
					<div class="messageBody">
						<!--  Message lines for the query type  -->
						<xsl:choose>
							<xsl:when test="notification_data/query_type = 'Type_1_query_name'">
								<p style="{$rowStyle}">@@Type_1_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_1_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_1_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_2_query_name'">
								<p style="{$rowStyle}">@@Type_2_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_2_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_2_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_3_query_name'">
								<p style="{$rowStyle}">@@Type_3_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_3_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_3_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_4_query_name'">
								<p style="{$rowStyle}">@@Type_4_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_4_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_4_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_5_query_name'">
								<p style="{$rowStyle}">@@Type_5_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_5_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_5_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_6_query_name'">
								<p style="{$rowStyle}">@@Type_6_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_6_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_6_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_7_query_name'">
								<p style="{$rowStyle}">@@Type_7_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_7_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_7_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_8_query_name'">
								<p style="{$rowStyle}">@@Type_8_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_8_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_8_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_9_query_name'">
								<p style="{$rowStyle}">@@Type_9_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_9_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_9_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_10_query_name'">
								<p style="{$rowStyle}">@@Type_10_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_10_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_10_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_11_query_name'">
								<p style="{$rowStyle}">@@Type_11_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_11_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_11_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_12_query_name'">
								<p style="{$rowStyle}">@@Type_12_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_12_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_12_query_line_3@@</p>
							</xsl:when>
							<xsl:when test="notification_data/query_type = 'Type_13_query_name'">
								<p style="{$rowStyle}">@@Type_13_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_13_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_13_query_line_3@@</p>
							</xsl:when>
							<xsl:otherwise>
								<p style="{$rowStyle}">@@Type_1_query_line_1@@</p>
								<p style="{$rowStyle}">@@Type_1_query_line_2@@</p>
								<p style="{$rowStyle}">@@Type_1_query_line_3@@</p>
							</xsl:otherwise>
						</xsl:choose>
						<xsl:if test="normalize-space(notification_data/query_note)">
							<p style="{$rowStyle}">
								<xsl:value-of select="notification_data/query_note"/>
							</p>
						</xsl:if>
						<!--  Request details  -->
						<div style="margin:20px 0 0 0;">
							<xsl:if test="normalize-space(notification_data/request/display/material_type)">
								<p style="{$fieldStyle}">
									<strong>@@format@@: </strong>
									<xsl:value-of select="notification_data/request/display/material_type"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/title)">
								<p style="{$fieldStyle}">
									<strong>@@title@@: </strong>
									<xsl:value-of select="notification_data/request/display/title"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/journal_title)">
								<p style="{$fieldStyle}">
									<strong>@@journal_title@@: </strong>
									<xsl:value-of select="notification_data/request/display/journal_title"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/author)">
								<p style="{$fieldStyle}">
									<strong>@@author@@: </strong>
									<xsl:value-of select="notification_data/request/display/author"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/autho_initials)">
								<p style="{$fieldStyle}">
									<strong>@@author_initials@@: </strong>
									<xsl:value-of select="notification_data/request/display/autho_initials"/>
								</p>
							</xsl:if>
							<!--  Publisher, place and date on one line, separated by spaces  -->
							<xsl:if test="normalize-space(notification_data/request/display/publisher) or normalize-space(notification_data/request/display/place_of_publication) or normalize-space(notification_data/request/display/publication_date)">
								<p style="{$fieldStyle}">
									<xsl:if test="normalize-space(notification_data/request/display/publisher)">
										<strong>@@publisher@@: </strong>
										<xsl:value-of select="notification_data/request/display/publisher"/>
										<xsl:text> </xsl:text>
									</xsl:if>
									<xsl:if test="normalize-space(notification_data/request/display/place_of_publication)">
										<xsl:value-of select="notification_data/request/display/place_of_publication"/>
										<xsl:text> </xsl:text>
									</xsl:if>
									<xsl:value-of select="notification_data/request/display/publication_date"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/year)">
								<p style="{$fieldStyle}">
									<strong>@@year@@: </strong>
									<xsl:value-of select="notification_data/request/display/year"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/edition)">
								<p style="{$fieldStyle}">
									<strong>@@edition@@: </strong>
									<xsl:value-of select="notification_data/request/display/edition"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/call_number)">
								<p style="{$fieldStyle}">
									<strong>@@call_number@@: </strong>
									<xsl:value-of select="notification_data/request/display/call_number"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/volume)">
								<p style="{$fieldStyle}">
									<strong>@@volume@@: </strong>
									<xsl:value-of select="notification_data/request/display/volume"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/issue)">
								<p style="{$fieldStyle}">
									<strong>@@issue@@: </strong>
									<xsl:value-of select="notification_data/request/display/issue"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/source)">
								<p style="{$fieldStyle}">
									<strong>@@source@@: </strong>
									<xsl:value-of select="notification_data/request/display/source"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/series_title_number)">
								<p style="{$fieldStyle}">
									<strong>@@series_title_number@@: </strong>
									<xsl:value-of select="notification_data/request/display/series_title_number"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/isbn)">
								<p style="{$fieldStyle}">
									<strong>@@isbn@@: </strong>
									<xsl:value-of select="notification_data/request/display/isbn"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/issn)">
								<p style="{$fieldStyle}">
									<strong>@@issn@@: </strong>
									<xsl:value-of select="notification_data/request/display/issn"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/doi)">
								<p style="{$fieldStyle}">
									<strong>@@doi@@: </strong>
									<xsl:value-of select="notification_data/request/display/doi"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/pmid)">
								<p style="{$fieldStyle}">
									<strong>@@pmid@@: </strong>
									<xsl:value-of select="notification_data/request/display/pmid"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/chapter)">
								<p style="{$fieldStyle}">
									<strong>@@chapter@@: </strong>
									<xsl:value-of select="notification_data/request/display/chapter"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/volume_bk)">
								<p style="{$fieldStyle}">
									<strong>@@volume@@: </strong>
									<xsl:value-of select="notification_data/request/display/volume_bk"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/part)">
								<p style="{$fieldStyle}">
									<strong>@@part@@: </strong>
									<xsl:value-of select="notification_data/request/display/part"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/start_page)">
								<p style="{$fieldStyle}">
									<strong>@@start_page@@: </strong>
									<xsl:value-of select="notification_data/request/display/start_page"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/display/end_page)">
								<p style="{$fieldStyle}">
									<strong>@@end_page@@: </strong>
									<xsl:value-of select="notification_data/request/display/end_page"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/note)">
								<p style="{$fieldStyle}">
									<strong>@@request_note@@: </strong>
									<xsl:value-of select="notification_data/request/note"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/external_request_id)">
								<p style="{$fieldStyle}">
									<strong>@@request_id@@: </strong>
									<xsl:value-of select="notification_data/request/external_request_id"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/format_display)">
								<p style="{$fieldStyle}">
									<strong>@@request_format@@: </strong>
									<xsl:value-of select="notification_data/request/format_display"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/request/max_fee)">
								<p style="{$fieldStyle}">
									<strong>@@maximum_fee@@: </strong>
									<xsl:value-of select="notification_data/request/max_fee"/>
								</p>
							</xsl:if>
						</div>
						<!--  Signature  -->
						<div style="margin:20px 0 0 0;">
							<p style="{$fieldStyle}">@@Type_1_Sincerely@@</p>
							<xsl:if test="normalize-space(notification_data/library/name)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/name"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/line1)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/line1"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/line2)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/line2"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/line3)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/line3"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/line4)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/line4"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/line5)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/line5"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/city)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/city"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/library/address/country)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/library/address/country"/>
								</p>
							</xsl:if>
							<xsl:if test="normalize-space(notification_data/signature_email)">
								<p style="{$fieldStyle}">
									<xsl:value-of select="notification_data/signature_email"/>
								</p>
							</xsl:if>
						</div>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!--  footer.xsl  -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

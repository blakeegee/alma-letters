<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<!-- Spacing between paragraphs -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Spacing after each item in the lost item list -->
	<xsl:variable name="itemStyle">margin:0 0 15px 0;</xsl:variable>
	<!-- Each field line inside an item (no gap between lines) -->
	<xsl:variable name="fieldStyle">margin:0;</xsl:variable>
	<!-- Each fine/fee line, indented under its label -->
	<xsl:variable name="fineStyle">margin:0 0 0 20px;</xsl:variable>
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
						<p style="{$rowStyle}">@@inform_you_item_below@@</p>
						<xsl:for-each select="notification_data/loans_by_library/library_loans_for_display">
							<!-- Library name and phone, as a shaded heading (h2 under the h1 letter name; sized like the old h3) -->
							<h2 style="font-size:1.17em; background-color:#f5f5f5; margin:20px 0 10px 0;">
								<xsl:value-of select="organization_unit/name"/>
								<xsl:if test="normalize-space(organization_unit/phone/phone)">: <xsl:value-of select="organization_unit/phone/phone"/>
								</xsl:if>
							</h2>
							<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display">
								<div style="{$itemStyle}">
									<xsl:if test="normalize-space(item_loan/title)">
										<p style="{$fieldStyle}">
											<strong>@@lost_item@@: </strong>
											<xsl:value-of select="item_loan/title"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(item_loan/description)">
										<p style="{$fieldStyle}">
											<strong>@@description@@: </strong>
											<xsl:value-of select="item_loan/description"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(physical_item_display_for_printing/library_name)">
										<p style="{$fieldStyle}">
											<strong>@@library@@: </strong>
											<xsl:value-of select="physical_item_display_for_printing/library_name"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(item_loan/loan_date)">
										<p style="{$fieldStyle}">
											<strong>@@loan_date@@: </strong>
											<xsl:value-of select="item_loan/loan_date"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(item_loan/due_date)">
										<p style="{$fieldStyle}">
											<strong>@@due_date@@: </strong>
											<xsl:value-of select="item_loan/due_date"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(item_loan/barcode)">
										<p style="{$fieldStyle}">
											<strong>@@barcode@@: </strong>
											<xsl:value-of select="item_loan/barcode"/>
										</p>
									</xsl:if>
									<xsl:if test="normalize-space(physical_item_display_for_printing/call_number)">
										<p style="{$fieldStyle}">
											<strong>@@call_number@@: </strong>
											<xsl:value-of select="physical_item_display_for_printing/call_number"/>
										</p>
									</xsl:if>
									<xsl:if test="fines_fees_list/user_fines_fees">
										<p style="{$fieldStyle}">
											<strong>@@charged_with_fines_fees@@:</strong>
										</p>
										<xsl:for-each select="fines_fees_list/user_fines_fees">
											<p style="{$fineStyle}">
												<strong>
													<xsl:value-of select="fine_fee_type_display"/>: </strong>
												<xsl:value-of select="fine_fee_ammount/normalized_sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/>&#160;<xsl:value-of select="ff"/>
											</p>
										</xsl:for-each>
									</xsl:if>
								</div>
							</xsl:for-each>
						</xsl:for-each>
						<xsl:if test="notification_data/overdue_notification_fee_amount/sum !=''">
							<p style="{$rowStyle}">
								<strong>@@overdue_notification_fee@@ </strong>
								<xsl:value-of select="notification_data/overdue_notification_fee_amount/normalized_sum"/>&#160;<xsl:value-of select="notification_data/overdue_notification_fee_amount/currency"/>&#160;<xsl:value-of select="ff"/>
							</p>
						</xsl:if>
						<p style="{$rowStyle}">
							<strong>Library Fines Questions: <a href="https://libraries.wsu.edu/access-services/library-fines">https://libraries.wsu.edu/access-services/library-fines</a>.</strong>
						</p>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<!-- Spacing between paragraphs -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Spacing after each item or fee block -->
	<xsl:variable name="itemStyle">margin:0 0 15px 0;</xsl:variable>
	<!-- Each field line inside a block (no gap between lines) -->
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
				<xsl:call-template name="toWhomIsConcerned"/>
				<!-- mailReason.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<p style="{$rowStyle}">@@following_loaned_item_which_has@@</p>

						<!-- The returned item -->
						<xsl:for-each select="notification_data">
							<div style="{$itemStyle}">
								<xsl:if test="normalize-space(item_loan/title)">
									<p style="{$fieldStyle}"><strong>@@title@@: </strong><xsl:value-of select="item_loan/title"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(item_loan/description)">
									<p style="{$fieldStyle}"><strong>@@loan_details@@: </strong><xsl:value-of select="item_loan/description"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(item_loan/author)">
									<p style="{$fieldStyle}"><strong>@@author@@: </strong><xsl:value-of select="item_loan/author"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(organization_unit/name)">
									<p style="{$fieldStyle}"><strong>@@library@@: </strong><xsl:value-of select="organization_unit/name"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(item_loan/loan_date)">
									<p style="{$fieldStyle}"><strong>@@loan_date@@: </strong><xsl:value-of select="item_loan/loan_date"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(item_loan/due_date)">
									<p style="{$fieldStyle}"><strong>@@due_date@@: </strong><xsl:value-of select="item_loan/due_date"/></p>
								</xsl:if>
							</div>
						</xsl:for-each>

						<p style="{$rowStyle}">@@your_account_balance_will_be_credited@@</p>
						<p style="{$rowStyle}">@@bellow_details_charges_credits_due@@</p>

						<!-- Charges and credits, one block per fee. Fees with an amount of 0 are skipped. -->
						<xsl:for-each select="notification_data/fines_fees_list/user_fines_fees[not(number(fine_fee_ammount/sum) = 0)]">
							<div style="{$itemStyle}">
								<xsl:if test="normalize-space(fine_fee_type_display)">
									<p style="{$fieldStyle}"><strong>@@fee_type@@: </strong><xsl:value-of select="fine_fee_type_display"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(fine_fee_ammount/sum)">
									<p style="{$fieldStyle}"><strong>@@fee_amount@@: </strong><xsl:value-of select="fine_fee_ammount/sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/></p>
								</xsl:if>
								<xsl:if test="normalize-space(finecomment)">
									<p style="{$fieldStyle}"><strong>@@note@@: </strong><xsl:value-of select="finecomment"/></p>
								</xsl:if>
							</div>
						</xsl:for-each>
						<p style="{$rowStyle}"><strong>@@total@@: </strong><xsl:value-of select="notification_data/total_fines_amount"/>&#160;<xsl:value-of select="notification_data/fines_fees_list/user_fines_fees/fine_fee_ammount/currency"/></p>

						<!--<p style="{$rowStyle}">@@sincerely@@</p>deleted;Herbison-->
						<p style="margin:20px 0 10px 0;">@@department@@</p>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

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
	<!-- Spacing after each item in the loan lists -->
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
				<xsl:call-template name="toWhomIsConcerned"/>
				<!-- mailReason.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<xsl:if test="notification_data/item_loans/item_loan or notification_data/overdue_item_loans/item_loan">
							<p style="{$rowStyle}">For information on returning library material, see <a href="https://libraries.wsu.edu/how-do-i/return-books/">How Do I Return Books or Other Items?</a>. Please remember to return your library materials before you leave WSU so you do not have any outstanding items on your account.</p>
							<h2>@@reminder_message@@</h2>
							<!-- Overdue loans -->
							<xsl:if test="notification_data/overdue_item_loans/item_loan">
								<p style="{$rowStyle}">
									<b>@@overdue_loans@@</b>
								</p>
								<xsl:for-each select="notification_data/overdue_item_loans/item_loan">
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
							</xsl:if>
							<!-- Current loans -->
							<xsl:if test="notification_data/item_loans/item_loan">
								<p style="{$rowStyle}">
									<b>@@loans@@</b>
								</p>
								<xsl:for-each select="notification_data/item_loans/item_loan">
									<div style="{$itemStyle}">
										<xsl:if test="normalize-space(title)">
											<p style="{$fieldStyle}">
												<strong>@@title@@: </strong>
												<xsl:value-of select="title"/>
											</p>
										</xsl:if>
										<xsl:if test="normalize-space(new_due_date_str)">
											<p style="{$fieldStyle}">
												<strong>@@due_date@@: </strong>
												<xsl:value-of select="new_due_date_str"/>
											</p>
										</xsl:if>
										<xsl:if test="normalize-space(fine)">
											<p style="{$fieldStyle}">
												<strong>@@fine@@: </strong>
												<xsl:value-of select="fine"/>
											</p>
										</xsl:if>
										<xsl:if test="normalize-space(description)">
											<p style="{$fieldStyle}">
												<strong>@@description@@: </strong>
												<xsl:value-of select="description"/>
											</p>
										</xsl:if>
									</div>
								</xsl:for-each>
							</xsl:if>
						</xsl:if>
						<br/>
					</div>
				</div>
				<!-- footer.xsl -->
				<xsl:call-template name="lastFooter"/>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

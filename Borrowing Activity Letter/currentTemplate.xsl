<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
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
							<p>For information on returning library material, see <a href="https://libraries.wsu.edu/how-do-i/return-books/">How Do I Return Books or Other Items?</a>. Please remember to return your library materials before you leave WSU so you do not have any outstanding items on your account.</p>
							<p>
								<strong>@@reminder_message@@</strong>
							</p>
							<xsl:if test="notification_data/overdue_item_loans/item_loan">
								<p>
									<strong>@@overdue_loans@@</strong>
								</p>
								<table cellpadding="5" class="listing" role="table">
									<xsl:attribute name="style">
										<xsl:call-template name="mainTableStyleCss"/>
										<!-- style.xsl -->
									</xsl:attribute>
									<thead>
										<tr>
											<th scope="col">@@title@@</th>
											<th scope="col">@@author@@</th>
											<th scope="col">@@due_date@@</th>
											<th scope="col">@@fine@@</th>
											<th scope="col">@@description@@</th>
											<th scope="col">@@library@@</th>
										</tr>
									</thead>
									<tbody>
										<xsl:for-each select="notification_data/overdue_item_loans/item_loan">
											<tr>
												<td>
													<xsl:value-of select="title"/>
												</td>
												<td>
													<xsl:value-of select="author"/>
												</td>
												<td>
													<xsl:value-of select="new_due_date_str"/>
												</td>
												<td>
													<xsl:value-of select="fine"/>
												</td>
												<td>
													<xsl:value-of select="description"/>
												</td>
												<td>
													<xsl:value-of select="library_name"/>
												</td>
											</tr>
										</xsl:for-each>
									</tbody>
								</table>
								<br/>
							</xsl:if>
							<xsl:if test="notification_data/item_loans/item_loan">
								<tr>
									<td>
										<b>@@loans@@</b>
									</td>
								</tr>
								<tr>
									<td>
										<table cellpadding="5" class="listing" role="table">
											<xsl:attribute name="style">
												<xsl:call-template name="mainTableStyleCss"/>
												<!-- style.xsl -->
											</xsl:attribute>
											<thead>
												<tr>
													<th scope="col">@@title@@</th>
													<th scope="col">@@due_date@@</th>
													<th scope="col">@@fine@@</th>
													<th scope="col">@@description@@</th>
												</tr>
											</thead>
											<tbody>
												<xsl:for-each select="notification_data/item_loans/item_loan">
													<tr>
														<td>
															<xsl:value-of select="title"/>
														</td>
														<td>
															<xsl:value-of select="new_due_date_str"/>
														</td>
														<td>
															<xsl:value-of select="fine"/>
														</td>
														<td>
															<xsl:value-of select="description"/>
														</td>
													</tr>
												</xsl:for-each>
											</tbody>
										</table>
										<br/>
									</td>
								</tr>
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

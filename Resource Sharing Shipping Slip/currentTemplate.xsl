<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:variable name="counter" select="0"/>
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!-- Spacing between lines (replaces cellpadding="4") -->
	<xsl:variable name="rowStyle">margin:0 0 8px 0;</xsl:variable>
	<!-- Bordered Return To / Ship To address boxes (they fill the 47% slip width) -->
	<xsl:variable name="addressBoxStyle">font-size:15px; border:1px solid black; padding:2px;</xsl:variable>
	<!-- Centered, bold address lines inside a box -->
	<xsl:variable name="addressLinesStyle">text-align:center; font-weight:bold; margin:1em 0;</xsl:variable>
	<xsl:template name="id-info">
		<xsl:param name="line"/>
		<xsl:variable name="first" select="substring-before($line,'//')"/>
		<xsl:variable name="rest" select="substring-after($line,'//')"/>
		<xsl:if test="$first = '' and $rest = '' ">
			<!--br/-->
		</xsl:if>
		<xsl:if test="$rest != ''">
			<xsl:value-of select="$rest"/>
			<br/>
		</xsl:if>
		<xsl:if test="$rest = ''">
			<xsl:value-of select="$line"/>
			<br/>
		</xsl:if>
	</xsl:template>
	<!-- Not called anywhere in this letter. Both of the old rapidr_external_request_id branches passed the same value, so they are combined here. -->
	<xsl:template name="id-info-hdr">
		<xsl:call-template name="id-info">
			<xsl:with-param name="line" select="notification_data/incoming_request/external_request_id"/>
			<xsl:with-param name="label" select="'Bibliographic Information:'"/>
		</xsl:call-template>
	</xsl:template>
	<!-- Return To box: the owning library's address -->
	<xsl:template name="returnToBox">
		<div style="{$addressBoxStyle}">
			<span style="font-size:small;">Return To: </span>
			<div style="{$addressLinesStyle}">
				<div>
					<xsl:value-of select="notification_data/item/library_name"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/address1"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/address2"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/address3"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/address4"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/address5"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/item/owning_library_details/city"/>
					<xsl:text>, </xsl:text>
					<xsl:value-of select="notification_data/item/owning_library_details/state"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="notification_data/item/owning_library_details/postal_code"/>
				</div>
			</div>
		</div>
	</xsl:template>
	<!-- Ship To box: the partner's shipping address (Rapido and Hybrid Pod requests) -->
	<xsl:template name="partnerShipToBox">
		<div style="{$addressBoxStyle} border-top:none;">
			<span style="font-size:small;">Ship To:</span>
			<div style="{$addressLinesStyle}">
				<div>
					<xsl:value-of select="notification_data/partner_name"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address1"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address2"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address3"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address4"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address5"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/city"/>
					<xsl:text>, </xsl:text>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/state"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/postal_code"/>
				</div>
			</div>
		</div>
	</xsl:template>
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
				<div class="messageArea">
					<!-- The slip is kept to 47% of the page width, as the old tables were -->
					<div class="messageBody" style="width:47%;">
						<xsl:call-template name="head"/>
						<!-- header.xsl -->
						<!-- Request type -->
						<xsl:choose>
							<!--20250108 Added code to account for where Summit insts had rapido =false, but partner_system_type !=ALMA (not the case before)-->
							<xsl:when test="contains(notification_data/group_qualifier,'01ALLIANCE') or contains(notification_data/group_qualifier,'01WIN')">
								<p style="{$rowStyle}">SUMMIT REQUEST</p>
							</xsl:when>
							<xsl:when test="(notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">
								<p style="{$rowStyle}">SUMMIT REQUEST</p>
							</xsl:when>
							<xsl:when test="notification_data/incoming_request/rapido_request='true'">
								<p style="{$rowStyle}">RAPIDO REQUEST</p>
							</xsl:when>
							<xsl:when test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA') and (contains(notification_data/partner_code, '01SUNY'))">
								<p style="{$rowStyle}">HYBRID POD REQUEST</p>
							</xsl:when>
							<xsl:when test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA')and not(contains(notification_data/partner_code, '01SUNY'))">
								<p style="{$rowStyle}">SUMMIT REQUEST</p>
							</xsl:when>
							<xsl:when test="(notification_data/incoming_request/rapido_request='false') and not(contains(notification_data/partner_code, '_RAPID'))">
								<p style="{$rowStyle}">HYBRID POD REQUEST</p>
							</xsl:when>
							<xsl:otherwise>
								<p style="{$rowStyle}">RAPID ILL REQUEST</p>
							</xsl:otherwise>
						</xsl:choose>
						<!-- Item details -->
						<div style="margin:20px 0 0 0;">
							<p style="{$rowStyle}">
								<b>External ID: </b>
								<xsl:value-of select="notification_data/group_qualifier"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@library@@: </b>
								<xsl:value-of select="notification_data/item/library_name"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@location@@: </b>
								<xsl:value-of select="notification_data/item/location_name"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@call_number@@: </b>
								<xsl:value-of select="notification_data/item/call_number"/>
							</p>
							<p style="{$rowStyle}">
								<b>Barcode: </b>
								<img src="cid:Barcode1.png" alt="Barcode1"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@title@@: </b>
								<xsl:value-of select="notification_data/item/title"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@author@@: </b>
								<xsl:value-of select="notification_data/item/author"/>
							</p>
							<p style="{$rowStyle}">
								<b>@@volume@@: </b>
								<xsl:value-of select="notification_data/item/volume"/>&#160;&#160;<b>@@issue@@: </b>
								<xsl:value-of select="notification_data/item/issue"/>
							</p>
						</div>
						<xsl:if test="not(notification_data/incoming_request/due_date='')">
							<p style="margin:20px 0 8px 0; font-size:large;">
								<b>Patron Due Date: </b>
								<span style="color:red;">
									<xsl:value-of select="notification_data/incoming_request/due_date"/>
								</span>
							</p>
						</xsl:if>
						<!-- Return To / Ship To boxes -->
						<div style="margin:20px 0 0 0;">
							<!--Rapido Requests-->
							<xsl:if test="(notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name!='OrCa')">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox"/>
							</xsl:if>
							<!--Hybrid Pod Requests. 01SUNY partner code-->
							<xsl:if test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA') and (contains(notification_data/partner_code, '01SUNY'))">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox"/>
							</xsl:if>
							<!--Hybrid Pod Requests. Other partner code-->
							<!--20250108 Added Summit criteria to this block, bc Summits were being treated as Hybrid Other-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and not(notification_data/partner_system_type='ALMA') and not(contains(notification_data/partner_code, '_RAPID')) and not(contains(notification_data/group_qualifier,'01ALLIANCE')) and not(contains(notification_data/group_qualifier,'01WIN')))">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox"/>
							</xsl:if>
							<!--RapidILL Requests-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and (contains(notification_data/partner_code, '_RAPID')))">
								<xsl:call-template name="returnToBox"/>
								<div style="{$addressBoxStyle} border-top:none;">
									<span style="font-size:small;">Ship To:</span>
									<div style="{$addressLinesStyle}">
										<!--RapidILL Requests without addresses-->
										<!--According to ExL, we can file a ticket to get their branch shipping address updated in RapidILL-->
										<xsl:if test="((notification_data/incoming_request/contact_address='') and (notification_data/incoming_request/borrowing_institution='Arizona State University'))">
											<div>Arizona State University - ILL</div>
											<div>601 E Tyler Mall</div>
											<div>Tempe, AZ 85281</div>
										</xsl:if>
										<!--RapidILL Requests with addresses-->
										<!--They are all one long string, so have to parse-->
										<!--Examples of contact_address strings:
Interlibrary Loan &amp; Library Express, Zimmerman Library, University of New Mexico, 1900 Roma Ave NE, Albuquerque, NM 87131-0001 , (5 internal commas)
UT Libraries - Interlibrary Services, 101 E 21st STOP S5463, First Floor Dock, Austin, TX 78712-1492 (4 internal commas)
Blake's office, 123 Library Lane, Pullman, WA 99163 (3 internal commas)
Blake's office, Pullman, WA 99163 (2 internal commas)-->
										<!--20250108 adjusted code bc ExL switched to separating data points by pipe, instead of by comma.
Rewrote the following with pipe and adjusted the display fields accordingly.-->
										<xsl:if test="(notification_data/incoming_request/contact_address!='')">
											<xsl:variable name="rapidAddress" select="normalize-space(notification_data/incoming_request/contact_address)"/>
											<xsl:variable name="raPart1" select="substring-before($rapidAddress, '|')"/>
											<xsl:variable name="raPart2" select="substring-after($rapidAddress, '|')"/>
											<xsl:variable name="raPart3" select="substring-before($raPart2, '|')"/>
											<xsl:variable name="raPart4" select="substring-after($raPart2, '|')"/>
											<xsl:variable name="raPart5" select="substring-before($raPart4, '|')"/>
											<xsl:variable name="raPart6" select="substring-after($raPart4, '|')"/>
											<xsl:variable name="raPart7" select="substring-before($raPart6, '|')"/>
											<xsl:variable name="raPart8" select="substring-after($raPart6, '|')"/>
											<xsl:variable name="raPart9" select="substring-before($raPart8, '|')"/>
											<xsl:variable name="raPart10" select="substring-after($raPart8, '|')"/>
											<div>
												<xsl:value-of select="notification_data/incoming_request/borrowing_institution"/>
											</div>
											<xsl:choose>
												<xsl:when test="($raPart10 != '')">
													<div>
														<xsl:value-of select="$raPart1"/>
													</div>
													<div>
														<xsl:value-of select="$raPart3"/>
													</div>
													<div>
														<xsl:value-of select="$raPart5"/>
													</div>
													<div>
														<xsl:value-of select="$raPart7"/>
													</div>
													<div>
														<xsl:value-of select="$raPart9"/>
													</div>
													<div>
														<xsl:value-of select="$raPart10"/>
													</div>
												</xsl:when>
												<xsl:when test="(($raPart10 = '') and ($raPart8 != ''))">
													<div>
														<xsl:value-of select="$raPart1"/>
													</div>
													<div>
														<xsl:value-of select="$raPart3"/>
													</div>
													<div>
														<xsl:value-of select="$raPart5"/>
													</div>
													<div>
														<xsl:value-of select="$raPart7"/>
													</div>
													<div>
														<xsl:value-of select="$raPart8"/>
													</div>
												</xsl:when>
												<xsl:when test="(($raPart10 = '') and ($raPart8 = '') and ($raPart6 != ''))">
													<div>
														<xsl:value-of select="$raPart1"/>
													</div>
													<div>
														<xsl:value-of select="$raPart3"/>
													</div>
													<div>
														<xsl:value-of select="$raPart5"/>
													</div>
													<div>
														<xsl:value-of select="$raPart6"/>
													</div>
												</xsl:when>
												<xsl:when test="(($raPart10 = '') and ($raPart8 = '') and ($raPart6 ='') and ($raPart4 != ''))">
													<div>
														<xsl:value-of select="$raPart1"/>
													</div>
													<div>
														<xsl:value-of select="$raPart3"/>
													</div>
													<div>
														<xsl:value-of select="$raPart4"/>
													</div>
												</xsl:when>
												<xsl:otherwise>
													<div>
														<xsl:value-of select="notification_data/incoming_request/contact_address"/>
													</div>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:if>
									</div>
								</div>
							</xsl:if>
						</div>
					</div>
				</div>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:variable name="counter" select="0"/>
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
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
	<xsl:template name="id-info-hdr">
		<xsl:call-template name="id-info">
			<xsl:if test="notification_data/incoming_request/rapidr_external_request_id!=''">
				<xsl:with-param name="line" select="notification_data/incoming_request/external_request_id"/>
			</xsl:if>
			<xsl:if test="notification_data/incoming_request/rapidr_external_request_id=''">
				<xsl:with-param name="line" select="notification_data/incoming_request/external_request_id"/>
			</xsl:if>
			<xsl:with-param name="label" select="'Bibliographic Information:'"/>
		</xsl:call-template>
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
					<div class="messageBody">
						<table cellspacing="0" cellpadding="4" border="0" width="47%">
							<tr>
								<td>
									<xsl:call-template name="head"/>
								</td>
							</tr>
							<!-- header.xsl -->
							<xsl:choose>
								<!--20250108 Added code to account for where Summit insts had rapido =false, but partner_system_type !=ALMA (not the case before)-->
								<xsl:when test="contains(notification_data/group_qualifier,'01ALLIANCE') or contains(notification_data/group_qualifier,'01WIN')">
									<tr>
										<td>SUMMIT REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:when test="(notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">
									<tr>
										<td>SUMMIT REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:when test="notification_data/incoming_request/rapido_request='true'">
									<tr>
										<td>RAPIDO REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:when test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA') and (contains(notification_data/partner_code, '01SUNY'))">
									<tr>
										<td>HYBRID POD REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:when test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA')and not(contains(notification_data/partner_code, '01SUNY'))">
									<tr>
										<td>SUMMIT REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:when test="(notification_data/incoming_request/rapido_request='false') and not(contains(notification_data/partner_code, '_RAPID'))">
									<tr>
										<td>HYBRID POD REQUEST</td>
									</tr>
								</xsl:when>
								<xsl:otherwise>
									<tr>
										<td>RAPID ILL REQUEST</td>
									</tr>
								</xsl:otherwise>
							</xsl:choose>
							<tr>
								<td>&#160;</td>
							</tr>
							<tr>
								<td>
									<b>External ID: </b>
									<xsl:value-of select="notification_data/group_qualifier"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@library@@: </b>
									<xsl:value-of select="notification_data/item/library_name"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@location@@: </b>
									<xsl:value-of select="notification_data/item/location_name"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@call_number@@: </b>
									<xsl:value-of select="notification_data/item/call_number"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>Barcode: </b>
									<img src="Barcode1.png" alt="Barcode1"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@title@@: </b>
									<xsl:value-of select="notification_data/item/title"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@author@@: </b>
									<xsl:value-of select="notification_data/item/author"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>@@volume@@: </b>
									<xsl:value-of select="notification_data/item/volume"/>&#160;&#160;<b>@@issue@@: </b>
									<xsl:value-of select="notification_data/item/issue"/>
								</td>
							</tr>
							<tr>
								<td>&#160;</td>
							</tr>
							<xsl:if test="not(notification_data/incoming_request/due_date='')">
								<tr>
									<td>
										<font size="4">
											<b>Patron Due Date: </b>
											<font color="red">
												<xsl:value-of select="notification_data/incoming_request/due_date"/>
											</font>
										</font>
									</td>
								</tr>
							</xsl:if>
						</table>
						<br/>
						<table role='presentation' cellspacing="0" cellpadding="5" border="0" width="47%">
							<!--Rapido Requests-->
							<xsl:if test="(notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name!='OrCa')">
								<table cellspacing="0" cellpadding="0" border="1" width="47%">
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Return To: </font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/library_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Ship To:</font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
								</table>
							</xsl:if>
							<!--Hybrid Pod Requests. 01SUNY partner code-->
							<xsl:if test="(notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA') and (contains(notification_data/partner_code, '01SUNY'))">
								<table cellspacing="0" cellpadding="0" border="1" width="47%">
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Return To: </font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/library_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Ship To:</font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
								</table>
							</xsl:if>
							<!--Hybrid Pod Requests. Other partner code-->
							<!--20250108 Added Summit criteria to this block, bc Summits were being treated as Hybrid Other-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and not(notification_data/partner_system_type='ALMA') and not(contains(notification_data/partner_code, '_RAPID')) and not(contains(notification_data/group_qualifier,'01ALLIANCE')) and not(contains(notification_data/group_qualifier,'01WIN')))">
								<table cellspacing="0" cellpadding="0" border="1" width="47%">
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Return To: </font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/library_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Ship To:</font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
								</table>
							</xsl:if>
							<!--RapidILL Requests-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and (contains(notification_data/partner_code, '_RAPID')))">
								<table cellspacing="0" cellpadding="0" border="1" width="47%">
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Return To: </font>
											<br/>
											<br/>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/library_name"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address1"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address2"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address3"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address4"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/address5"/>
												</b>
											</center>
											<center>
												<b>
													<xsl:value-of select="notification_data/item/owning_library_details/city"/>
													<xsl:text>, </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/state"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="notification_data/item/owning_library_details/postal_code"/>
												</b>
											</center>
											<br/>
										</td>
									</tr>
									<tr>
										<td style="font-size:15px;width:500px">
											<font size="2">Ship To:</font>
											<br/>
											<br/>
											<!--RapidILL Requests without addresses-->
											<!--According to ExL, we can file a ticket to get their branch shipping address updated in RapidILL-->
											<xsl:if test="((notification_data/incoming_request/contact_address='') and (notification_data/incoming_request/borrowing_institution='Arizona State University'))">
												<center>
													<b>Arizona State University - ILL</b>
												</center>
												<center>
													<b>601 E Tyler Mall</b>
												</center>
												<center>
													<b>Tempe, AZ 85281</b>
												</center>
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
												<center>
													<b>
														<xsl:value-of select="notification_data/incoming_request/borrowing_institution"/>
													</b>
												</center>
												<xsl:choose>
													<xsl:when test="($raPart10 != '')">
														<center>
															<b>
																<xsl:value-of select="$raPart1"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart3"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart5"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart7"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart9"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart10"/>
															</b>
														</center>
													</xsl:when>
													<xsl:when test="(($raPart10 = '') and ($raPart8 != ''))">
														<center>
															<b>
																<xsl:value-of select="$raPart1"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart3"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart5"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart7"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart8"/>
															</b>
														</center>
													</xsl:when>
													<xsl:when test="(($raPart10 = '') and ($raPart8 = '') and ($raPart6 != ''))">
														<center>
															<b>
																<xsl:value-of select="$raPart1"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart3"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart5"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart6"/>
															</b>
														</center>
													</xsl:when>
													<xsl:when test="(($raPart10 = '') and ($raPart8 = '') and ($raPart6 ='') and ($raPart4 != ''))">
														<center>
															<b>
																<xsl:value-of select="$raPart1"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart3"/>
															</b>
														</center>
														<center>
															<b>
																<xsl:value-of select="$raPart4"/>
															</b>
														</center>
													</xsl:when>
													<xsl:otherwise>
														<center>
															<b>
																<xsl:value-of select="notification_data/incoming_request/contact_address"/>
															</b>
														</center>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:if>
											<br/>
										</td>
									</tr>
								</table>
							</xsl:if>
						</table>
					</div>
				</div>
				<br/>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

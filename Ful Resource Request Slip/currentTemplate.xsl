<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!-- Spacing between lines (replaces cellpadding="5") -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Boxed call number line -->
	<xsl:variable name="boxStyle">margin:0 0 10px 0; padding:5px; border:1px solid black;</xsl:variable>
	<!-- Bordered Return To / Ship To address boxes (they fill the 45% slip width) -->
	<xsl:variable name="addressBoxStyle">font-size:16px; border:1px solid black;</xsl:variable>
	<!-- Routing headings are all h1 for navigation, sized and spaced like a browser-default h2 -->
	<xsl:variable name="headingStyle">font-size:1.5em; margin:.83em 0;</xsl:variable>
	<!-- Centered, bold address lines inside a box -->
	<xsl:variable name="addressLinesStyle">text-align:center; font-weight:bold; margin:1em 0;</xsl:variable>
	<!-- Return To box: the owning library's address -->
	<xsl:template name="returnToBox">
		<div style="{$addressBoxStyle}">
			<span style="font-size:small;">Return To: </span>
			<div style="{$addressLinesStyle}">
				<div>
					<xsl:value-of select="notification_data/organization_unit/name"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/address1"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/address2"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/address3"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/address4"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/address5"/>
				</div>
				<div>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/city"/>
					<xsl:text>, </xsl:text>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/state"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="notification_data/phys_item_display/owning_library_details/postal_code"/>
				</div>
			</div>
		</div>
	</xsl:template>
	<!-- Ship To box: the partner's shipping address.
	     cityOnlyIfPresent = true() leaves out the city line when there is no city (used for RapidILL). -->
	<xsl:template name="partnerShipToBox">
		<xsl:param name="cityOnlyIfPresent" select="false()"/>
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
				<xsl:if test="not($cityOnlyIfPresent) or notification_data/partner_shipping_info_list/partner_shipping_info/city != ''">
					<div>
						<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/city"/>
						<xsl:text>, </xsl:text>
						<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/state"/>
						<xsl:text> </xsl:text>
						<xsl:value-of select="notification_data/partner_shipping_info_list/partner_shipping_info/postal_code"/>
					</div>
				</xsl:if>
			</div>
		</div>
	</xsl:template>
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
				<!-- Patron name, Ship To routing and pickup location, then the logo, letter name and date.
				     The slip is kept to 45% of the page width, as the old tables were. -->
				<div style="width:45%;">
					<xsl:if test="notification_data/user_for_printing/name != ''">
						<h1 style="{$headingStyle}">
							<strong>
								<xsl:value-of select="notification_data/user_for_printing/name"/>
							</strong>
						</h1>
						<xsl:choose>
							<!--Change Ship To: name for Spokane-->
							<xsl:when test="notification_data/destination = 'WSU Health Sciences Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WSU-SPOK - Washington State University Spokane</strong>
								</h1>
								<h1 style="{$headingStyle}">
									<strong>Pickup Location: </strong>
									<xsl:value-of select="notification_data/destination"/>
								</h1>
							</xsl:when>
							<xsl:otherwise>
								<h1 style="{$headingStyle}">
									<strong>@@move_to_library@@: </strong>
									<xsl:value-of select="notification_data/destination"/>
								</h1>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:if>
					<!--Parse Incoming_Request/Note-->
					<xsl:if test="notification_data/incoming_request/note != ''">
						<xsl:variable name="noteline" select="notification_data/incoming_request/note"/>
						<xsl:variable name="notepart1" select="substring-after($noteline, '||')"/>
						<xsl:variable name="fullname" select="substring-before($notepart1, '||')"/>
						<xsl:variable name="notepart2" select="substring-after($notepart1, '||')"/>
						<xsl:variable name="libraryname" select="substring-after($notepart2, '||')"/>
						<xsl:if test="$fullname != ''">
							<h1 style="{$headingStyle}">
								<strong>
									<xsl:value-of select="$fullname"/>
								</strong>
							</h1>
						</xsl:if>
						<!--If Incoming_Request/Note contains Summit variable $libraryname, use Incoming_Request/Partner_Name in Ship To:-->
						<xsl:if test="$libraryname != ''">
							<xsl:if test="notification_data/incoming_request/partner_name='CC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: CLARK - Clark College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='CCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: CLCKM - Clackamas Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='CHEMEK'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: CHEMEK - Chemeketa Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='COCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: COCC - Central Oregon Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='CWU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: CWU - Central Washington University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='EOU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: EOU - Eastern Oregon University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='EVSC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: TESC - The Evergreen State College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='EWU JFK'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: EWU - Eastern Washington University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='GFOX_MLRC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: GFOX - George Fox University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='GONZ'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: GONZ - Gonzaga University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='LANECC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: LANE - Lane Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='LCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: LEWIS - Lewis &amp; Clark College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='McMinnville' or $libraryname='OCE via Mail'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: LINF-MAC - Linfield University McMinnville</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Portland' and contains(notification_data/incoming_request/partner_name, 'LINF')">
								<h1 style="{$headingStyle}">
									<strong>Ship To: LINF-PDX - Linfield University Portland</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='MHCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: MHCC - Mt. Hood Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='OHSU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OHSU - Oregon Health &amp; Science University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Klamath Falls Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OIT-KFLS - Oregon Tech Klamath Falls</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Portland-Metro Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OIT-PM - Oregon Tech Portland Metro</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Personal Delivery'and contains(notification_data/incoming_request/partner_name, 'OSU')">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OSU-COR - Oregon State University Corvallis</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname=' Valley Library-Corvallis' or notification_data/partner_name='OSU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OSU-COR - Oregon State University Corvallis</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='OSU-Cascades Library-Bend' or notification_data/partner_name='OSU_BEND'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OSU-BEND - Oregon State University Cascades</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Guin Library-Newport' or notification_data/partner_name='OSU_NEWPORT'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: OSU-NEWP - Oregon State University Newport</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='PCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: PCC - Portland Community College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='PSU' or notification_data/incoming_request/partner_name='Portland State University - PSU Library' or notification_data/incoming_request/partner_name='Portland State University - PSU Library (Community)'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: PSU - Portland State University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Eugene' or $libraryname='Forest Grove' or $libraryname='Woodburn'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: PU-FG - Pacific University Forest Grove</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Hillsboro'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: PU-HILS - Pacific University Hillsboro</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='REED'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: REED - Reed College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='SEAU_LEMIEUX'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: SEAU - Seattle University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='SEAU_LAW'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: SEAU - Seattle University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Hannon Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: SOU - Southern Oregon University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Medford - RCC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: RCC - Rogue Community College/SOU</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='SPU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: SPU - Seattle Pacific University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='STMU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: STMU - Saint Martin's University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UID_MAIN'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UI - University of Idaho</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UID_LAW'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UI - University of Idaho</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UO' and contains($libraryname, 'Delivery')">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UO-EUG - University of Oregon Eugene</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Design Library' or $libraryname='John E. Jaqua Law Library' or $libraryname='Knight Library' or $libraryname='Mathematics Library' or $libraryname='Price Science Commons and Research Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UO-EUG - University of Oregon Eugene</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Portland Library and Learning Commons' or $libraryname='Portland NE Library'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UO-PDX - University of Oregon Portland</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UPORT'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UPORT - University of Portland</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UPUGS'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UPUGS - University of Puget Sound</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='UW'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: UW - University of Washington</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='PML' or $libraryname='Billings' or $libraryname='Missoula'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WALLA - Walla Walla University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Portland' and contains(notification_data/incoming_request/partner_name, 'WALLA')">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WPU - Warner Pacific University / 
									<br/>(Participating) Walla Walla University - School of Nursing</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='WHITC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WHITC - Whitman College</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='WOU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WOU - Western Oregon University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='WPC'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WPU - Warner Pacific University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="contains($libraryname, 'Pullman') or $libraryname='WSU Global Campus Delivery' or $libraryname='WSU Extension Office Delivery' or $libraryname='Owen Science and Engineering Library' or $libraryname='Kemble Stout Music Listening Library' or $libraryname='Holland and Terrell Libraries' or $libraryname='Everett Campus Delivery'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WSU-PUL - Washington State University Pullman</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='WSU Health Sciences Library' or $libraryname='Nursing@Yakima Summit Location'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WSU-SPOK - Washington State University Spokane</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Tri-Cities Library' or $libraryname='Tri-Cities Office Delivery'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WSU-TRI - Washington State University TriCities</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='Vancouver Library' or $libraryname='Vancouver Office Delivery'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WSU-VAN - Washington State University Vancouver</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='MOH' or $libraryname='WU LAW'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WILL - Willamette University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="$libraryname='PNCA'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: PNCA - PNW College of Art/Willamette University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='WW'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WWORTH - Whitworth University</strong>
								</h1>
							</xsl:if>
							<xsl:if test="notification_data/incoming_request/partner_name='WWU'">
								<h1 style="{$headingStyle}">
									<strong>Ship To: WWU - Western Washington University</strong>
								</h1>
							</xsl:if>
							<!--If Incoming_Request/Note contains Summit variable $libraryname, use that in Pickup Location:-->
							<h1 style="{$headingStyle}">
								<strong>Pickup Location: <xsl:value-of select="$libraryname"/>
								</strong>
							</h1>
						</xsl:if>
						<!--If there is an Incoming_Request/Note, but it contains no Summit variable $libraryname, use Notification_Data/Partner_Name-->
						<!--This was added to account for schools like UWisconsin, who add notes to every letter, which was conflicting with Summit use of same note-->
						<xsl:if test="$libraryname = ''">
							<h1 style="{$headingStyle}">
								<strong>
									<xsl:value-of select="notification_data/partner_name"/>
								</strong>
							</h1>
						</xsl:if>
					</xsl:if>
					<!--If there is no Incoming_Request/Note, use Notification_Data/Partner_Name-->
					<xsl:if test="notification_data/incoming_request/note = ''">
						<h1 style="{$headingStyle}">
							<strong>
								<xsl:value-of select="notification_data/partner_name"/>
							</strong>
						</h1>
					</xsl:if>
					<xsl:call-template name="head"/>
					<!-- header.xsl -->
				</div>
				<div class="messageArea">
					<div class="messageBody" style="width:45%;">
						<xsl:if test="notification_data/request/selected_inventory_type='ITEM'">
							<p style="{$rowStyle}">
								<strong>@@note_item_specified_request@@.</strong>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/request/manual_description != ''">
							<p style="{$rowStyle}">
								<strong>@@please_note@@: </strong>@@manual_description_note@@ - <xsl:value-of select="notification_data/request/manual_description"/>
							</p>
						</xsl:if>
						<p style="{$rowStyle}">
							<strong>Library: </strong>
							<xsl:value-of select="notification_data/phys_item_display/library_name"/>
						</p>
						<p style="{$rowStyle}">
							<strong>@@location@@: </strong>
							<xsl:value-of select="notification_data/phys_item_display/location_name"/>
						</p>
						<xsl:if test="notification_data/phys_item_display/call_number != ''">
							<p style="{$boxStyle}">
								<strong>@@call_number@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/call_number"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/request/selected_inventory_type='ITEM'">
							<p style="{$rowStyle}">
								<strong>@@item_barcode@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/available_items/available_item/barcode"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/incoming_request/external_request_id != ''">
							<p style="{$rowStyle}">
								<strong>@@external_id@@: </strong>
								<img src="cid:externalId.png" alt="External Request ID"/>
							</p>
						</xsl:if>
						<!-- A div rather than a p, since recordTitle outputs its own divs -->
						<div style="{$rowStyle}">
							<strong>Title: </strong>
							<xsl:call-template name="recordTitle"/>
						</div>
						<xsl:if test="notification_data/phys_item_display/isbn != ''">
							<p style="{$rowStyle}">
								<strong>@@isbn@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/isbn"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/phys_item_display/issn != ''">
							<p style="{$rowStyle}">
								<strong>@@issn@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/issn"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/phys_item_display/edition != ''">
							<p style="{$rowStyle}">
								<strong>@@edition@@: </strong>
								<xsl:value-of select="notification_data/phys_item_display/edition"/>
							</p>
						</xsl:if>
						<xsl:variable name="request_metadata_string" select="notification_data/incoming_request/request_metadata"/>
						<xsl:variable name="mv_volume_string" select="substring-after($request_metadata_string, 'dc:volume&gt;')"/>
						<xsl:variable name="mv_volume" select="substring-before($mv_volume_string, '&lt;/dc:volume')"/>
						<xsl:if test="$mv_volume != ''">
							<p style="{$rowStyle}">
								<strong>Volume: </strong>
								<xsl:value-of select="$mv_volume"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/phys_item_display/shelving_location/string">
							<xsl:if test="notification_data/request/selected_inventory_type='ITEM'">
								<p style="{$rowStyle}">
									<strong>@@shelving_location_for_item@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/shelving_location/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
							<xsl:if test="notification_data/request/selected_inventory_type='HOLDING'">
								<p style="{$rowStyle}">
									<strong>@@shelving_locations_for_holding@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/shelving_location/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
							<xsl:if test="notification_data/request/selected_inventory_type='VIRTUAL_HOLDING'">
								<p style="{$rowStyle}">
									<strong>@@shelving_locations_for_holding@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/shelving_location/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
						</xsl:if>
						<xsl:if test="notification_data/phys_item_display/display_alt_call_numbers/string">
							<xsl:if test="notification_data/request/selected_inventory_type='ITEM'">
								<p style="{$rowStyle}">
									<strong>@@alt_call_number@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/display_alt_call_numbers/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
							<xsl:if test="notification_data/request/selected_inventory_type='HOLDING'">
								<p style="{$rowStyle}">
									<strong>@@alt_call_number@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/display_alt_call_numbers/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
							<xsl:if test="notification_data/request/selected_inventory_type='VIRTUAL_HOLDING'">
								<p style="{$rowStyle}">
									<strong>@@alt_call_number@@: </strong>
									<xsl:for-each select="notification_data/phys_item_display/display_alt_call_numbers/string">
										<xsl:value-of select="."/>&#160; </xsl:for-each>
								</p>
							</xsl:if>
						</xsl:if>
						<xsl:if test="notification_data/request/chapter_article_title != ''">
							<p style="{$rowStyle}">
								<strong>@@enum_h@@: </strong>
								<xsl:value-of select="notification_data/request/chapter_article_title"/>, pp. <xsl:value-of select="notification_data/request/pages"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/request/system_notes != ''">
							<p style="{$rowStyle}">
								<strong>@@system_notes@@: </strong>
								<xsl:value-of select="notification_data/request/system_notes"/>
							</p>
						</xsl:if>
						<!--For RS Digitization requests going through the default digitization department-->
						<xsl:if test="(notification_data/request/note != '') and (notification_data/request_type='Ship digitally')">
							<!-- Uses $request_metadata_string declared above (declaring it twice is an XSLT error) -->
							<xsl:variable name="title_string" select="substring-after($request_metadata_string, 'dc:title&gt;')"/>
							<xsl:variable name="title" select="substring-before($title_string, '&lt;/dc:title')"/>
							<xsl:variable name="chapterTitle_string" select="substring-after($request_metadata_string, 'dc:rlterms_chapter_title&gt;')"/>
							<xsl:variable name="chapterTitle" select="substring-before($chapterTitle_string, '&lt;/dc:rlterms_chapter_title')"/>
							<xsl:variable name="chapterNumber_string" select="substring-after($request_metadata_string, 'dc:rlterms_chapter&gt;')"/>
							<xsl:variable name="chapterNumber" select="substring-before($chapterNumber_string, '&lt;/dc:rlterms_chapter')"/>
							<xsl:variable name="author_string" select="substring-after($request_metadata_string, 'dc:creator&gt;')"/>
							<xsl:variable name="author" select="substring-before($author_string, '&lt;/dc:creator')"/>
							<xsl:variable name="date_string" select="substring-after($request_metadata_string, 'dc:date&gt;')"/>
							<xsl:variable name="date" select="substring-before($date_string, '&lt;/dc:date')"/>
							<xsl:variable name="volume_string" select="substring-after($request_metadata_string, 'dc:rlterms_volumePartNumber&gt;')"/>
							<xsl:variable name="volume" select="substring-before($volume_string, '&lt;/dc:rlterms_volumePartNumber')"/>
							<xsl:variable name="pages_string" select="substring-after($request_metadata_string, 'dc:rlterms_pages&gt;')"/>
							<xsl:variable name="pages" select="substring-before($pages_string, '&lt;/dc:rlterms_pages')"/>
							<xsl:if test="$title != ''">
								<p style="{$rowStyle}">
									<strong>Article/Book Title: </strong>
									<xsl:value-of select="$title"/>
								</p>
							</xsl:if>
							<xsl:if test="$chapterTitle != ''">
								<p style="{$rowStyle}">
									<strong>Chapter Title: </strong>
									<xsl:value-of select="$chapterTitle"/>
								</p>
							</xsl:if>
							<xsl:if test="$chapterNumber != ''">
								<p style="{$rowStyle}">
									<strong>Chapter Number: </strong>
									<xsl:value-of select="$chapterNumber"/>
								</p>
							</xsl:if>
							<xsl:if test="$author != ''">
								<p style="{$rowStyle}">
									<strong>Author: </strong>
									<xsl:value-of select="$author"/>
								</p>
							</xsl:if>
							<xsl:if test="$date != ''">
								<p style="{$rowStyle}">
									<strong>Year: </strong>
									<xsl:value-of select="$date"/>
								</p>
							</xsl:if>
							<xsl:if test="$volume != ''">
								<p style="{$rowStyle}">
									<strong>Volume: </strong>
									<xsl:value-of select="$volume"/>
								</p>
							</xsl:if>
							<xsl:if test="$pages != ''">
								<p style="{$rowStyle}">
									<strong>Pages: </strong>
									<xsl:value-of select="$pages"/>
								</p>
							</xsl:if>
						</xsl:if>
						<xsl:if test="notification_data/incoming_request/note != ''">
							<p style="{$rowStyle}">
								<strong>Request note: </strong>
								<xsl:value-of select="notification_data/incoming_request/note"/>
							</p>
						</xsl:if>
						<xsl:if test="notification_data/request_type='Ship digitally'">
							<p style="{$rowStyle}">
								<strong>This material may be protected by copyright law (Title 17 U.S. Code)</strong>
							</p>
						</xsl:if>
						<!-- Return To / Ship To boxes -->
						<div style="margin:10px 0 0 0;">
							<!--Rapido-->
							<xsl:if test="notification_data/request_type='Ship physically' and notification_data/incoming_request/rapido_request='true'">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox"/>
							</xsl:if>
							<!--RapidILL-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and (notification_data/request_type='Ship physically') and (contains(notification_data/incoming_request/partner_code, '_RAPID')))">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox">
									<xsl:with-param name="cityOnlyIfPresent" select="true()"/>
								</xsl:call-template>
							</xsl:if>
							<!--Hybrid Pod, 01SUNY partner code-->
							<xsl:if test="((notification_data/incoming_request/rapido_request='false') and (notification_data/request_type='Ship physically') and (contains(notification_data/incoming_request/partner_code, '01SUNY')))">
								<xsl:call-template name="returnToBox"/>
								<xsl:call-template name="partnerShipToBox"/>
							</xsl:if>
						</div>
					</div>
				</div>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

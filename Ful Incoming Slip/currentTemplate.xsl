<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:variable name="counter" select="0"/>
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<!-- Spacing between lines in the simple slip (replaces cellpadding="5") -->
	<xsl:variable name="rowStyle">margin:0 0 10px 0;</xsl:variable>
	<!-- Spacing after each item in the simple slip's item list -->
	<xsl:variable name="itemStyle">margin:10px 0 15px 0;</xsl:variable>
	<!-- Tight lines in the pick slip (the old 45% tables had no cellpadding) -->
	<xsl:variable name="fieldStyle">margin:0;</xsl:variable>
	<!-- Boxed call number lines -->
	<xsl:variable name="boxStyle">margin:0; padding:2px; border:1px solid black;</xsl:variable>
	<!-- Bordered Return To / Ship To address boxes -->
	<xsl:variable name="addressBoxStyle">font-size:16px; width:500px; border:1px solid black; padding:2px;</xsl:variable>
	<!-- Name, Pickup Location and Ship To headings: h1 for navigation, sized and spaced like an h3 -->
	<xsl:variable name="headingStyle">font-size:1.5em; margin:.83em 0;</xsl:variable>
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
			<xsl:with-param name="line" select="notification_data/incoming_request/external_request_id"/>
			<xsl:with-param name="label" select="'Bibliographic Information:'"/>
		</xsl:call-template>
	</xsl:template>
	<xsl:template match="/">
		<xsl:choose>
			<!-- ===================== Simple slip (no group qualifier) ===================== -->
			<xsl:when test="notification_data/group_qualifier=''">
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
								<p style="{$rowStyle}">
									<b>@@supplied_to@@: </b>
									<xsl:value-of select="notification_data/partner_name"/>
								</p>
								<p style="{$rowStyle}">
									<b>@@borrower_reference@@: </b>
									<xsl:call-template name="id-info-hdr"/>
								</p>
								<p style="{$rowStyle}">
									<b>@@my_id@@: </b>
									<img src="externalId.png" alt="externalId"/>
								</p>
								<p style="{$rowStyle}">
									<b>@@format@@: </b>
									<xsl:value-of select="notification_data/incoming_request/format"/>
								</p>
								<xsl:if test="notification_data/incoming_request/needed_by_dummy/full_date">
									<p style="{$rowStyle}">
										<b>@@date_needed_by@@: </b>
										<xsl:value-of select="notification_data/incoming_request/needed_by"/>
									</p>
								</xsl:if>
								<xsl:if test="notification_data/incoming_request/note">
									<p style="{$rowStyle}">
										<b>@@request_note@@: </b>
										<xsl:value-of select="notification_data/incoming_request/note"/>
									</p>
								</xsl:if>
								<xsl:if test="notification_data/incoming_request/requester_email">
									<p style="{$rowStyle}">
										<b>@@requester_email@@: </b>
										<xsl:value-of select="notification_data/incoming_request/requester_email"/>
									</p>
								</xsl:if>
								<xsl:if test="notification_data/assignee != ''">
									<p style="{$rowStyle}">
										<b>@@assignee@@: </b>
										<xsl:value-of select="notification_data/assignee"/>
									</p>
								</xsl:if>
								<xsl:if test="notification_data/level_of_service !=''">
									<p style="{$rowStyle}">
										<b>@@level_of_service@@: </b>
										<xsl:value-of select="notification_data/level_of_service"/>
									</p>
								</xsl:if>
								<xsl:for-each select="notification_data/items/physical_item_display_for_printing">
									<div style="{$itemStyle}">
										<p style="{$rowStyle}">
											<b>@@item_barcode@@: </b>
											<img src="cid:{concat(concat('Barcode',position()),'.png')}" alt="{concat('Barcode',position())}"/>
										</p>
										<p style="{$rowStyle}">
											<xsl:value-of select="title"/>
										</p>
										<p style="{$rowStyle}">
											<b>@@library@@: </b>
											<xsl:value-of select="library_name"/>
										</p>
										<p style="{$rowStyle}">
											<b>@@location@@: </b>
											<xsl:value-of select="location_name"/>
										</p>
										<xsl:if test="call_number">
											<p style="{$rowStyle}">
												<b>@@call_number@@: </b>
												<xsl:value-of select="call_number"/>
											</p>
										</xsl:if>
										<xsl:if test="shelving_location/string">
											<p style="{$rowStyle}">
												<b>@@shelving_location_for_item@@: </b>
												<xsl:for-each select="shelving_location/string">
													<xsl:value-of select="."/>&#160; </xsl:for-each>
											</p>
										</xsl:if>
									</div>
								</xsl:for-each>
							</div>
						</div>
						<xsl:call-template name="lastFooter"/>
						<!-- footer.xsl -->
					</body>
				</html>
			</xsl:when>
			<!-- ===================== Pick slip (with group qualifier) ===================== -->
			<xsl:otherwise>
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
					</head>
					<body>
						<div class="messageArea">
							<!-- The slip is kept to 45% of the page width, as the old tables were -->
							<div class="messageBody" style="width:45%;">
								<!-- Patron name, pickup location and Ship To routing -->
								<xsl:if test="notification_data/partner_name != ''">
									<xsl:variable name="noteline" select="notification_data/incoming_request/note"/>
									<xsl:variable name="notepart1" select="substring-after($noteline, '||')"/>
									<xsl:variable name="fullname" select="substring-before($notepart1, '||')"/>
									<xsl:variable name="notepart2" select="substring-after($notepart1, '||')"/>
									<xsl:variable name="libraryname" select="substring-after($notepart2, '||')"/>
									<h1 style="{$headingStyle}">
										<strong>
											<xsl:value-of select="$fullname"/>
										</strong>
									</h1>
									<xsl:if test="$libraryname != ''">
										<h1 style="{$headingStyle}">
											<strong>Pickup Location: <xsl:value-of select="$libraryname"/>
											</strong>
										</h1>
									</xsl:if>
									<xsl:choose>
										<xsl:when test="notification_data/partner_name='CC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: CLARK - Clark College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='CCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: CLCKM - Clackamas Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Chemeketa') or notification_data/partner_name='CHEMEK'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: CHEMEK - Chemeketa Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='COCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: COCC - Central Oregon Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Central Washington') or notification_data/partner_name='CWU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: CWU - Central Washington University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='EOU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: EOU - Eastern Oregon University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Evergreen State') or notification_data/partner_name='EVSC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: TESC - The Evergreen State College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='EWU JFK'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: EWU - Eastern Washington University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='GFOX_MLRC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: GFOX - George Fox University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='GONZ'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: GONZ - Gonzaga University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='LANECC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: LANE - Lane Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='LCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: LEWIS - Lewis &amp; Clark College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='LCC_Law'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: LEWIS - Lewis &amp; Clark College</strong>
											</h1>
											<h1 style="{$headingStyle}">
												<strong>Pickup Location: Boley Law Library</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='McMinnville' or $libraryname='OCE via Mail'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: LINF-MAC - Linfield University McMinnville</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Portland' and contains(notification_data/partner_name, 'LINF')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: LINF-PDX - Linfield University Portland</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='MHCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: MHCC - Mt. Hood Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Oregon Health') or notification_data/partner_name='OHSU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OHSU - Oregon Health &amp; Science University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Klamath Falls Library'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OIT-KFLS - Oregon Tech Klamath Falls</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Portland-Metro Library'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OIT-PM - Oregon Tech Portland Metro</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Personal Delivery'and contains(notification_data/partner_name, 'OSU')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OSU-COR - Oregon State University Corvallis</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname=' Valley Library-Corvallis' or notification_data/partner_name='OSU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OSU-COR - Oregon State University Corvallis</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='OSU-Cascades Library-Bend' or notification_data/partner_name='OSU_BEND'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OSU-BEND - Oregon State University Cascades</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Guin Library-Newport' or notification_data/partner_name='OSU_NEWPORT'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: OSU-NEWP - Oregon State University Newport</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Rock Creek') or notification_data/partner_name='PCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: PCC - Portland Community College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'PSU')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: PSU - Portland State University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Eugene' or $libraryname='Forest Grove' or $libraryname='Woodburn'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: PU-FG - Pacific University Forest Grove</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Hillsboro'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: PU-HILS - Pacific University Hillsboro</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains (notification_data/partner_name, 'Reed') or notification_data/partner_name='REED'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: REED - Reed College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='SEAU_LEMIEUX' or notification_data/partner_name='SEAU_LAW'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: SEAU - Seattle University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Hannon Library' or contains(notification_data/partner_name, 'Southern Oregon')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: SOU - Southern Oregon University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Medford - RCC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: RCC - Rogue Community College/SOU</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='SPU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: SPU - Seattle Pacific University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='STMU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: STMU - Saint Martin's University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'UI ') or contains(notification_data/partner_name, 'UID')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UI - University of Idaho</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='UO' and contains($libraryname, 'Delivery')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UO-EUG - University of Oregon Eugene</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Design Library' or $libraryname='John E. Jaqua Law Library' or $libraryname='Knight Library' or $libraryname='Mathematics Library' or $libraryname='Price Science Commons and Research Library'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UO-EUG - University of Oregon Eugene</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Knight Library')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UO-EUG - University of Oregon Eugene</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='UO Portland Library'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UO-PDX - University of Oregon Portland</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='UPORT'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UPORT - University of Portland</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='UPUGS'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UPUGS - University of Puget Sound</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='UW'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: UW - University of Washington</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='PML' or $libraryname='Billings' or $libraryname='Missoula'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WALLA - Walla Walla University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Portland' and contains(notification_data/partner_name, 'WALLA')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WPU - Warner Pacific University / 
						<br/>(Participating) Walla Walla University - School of Nursing</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='WHITC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WHITC - Whitman College</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='WOU' or contains(notification_data/partner_name, 'Western Oregon')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WOU - Western Oregon University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='WPC'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WPU - Warner Pacific University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains($libraryname, 'Pullman') or $libraryname='WSU Global Campus Delivery' or $libraryname='WSU Extension Office Delivery' or $libraryname='Owen Science and Engineering Library' or $libraryname='Kemble Stout Music Listening Library' or $libraryname='Holland and Terrell Libraries' or $libraryname='Everett Campus Delivery'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-PUL - Washington State University Pullman</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Holland')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-PUL - Washington State University Pullman</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='WSU Health Sciences Library' or $libraryname='Nursing@Yakima Summit Location'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-SPOK - Washington State University Spokane</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'WSU Health')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-SPOK - Washington State University Spokane</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Tri-Cities Library' or $libraryname='Tri-Cities Office Delivery'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-TRI - Washington State University TriCities</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Tri-Cities')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-TRI - Washington State University TriCities</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='Vancouver Library' or $libraryname='Vancouver Office Delivery'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-VAN - Washington State University Vancouver</strong>
											</h1>
										</xsl:when>
										<xsl:when test="contains(notification_data/partner_name, 'Vancouver')">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WSU-VAN - Washington State University Vancouver</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='MOH' or $libraryname='WU LAW'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WILL - Willamette University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="$libraryname='PNCA'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: PNCA - PNW College of Art/Willamette University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='WW'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WWORTH - Whitworth University</strong>
											</h1>
										</xsl:when>
										<xsl:when test="notification_data/partner_name='WWU'">
											<h1 style="{$headingStyle}">
												<strong>Ship To: WWU - Western Washington University</strong>
											</h1>
										</xsl:when>
										<!--This says if none of the above tests are triggered, print the partner code from the XML in the Ship To: line -->
										<xsl:otherwise>
											<h1 style="{$headingStyle}">
												<strong>Ship To: <xsl:value-of select="notification_data/partner_name"/>
												</strong>
											</h1>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:if>
								<xsl:if test="notification_data/incoming_request/format='PHYSICAL' ">
									<xsl:if test="notification_data/pod_name !=''">
										<p style="{$fieldStyle}">
											<b>Pod:&#160;</b>
											<xsl:value-of select="notification_data/pod_name"/>
										</p>
									</xsl:if>
								</xsl:if>
								<!-- Logo, letter name and date -->
								<xsl:call-template name="head"/>
								<!-- header.xsl -->
								<!--Book-->
								<xsl:if test="notification_data/incoming_request/format='PHYSICAL' ">
									<div style="margin:5px 0 15px 0;">
										<p style="{$fieldStyle}">
											<b>Library:&#160;</b>
											<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/library_name"/>
										</p>
										<p style="{$fieldStyle}">
											<b>@@location@@:&#160;</b>
											<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/location_name"/>
										</p>
										<p style="{$boxStyle}">
											<b>@@call_number@@:&#160;</b>
											<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/call_number"/>
										</p>
										<p style="{$fieldStyle}">
											<b>Barcode:&#160;</b>
											<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/barcode"/>
										</p>
										<p style="{$fieldStyle}">
											<b>Title:&#160;</b>
											<xsl:value-of select="substring(notification_data/metadata/title, 1, 100)"/>
										</p>
										<xsl:if test="not(notification_data/metadata/author='')">
											<p style="{$fieldStyle}">
												<b>Author:&#160;</b>
												<xsl:value-of select="substring(notification_data/metadata/author, 1, 100)"/>
											</p>
										</xsl:if>
										<xsl:if test="not(notification_data/metadata/volume='')">
											<p style="{$fieldStyle}">
												<b>@@volume@@:&#160;</b>
												<xsl:value-of select="notification_data/metadata/volume"/>
											</p>
										</xsl:if>
										<xsl:if test="notification_data/incoming_request/note != ''">
											<p style="{$fieldStyle}">
												<b>Note: </b>
												<xsl:value-of select="notification_data/incoming_request/note"/>
											</p>
										</xsl:if>
									</div>
									<xsl:if test="notification_data/group_qualifier != ''">
										<div style="margin:0 0 20px 0;">
											<img src="cid:group_qualifier.png" alt="group_qualifier"/>
										</div>
									</xsl:if>
									<xsl:choose>
										<xsl:when test="(notification_data/partner_system_type!='ALMA')">
											<p style="{$fieldStyle}">
												<b>@@Title@@:&#160;</b>
												<xsl:value-of select="substring(notification_data/metadata/title, 1, 100)"/>
											</p>
											<p style="margin:0 0 5px 0;">
												<b>@@external_identifier@@:&#160;</b>
												<xsl:value-of select="notification_data/group_qualifier"/>
											</p>
											<!-- Return To box -->
											<div style="{$addressBoxStyle}">
												<span style="font-size:small;">Return To: </span>
												<div style="text-align:center; font-weight:bold; margin:1em 0;">
													<div>
														<xsl:value-of select="notification_data/organization_unit/name"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/address1"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/address2"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/address3"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/address4"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/address5"/>
													</div>
													<div>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/city"/>
														<xsl:text>, </xsl:text>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/state"/>
														<xsl:text> </xsl:text>
														<xsl:value-of select="notification_data/items/physical_item_display_for_printing/owning_library_details/postal_code"/>
													</div>
												</div>
											</div>
											<!-- Ship To box: from the borrowing library address -->
											<xsl:if test="notification_data/borrowing_library_address !=''">
												<div style="{$addressBoxStyle} border-top:none;">
													<span style="font-size:small;">Ship To:</span>
													<div style="text-align:center; font-weight:bold; margin:1em 0;">
														<div>
															<xsl:value-of select="notification_data/partner_name"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/line1"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/line2"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/line3"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/line4"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/line5"/>
														</div>
														<div>
															<xsl:value-of select="notification_data/borrowing_library_address/city"/>
															<xsl:text>, </xsl:text>
															<xsl:value-of select="notification_data/borrowing_library_address/state_province"/>
															<xsl:text> </xsl:text>
															<xsl:value-of select="notification_data/borrowing_library_address/postal_code"/>
														</div>
													</div>
												</div>
											</xsl:if>
											<!-- Ship To box: no borrowing library address, so split the contact address on its commas -->
											<xsl:if test="notification_data/borrowing_library_address =''">
												<div style="{$addressBoxStyle} border-top:none;">
													<span style="font-size:small;">Ship To:</span>
													<!--
Examples of contact_address strings

Interlibrary Loan &amp; Library Express, Zimmerman Library, University of New Mexico, 1900 Roma Ave NE, Albuquerque, NM 87131-0001 , (5 internal commas)
UT Libraries - Interlibrary Services, 101 E 21st STOP S5463, First Floor Dock, Austin, TX 78712-1492 (4 internal commas)
Blake's office, 123 Library Lane, Pullman, WA 99163 (3 internal commas)
Blake's office, Pullman, WA 99163 (2 internal commas)
-->
													<xsl:variable name="rapidAddress" select="normalize-space(notification_data/incoming_request/contact_address)"/>
													<xsl:variable name="raPart1" select="substring-before($rapidAddress, ',')"/>
													<xsl:variable name="raPart2" select="substring-after($rapidAddress, ',')"/>
													<xsl:variable name="raPart3" select="substring-before($raPart2, ',')"/>
													<xsl:variable name="raPart4" select="substring-after($raPart2, ',')"/>
													<xsl:variable name="raPart5" select="substring-before($raPart4, ',')"/>
													<xsl:variable name="raPart6" select="substring-after($raPart4, ',')"/>
													<xsl:variable name="raPart7" select="substring-before($raPart6, ',')"/>
													<xsl:variable name="raPart8" select="substring-after($raPart6, ',')"/>
													<xsl:variable name="raPart9" select="substring-before($raPart8, ',')"/>
													<xsl:variable name="raPart10" select="substring-after($raPart8, ',')"/>
													<div style="text-align:center; font-weight:bold; margin:1em 0;">
														<div>
															<xsl:value-of select="notification_data/partner_name"/>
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
																	<xsl:value-of select="$raPart8"/>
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
																	<xsl:value-of select="$raPart6"/>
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
																	<xsl:value-of select="$raPart4"/>
																</div>
															</xsl:when>
															<xsl:when test="(($raPart10 = '') and ($raPart8 = '') and ($raPart6 ='') and ($raPart4 != ''))">
																<div>
																	<xsl:value-of select="$raPart1"/>
																</div>
																<div>
																	<xsl:value-of select="$raPart2"/>
																</div>
															</xsl:when>
															<xsl:otherwise>
																<div>
																	<xsl:value-of select="notification_data/incoming_request/contact_address"/>
																</div>
															</xsl:otherwise>
														</xsl:choose>
													</div>
												</div>
											</xsl:if>
										</xsl:when>
										<xsl:otherwise>
											<!-- Home Library -->
											<xsl:if test="(notification_data/organization_unit/description='ADD YOUR DESCRIPTION HERE')">
												<div style="text-align:center;">
													<div>
														<b>Supplied By</b>
													</div>
													<div>
														<img src="ADD THE URL FOR YOUR LOGO HERE"/>
													</div>
												</div>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:if>
								<!--Article-->
								<xsl:if test="notification_data/incoming_request/format='DIGITAL' ">
									<xsl:if test="notification_data/metadata/material_type='Article' ">
										<xsl:if test="notification_data/partner_name">
											<div style="margin:5px 0;">
												<img src="cid:externalId.png" alt="externalId"/>
											</div>
										</xsl:if>
										<div>
											<xsl:if test="not(notification_data/metadata/journal_title='')">
												<p style="{$fieldStyle}">
													<b>@@journal_title@@:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/journal_title, 1, 100)"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/normalized_title='')">
												<p style="{$fieldStyle}">
													<b>Article Title:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/normalized_title, 1, 100)"/>
												</p>
											</xsl:if>
											<!--Workaround to alert staff when non-matched holdings result in Alma selecting a Related Record for an Article request-->
											<!--Define variables-->
											<xsl:variable name="material-type" select="notification_data/items/physical_item_display_for_printing/material_type"/>
											<!--No need to display Paging Title unless it is a book-->
											<xsl:if test="not(notification_data/items/physical_item_display_for_printing/title='') and ($material-type = 'BOOK')">
												<p style="{$fieldStyle}">
													<b>Paging Title:&#160;</b>
													<xsl:value-of select="substring(notification_data/items/physical_item_display_for_printing/title, 1, 100)"/>
												</p>
											</xsl:if>
											<!--Define variables-->
											<xsl:variable name="metadata-title" select="notification_data/metadata/title"/>
											<xsl:variable name="paging-title" select="notification_data/items/physical_item_display_for_printing/title"/>
											<!--Test whether there is a mismatch between the requested title and the supplied title, but only if the supplied material type is BOOK-->
											<xsl:if test="not($metadata-title = $paging-title) and ($material-type = 'BOOK')">
												<!--If there is a mismatch, print an alert for staff-->
												<p style="{$boxStyle} margin:1em 0;">
													<b>Alert! the Article Title and the Paging Title do not match!</b>
												</p>
											</xsl:if>
											<!--End workaround-->
											<p style="{$fieldStyle}">
												<b>Author:&#160;</b>
												<xsl:value-of select="substring(notification_data/metadata/author, 1, 100)"/>
											</p>
											<xsl:if test="not(notification_data/metadata/publication_date='')">
												<p style="{$fieldStyle}">
													<b>@@year@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/publication_date"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/volume='')">
												<p style="{$fieldStyle}">
													<b>@@volume@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/volume"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/issue='')">
												<p style="{$fieldStyle}">
													<b>@@issue@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/issue"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/pages='')">
												<p style="{$fieldStyle}">
													<b>@@pages@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/pages"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/issn='')">
												<p style="{$fieldStyle}">
													<b>ISSN:&#160;</b>
													<xsl:value-of select="notification_data/metadata/issn"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/oclc_number='')">
												<p style="{$fieldStyle}">
													<b>OCLC#:&#160;</b>
													<xsl:value-of select="notification_data/metadata/oclc_number"/>
												</p>
											</xsl:if>
											<div style="margin:1em 0 0 0;">
												<xsl:variable name="unique-holdings" select="//summary_holding[not(.=preceding::summary_holding)]"/>
												<xsl:variable name="unique-statement" select="//summary_holding[not(.=preceding::summary_holding)] | //call_number[not(.=preceding::call_number)] | //location_name[not(.=preceding::location_name)]"/>
												<xsl:if test="count($unique-holdings[2]) = 1">
													<b>Alert! Check for correct location and call number:</b>
													<br/>
													<xsl:for-each select="$unique-statement">
														<xsl:value-of select="."/>
														<br/>
													</xsl:for-each>
													<br/>
												</xsl:if>
											</div>
											<xsl:if test="notification_data/items/physical_item_display_for_printing/available_items/available_item/call_number">
												<p style="{$boxStyle}">
													<b>@@call_number@@:&#160;</b>
													<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/call_number"/>
												</p>
											</xsl:if>
											<xsl:if test="notification_data/items/physical_item_display_for_printing/available_items/available_item/location_name">
												<p style="{$fieldStyle}">
													<b>@@location@@:&#160;</b>
													<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/location_name"/>
												</p>
											</xsl:if>
											<xsl:if test="(notification_data/items='')">
												<p style="margin:0; font-size:20px;">ELECTRONIC</p>
											</xsl:if>
										</div>
										<div style="margin:2em 0 5px 0;">
											<img src="cid:resource_sharing_request_id.png"/>
										</div>
									</xsl:if>
									<!--Book Chapter-->
									<xsl:if test="notification_data/metadata/material_type='Book' ">
										<xsl:if test="notification_data/partner_name">
											<div style="margin:5px 0;">
												<img src="cid:externalId.png" alt="externalId"/>
											</div>
										</xsl:if>
										<div style="margin:1em 0 0 0;">
											<p style="{$fieldStyle}">
												<b>Library:&#160;</b>
												<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/library_name"/>
											</p>
											<p style="{$fieldStyle}">
												<b>@@location@@:&#160;</b>
												<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/location_name"/>
											</p>
											<p style="{$boxStyle}">
												<b>@@call_number@@:&#160;</b>
												<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/call_number"/>
											</p>
											<p style="{$fieldStyle}">
												<b>Barcode:&#160;</b>
												<xsl:value-of select="notification_data/items/physical_item_display_for_printing/available_items/available_item/barcode"/>
											</p>
											<xsl:if test="not(notification_data/metadata/title='')">
												<p style="{$fieldStyle}">
													<b>Book Title:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/title, 1, 100)"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/chapter='')">
												<p style="{$fieldStyle}">
													<b>@@chapter_title@@:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/chapter, 1, 100)"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/chapter_title='')">
												<p style="{$fieldStyle}">
													<b>@@chapter_title@@:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/chapter_title, 1, 100)"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/chapter_author='')">
												<p style="{$fieldStyle}">
													<b>@@chapter_author@@:&#160;</b>
													<xsl:value-of select="substring(notification_data/metadata/chapter_author, 1, 100)"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/volume='')">
												<p style="{$fieldStyle}">
													<b>@@volume@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/volume"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/items/physical_item_display_for_printing/publication_date='')">
												<p style="{$fieldStyle}">
													<b>@@year@@:&#160;</b>
													<xsl:value-of select="notification_data/items/physical_item_display_for_printing/publication_date"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/pages='')">
												<p style="{$fieldStyle}">
													<b>@@pages@@:&#160;</b>
													<xsl:value-of select="notification_data/metadata/pages"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/isbn='')">
												<p style="{$fieldStyle}">
													<b>ISBN:&#160;</b>
													<xsl:value-of select="notification_data/metadata/isbn"/>
												</p>
											</xsl:if>
											<xsl:if test="not(notification_data/metadata/oclc_number='')">
												<p style="{$fieldStyle}">
													<b>OCLC#:&#160;</b>
													<xsl:value-of select="notification_data/metadata/oclc_number"/>
												</p>
											</xsl:if>
											<xsl:if test="(notification_data/incoming_request/format='DIGITAL')">
												<div style="margin:1em 0 0 0;">
													<!--    <xsl:variable name="unique-library" select="//physical_item_display_for_printing[not(.=preceding::physical_item_display_for_printing)]"/> -->
													<xsl:variable name="unique-libcode" select="//physical_item_display_for_printing/available_items/available_item/library_code[not(.=preceding::physical_item_display_for_printing/available_items/available_item/library_code)]"/>
													<xsl:variable name="unique-libname" select="//physical_item_display_for_printing/available_items/available_item/library_name[not(.=preceding::physical_item_display_for_printing/available_items/available_item/library_name)]"/>
													<xsl:if test="count($unique-libcode[2]) = 1">
														<!--	    <xsl:if test="($unique-libcode[1] = 'hollterr') and (($unique-libcode[2] = 'rpoint') or ($unique-libcode[2] = 'tricities') or ($unique-libcode[2] = 'vancouver'))"> -->
														<!--	        <xsl:if test="($unique-libcode[1] = 'hollterr') and not($unique-libcode[2] = 'hollterr')"> -->
														<b>Alert! Check to see if this request has already been filled by:</b>
														<br/>
														<xsl:for-each select="$unique-libname">
															<xsl:value-of select="."/>
															<br/>
														</xsl:for-each>
														<br/>
														<!--	        </xsl:if> -->
													</xsl:if>
												</div>
												<p style="margin:0; font-size:20px;">ELECTRONIC</p>
											</xsl:if>
										</div>
										<div style="margin:2em 0 5px 0;">
											<img src="cid:resource_sharing_request_id.png"/>
										</div>
									</xsl:if>
									<p style="margin:1em 0 0 0; font-size:x-small;">This material may be protected by copyright law (Title 17 U.S. Code)</p>
								</xsl:if>
							</div>
						</div>
					</body>
				</html>
			</xsl:otherwise>
		</xsl:choose>
		<!--Original code till end-->
	</xsl:template>
</xsl:stylesheet>

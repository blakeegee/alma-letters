<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="head">
		<!-- Header without tables. Logo on its own line; letter name on the left and date on the right underneath.-->
		<!-- Summit partner codes, used for both the logo and the letter name -->
		<xsl:variable name="isSummitPartner" select="(notification_data/incoming_request/partner_code='CC') or (notification_data/incoming_request/partner_code='CCC') or (notification_data/incoming_request/partner_code='CHEMEK') or (notification_data/incoming_request/partner_code='COCC') or (notification_data/incoming_request/partner_code='CWU') or (notification_data/incoming_request/partner_code='Central Washington University - Brooks Library') or (notification_data/incoming_request/partner_code='EOU') or (notification_data/incoming_request/partner_code='EVSC') or (notification_data/incoming_request/partner_code='EWU') or (notification_data/incoming_request/partner_code='Evergreen State College -  Olympia Campus Library') or (notification_data/incoming_request/partner_code='GFOX_MLRC') or (notification_data/incoming_request/partner_code='GFOX_PCL') or (notification_data/incoming_request/partner_code='GONZ') or (notification_data/incoming_request/partner_code='LANECC') or (notification_data/incoming_request/partner_code='LCC') or (notification_data/incoming_request/partner_code='LINF_MAC') or (notification_data/incoming_request/partner_code='LINF_PDX') or (notification_data/incoming_request/partner_code='MHCC') or (notification_data/incoming_request/partner_code='OHSU') or (notification_data/incoming_request/partner_code='OIT_KFLS') or (notification_data/incoming_request/partner_code='OIT_WILS') or (notification_data/incoming_request/partner_code='OSU') or (notification_data/incoming_request/partner_code='Oregon Health and Science University - OHSU Library') or (notification_data/incoming_request/partner_code='PCC') or (notification_data/incoming_request/partner_code='PSU') or (notification_data/incoming_request/partner_code='PU_FG') or (notification_data/incoming_request/partner_code='PU_HPC') or (notification_data/incoming_request/partner_code='Portland Community College - Rock Creek') or (notification_data/incoming_request/partner_code='Portland State University - PSU Library') or (notification_data/incoming_request/partner_code='REED') or (notification_data/incoming_request/partner_code='SEAU_LAW') or (notification_data/incoming_request/partner_code='SEAU_LEMIEUX') or (notification_data/incoming_request/partner_code='SOU_RCCM') or (notification_data/incoming_request/partner_code='SOU_SOU') or (notification_data/incoming_request/partner_code='SPU') or (notification_data/incoming_request/partner_code='STMU') or (notification_data/incoming_request/partner_code='Southern Oregon University - Hannon Library') or (notification_data/incoming_request/partner_code='UID_LAW') or (notification_data/incoming_request/partner_code='UID_MAIN') or (notification_data/incoming_request/partner_code='UO') or (notification_data/incoming_request/partner_code='UPORT') or (notification_data/incoming_request/partner_code='UPUGS') or (notification_data/incoming_request/partner_code='UW') or (notification_data/incoming_request/partner_code='University of Oregon - Knight Library') or (notification_data/incoming_request/partner_code='WALLA_PETERSON') or (notification_data/incoming_request/partner_code='WALLA_PORTLAND') or (notification_data/incoming_request/partner_code='WHITC') or (notification_data/incoming_request/partner_code='WOU') or (notification_data/incoming_request/partner_code='WPC') or (notification_data/incoming_request/partner_code='WSU_HOLLTERR') or (notification_data/incoming_request/partner_code='WSU_RPOINT') or (notification_data/incoming_request/partner_code='WSU_TRICITIES') or (notification_data/incoming_request/partner_code='WSU_VANCOUVER') or (notification_data/incoming_request/partner_code='WU_LAW') or (notification_data/incoming_request/partner_code='WU_MOH') or (notification_data/incoming_request/partner_code='WU_PNCA') or (notification_data/incoming_request/partner_code='WWO') or (notification_data/incoming_request/partner_code='WWU')"/>
		<div>
			<xsl:attribute name="style">
				<xsl:call-template name="headerTableStyleCss"/>
				<!-- style.xsl -->
			</xsl:attribute>
			<!--LOGO INSERT-->
			<div>
				<xsl:attribute name="style">
					<xsl:call-template name="headerLogoStyleCss"/>
					<!-- style.xsl -->
					<xsl:text>padding:5px;</xsl:text>
				</xsl:attribute>
				<div id="mailHeader">
					<div id="logoContainer" class="alignLeft">
						<xsl:choose>
							<!--RS Sharing Module-->
							<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA')">
								<img src="https://www.orbiscascade.org/wp-content/uploads/2021/05/orbis_cascade_logo_215px.png" alt="Orbis Cascade logo"/>
							</xsl:when>
							<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">
								<img src="https://www.orbiscascade.org/wp-content/uploads/2021/05/orbis_cascade_logo_215px.png" alt="Orbis Cascade logo"/>
							</xsl:when>
							<!--Pick From Shelf-->
							<xsl:when test="(notification_data/request_type='Ship physically') and (notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">
								<img src="https://www.orbiscascade.org/wp-content/uploads/2021/05/orbis_cascade_logo_215px.png" alt="Orbis Cascade logo"/>
							</xsl:when>
							<xsl:when test="$isSummitPartner">
								<img src="https://www.orbiscascade.org/wp-content/uploads/2021/05/orbis_cascade_logo_215px.png" alt="Orbis Cascade logo"/>
							</xsl:when>
							<xsl:when test="notification_data/request_type='Ship digitally'">
								<img src="cid:logo.jpg" alt="WSU Libraries logo"/>
							</xsl:when>
							<!--Default Logo-->
							<xsl:otherwise>
								<img src="cid:logo.jpg" alt="WSU Libraries logo"/>
							</xsl:otherwise>
						</xsl:choose>
					</div>
				</div>
			</div>
			<!--LETTER NAME INSERT-->
			<div style="display:flex; justify-content:space-between; align-items:center; padding:5px;">
				<h1 style="margin:0;">
					<xsl:choose>
						<!--RS Sharing Module-->
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='ALMA')">Summit Request</xsl:when>
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">Summit Request</xsl:when>
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='true') and (notification_data/partner_system_type='RAPID')">RapidILL Request</xsl:when>
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name!='')">Rapido Request</xsl:when>
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='false') and (notification_data/partner_system_type='RAPID')">Rapid Returnable Request</xsl:when>
						<xsl:when test="(notification_data/general_data/letter_type='FulIncomingSlipLetter') and (notification_data/incoming_request/rapido_request='true') and (notification_data/partner_system_type='NGRS')">Local Digitization Request<br/>(Save these by the Internal ID)</xsl:when>
						<!--Pick From Shelf-->
						<xsl:when test="(notification_data/request_type='Ship physically') and (notification_data/incoming_request/rapido_request='true') and (notification_data/pod_name='OrCa')">Summit Request</xsl:when>
						<xsl:when test="((notification_data/request_type='Ship physically') and notification_data/incoming_request/rapido_request='true')">Rapido Request</xsl:when>
						<xsl:when test="$isSummitPartner">Summit Request</xsl:when>
						<xsl:when test="(notification_data/request_type='Ship physically') and (notification_data/incoming_request/rapido_request='false') and (contains(notification_data/incoming_request/partner_code, '01SUNY'))">Hybrid Pod Request</xsl:when>
						<xsl:when test="(notification_data/incoming_request/rapido_request='false') and (contains(notification_data/incoming_request/partner_code, '_RAPID'))">Rapid ILL Request</xsl:when>
						<!--Pick from Shelf-->
						<xsl:when test="((notification_data/general_data/letter_name='Resource Request Slip Letter') and (notification_data/request_type='Patron physical item request'))">Local Request</xsl:when>
						<xsl:when test="((notification_data/general_data/letter_name='Resource Request Slip Letter') and (notification_data/request_type='Patron digitization request'))">Local Digitization Request<br/>(Save these by the Internal ID)</xsl:when>
						<xsl:when test="((notification_data/general_data/letter_name='Resource Request Slip Letter') and (notification_data/request_type='Ship digitally'))">RS Digitization Request</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="notification_data/general_data/letter_name"/>
						</xsl:otherwise>
					</xsl:choose>
				</h1>
				<div style="text-align:right;">
					<xsl:value-of select="notification_data/general_data/current_date"/>
				</div>
			</div>
		</div>
	</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<!-- Recipient name and address, one line each. Each line only appears when it has data. -->

	<xsl:template name="senderReceiver">
		<div>
			<xsl:choose>
				<xsl:when test="notification_data/user_for_printing">
					<xsl:for-each select="notification_data/user_for_printing">
						<xsl:if test="normalize-space(name)">
							<p style="margin:0;">
								<xsl:call-template name="nameCase">
									<xsl:with-param name="text" select="name"/>
								</xsl:call-template>
							</p>
						</xsl:if>
						<xsl:if test="normalize-space(address1)">
							<p style="margin:0;"><xsl:value-of select="address1"/></p>
						</xsl:if>
						<xsl:if test="normalize-space(city) or normalize-space(state) or normalize-space(postal_code)">
							<p style="margin:0;">
								<xsl:value-of select="city"/>
								<xsl:if test="normalize-space(city) and normalize-space(state)">, </xsl:if>
								<xsl:value-of select="state"/>
								<xsl:if test="normalize-space(postal_code)">&#160;<xsl:value-of select="postal_code"/></xsl:if>
							</p>
						</xsl:if>
						<!--<p style="margin:0;"><xsl:value-of select="country"/></p>-->
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="notification_data/receivers/receiver/user">
					<!-- Same layout as above: "Last, First" / street / "City, ST 99999" -->
					<xsl:for-each select="notification_data/receivers/receiver/user">
						<xsl:if test="normalize-space(last_name) or normalize-space(first_name)">
							<p style="margin:0;">
								<xsl:call-template name="nameCase">
									<xsl:with-param name="text" select="last_name"/>
								</xsl:call-template>
								<xsl:if test="normalize-space(last_name) and normalize-space(first_name)">, </xsl:if>
								<xsl:call-template name="nameCase">
									<xsl:with-param name="text" select="first_name"/>
								</xsl:call-template>
							</p>
						</xsl:if>
						<xsl:for-each select="user_address_list/user_address[1]">
							<xsl:if test="normalize-space(line1)">
								<p style="margin:0;"><xsl:value-of select="line1"/></p>
							</xsl:if>
							<xsl:if test="normalize-space(line2)">
								<p style="margin:0;"><xsl:value-of select="line2"/></p>
							</xsl:if>
							<xsl:if test="normalize-space(city) or normalize-space(state_province) or normalize-space(postal_code)">
								<p style="margin:0;">
									<xsl:value-of select="city"/>
									<xsl:if test="normalize-space(city) and normalize-space(state_province)">, </xsl:if>
									<xsl:value-of select="state_province"/>
									<xsl:if test="normalize-space(postal_code)">&#160;<xsl:value-of select="postal_code"/></xsl:if>
								</p>
							</xsl:if>
							<!--<p style="margin:0;"><xsl:value-of select="country"/></p>-->
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:otherwise>
				</xsl:otherwise>
			</xsl:choose>
		</div>
	</xsl:template>
	<!-- Names that arrive in ALL CAPS are shown in normal case ("SONAWANE, BALASAHEB" -> "Sonawane, Balasaheb").
	     Names that already have lowercase letters (e.g. "McDonald") are left exactly as they are. -->
	<xsl:template name="nameCase">
		<xsl:param name="text"/>
		<xsl:variable name="upper">ABCDEFGHIJKLMNOPQRSTUVWXYZÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÑÒÓÔÕÖØÙÚÛÜÝ</xsl:variable>
		<xsl:variable name="lower">abcdefghijklmnopqrstuvwxyzàáâãäåæçèéêëìíîïñòóôõöøùúûüý</xsl:variable>
		<xsl:choose>
			<xsl:when test="translate($text, $lower, '') = $text">
				<xsl:call-template name="nameCaseWords">
					<xsl:with-param name="text" select="translate($text, $upper, $lower)"/>
					<xsl:with-param name="upper" select="$upper"/>
					<xsl:with-param name="lower" select="$lower"/>
					<xsl:with-param name="startOfWord" select="true()"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$text"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Capitalizes the first letter after a space, hyphen, apostrophe, comma or period -->
	<xsl:template name="nameCaseWords">
		<xsl:param name="text"/>
		<xsl:param name="upper"/>
		<xsl:param name="lower"/>
		<xsl:param name="startOfWord"/>
		<xsl:if test="string-length($text) &gt; 0">
			<xsl:variable name="ch" select="substring($text, 1, 1)"/>
			<xsl:choose>
				<xsl:when test="$startOfWord">
					<xsl:value-of select="translate($ch, $lower, $upper)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$ch"/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:call-template name="nameCaseWords">
				<xsl:with-param name="text" select="substring($text, 2)"/>
				<xsl:with-param name="upper" select="$upper"/>
				<xsl:with-param name="lower" select="$lower"/>
				<xsl:with-param name="startOfWord" select="contains(&quot; -',.&quot;, $ch)"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>

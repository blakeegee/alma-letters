<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="mailReason.xsl" />
<xsl:include href="footer.xsl" />
<xsl:include href="style.xsl" />
<xsl:include href="recordTitle.xsl" />
<xsl:template match="/">
	<html>
		<head>
		<xsl:call-template name="generalStyle" />
		</head>
			<body>
			<xsl:attribute name="style">
				<xsl:call-template name="bodyStyleCss" /> <!-- style.xsl -->
			</xsl:attribute>
				<xsl:call-template name="head" /> <!-- header.xsl -->
				<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->
				<!--<xsl:call-template name="toWhomIsConcerned" />--> <!-- mailReason.xsl -->
		<div class="messageArea">
				<div class="messageBody">
			<table cellspacing="0" cellpadding="5" border="0">
              <tr>
              	<td>
<br/>
<p>For information on returning library material, see <a href="https://libraries.wsu.edu/how-do-i/return-books/">How Do I Return Books or Other Items?</a>. Please remember to return your library materials before you leave WSU so you do not have any outstanding items on your account. For questions about renewals, please contact us at the link below.</p></td></tr>

<!--Summit Survey-->
<!--<xsl:if test="count(notification_data/item_loans/item_loan/location_name[contains(text(), 'Summit')]) &gt; 0">
<tr><td><strong>Beginning in January 2021, Summit materials may be renewed once. Please tell us what you think of this new option by responding to this <a href="https://forms.gle/ys62gpwxbimhZn348">three question survey.</a> Your responses will help us improve the service. </strong></td></tr>
</xsl:if>-->

<!--<p><b>Covid-19 Closure Updates</b></p>-->
<!--<p>We've automatically renewed most WSU-owned items for all faculty, staff, and students to September 27, 2021. 14-day juvenile material will be autorenewed until May 7, 2021. Summit, Interlibrary Loan, Reserves, equipment, media, and special collections were not automatically renewed. Please view due dates in your Search It account for your current loans.</p>-->
<!--<p><b>Pullman patrons:</b></p>-->
<!--<p>For Interlibrary Loan materials, you can request renewal through your ILLiad account or email libraries.ill@wsu.edu.</p>-->
<!--<p>You can renew Summit materials once in your Search It account. All patrons can return any Summit items to <a href="https://www.orbiscascade.org/member/">Summit libraries</a>, though some libraries may be closed.</p>-->
<!--<p>To return items by mail, please email us your current mailing address at libraries.ill@wsu.edu and we will send you a postage-paid address label.</p>-->
<!--<p>Pullman campus libraries are closed to the public at least through Spring Semester 2021.</p>-->
<!--<p>Feel free to return items in person if you are in Pullman: Holland &amp; Terrell has a book return slot available to the left of the entrance. Owen Library and the Animal Health Library have book drops located near their entrances. Any WSU items may be returned to any WSU campus library in the state.</p>-->
<!--<p><b>Vancouver, Tri Cities, or Spokane patrons:</b></p>-->
<!--<p>Please contact your library with any questions <a href="https://library.vancouver.wsu.edu/">WSU Vancouver Library</a>, <a href="https://tricities.wsu.edu/wsu-tri-cities-library/">WSU Tri-Cities Library</a>, or <a href="https://spokane.wsu.edu/library/">WSU Spokane Academic Library</a>.</p>-->

<tr><td>
<xsl:choose>
    <xsl:when test="/notification_data/short_loans='true'">
        <p>@@short_loans_message@@ Please note, overdue fines begin to accrue the first minute the item is late. Please direct inquiries about fines to <a href="https://libraries.wsu.edu/access-services/library-fines">https://libraries.wsu.edu/access-services/library-fines</a>.</p>
    </xsl:when>
    <xsl:otherwise>
        <p>@@message@@ Log into your account: <a href = "https://searchit.libraries.wsu.edu/primo-explore/account?vid=WSU">https://searchit.libraries.wsu.edu/primo-explore/account?vid=WSU</a>.</p>
    </xsl:otherwise>
</xsl:choose>
                </td>
              </tr>
              <tr>
              	<td>
					<b>@@loans@@</b>
                </td>
              </tr>

              <tr>
                <td>
                	<table cellpadding="5" class="listing">
						<xsl:attribute name="style">
							<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
						</xsl:attribute>
						<tr>
							<th>@@title@@</th>
							<th>@@description@@</th>
							<th>@@author@@</th>
							<th>@@due_date@@</th>
							<th>@@library@@</th>
						</tr>

                		<xsl:for-each select="notification_data/item_loans/item_loan">
						<tr>
							<td><xsl:value-of select="title"/></td>
							<td><xsl:value-of select="description"/></td>
							<td><xsl:value-of select="author"/></td>
							<td><xsl:value-of select="new_due_date_str"/></td>
							<td><xsl:value-of select="library_name"/></td>
						</tr>
						</xsl:for-each>
                	</table>
                </td>
              </tr>
             </table>
			<!--@@additional_info_1@@-->
			<!--@@additional_info_2@@-->
				<br />
			<table>
				<!--<tr><td>@@sincerely@@</td></tr>deleted;Herbison-->
				<!--<tr><td>@@department@@</td></tr>-->
			</table>
          </div>
        </div>
        <!-- footer.xsl -->
        <xsl:call-template name="lastFooter" />
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

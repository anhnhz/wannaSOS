<jsp:useBean id="relayState" scope="request" type="java.lang.String"/>
<jsp:useBean id="ssoUrl" scope="request" type="java.lang.String"/>
<jsp:useBean id="samlXmlBase64" scope="request" type="java.lang.String"/>
<!DOCTYPE html>
<html lang="en">
<body>
<form action="${ssoUrl}" method="POST">
    <input type="hidden" name="SAMLRequest" value="${samlXmlBase64}"/>
    <input type="hidden" name="RelayState" value="${relayState}"/>
    <noscript><input type='submit' value='Continue'/></noscript>
</form>
<script>
    document.body.onload = () => document.forms[0].submit();
</script>
</body>
</html>

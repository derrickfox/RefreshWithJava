<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ taglib prefix="s" uri="/struts-tags" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Struts 2 Hot Reload PoC!</title>
        </head>

        <body>
            <h1>Struts 2 Hot Reload Proof of Concept</h1>

            <p>Message from Action: <strong>
                    <s:property value="message" />
                </strong></p>

            <p>Edit this text in <code>index.jsp</code> and refresh the page to see changes instantly! Super cool2</p>

            <s:form action="hello">
                <s:submit value="Refresh Message" />
            </s:form>
        </body>

        </html>
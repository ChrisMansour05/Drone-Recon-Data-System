<%@ page import="com.dronerecon.ws.AreaGridTile" %>
<%@ page import="com.dronerecon.ws.DBManager" %>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
    <title>Area Results</title>
</head>
<body>

<%

String areaId = request.getParameter("area_id");

DBManager oDBManager = new DBManager();

oDBManager.DBLocation = System.getProperty("catalina.base") +
        "\\webapps\\dronereconportal\\db\\" + oDBManager.DBLocation;

ArrayList<AreaGridTile> tiles = oDBManager.readAreaGridTiles(areaId);

AreaGridTile highestR = null;
AreaGridTile highestG = null;

for (AreaGridTile t : tiles) {
    if (highestR == null || t.r > highestR.r) highestR = t;
    if (highestG == null || t.g > highestG.g) highestG = t;
}

%>

<h2>Results for Area ID <%= areaId %></h2>

<% if (highestR != null) { %>
<p><strong>Tile with highest R value:</strong>
    (x= <%= highestR.x %>, y= <%= highestR.y %>, r= <%= highestR.r %>)
</p>
<% } %>

<% if (highestG != null) { %>
<p><strong>Tile with highest G value:</strong>
    (x= <%= highestG.x %>, y= <%= highestG.y %>, g= <%= highestG.g %>)
</p>
<% } %>

</body>
</html>
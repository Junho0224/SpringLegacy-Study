<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="false" %>
<html>
<head>
   <title>Home</title>
</head>
<body>
   <h1>스프링 CRUD</h1>
   <p>현재시간 : ${serverTime}. </p>
   <h2>
      <a href="${applicationContext}/board/list">게시판 이동</a>
   </h2>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="./includes/header.jsp"%>
<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header">BootStrap 기반 메인페이지</h1>
   </div>
</div>

<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">
         <div class="panel-heading">Controller 사용 페이지 이동 연습</div>
         <div class="panel-body">
         	Main Page Home.jsp
         </div>
         <!--  end panel-body -->
      </div>
      <!--  end panel-body -->
      <button class="btn btn-default"><a href="/board/list">게시판 페이지이동</a></button>
   </div>
   <!-- end panel -->

</div>
<!-- footer 인클루드 -->
<%@ include file="./includes/footer.jsp"%>
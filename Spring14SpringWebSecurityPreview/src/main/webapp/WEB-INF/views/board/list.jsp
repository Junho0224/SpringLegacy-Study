<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- 시큐리티 적용 -->
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<%@ include file="../includes/header.jsp"%>

<!-- 시큐리티 적용 -->
<%-- <sec:authentication property="principal" /> --%>
<sec:authentication property="principal" var="pinfo"/>
<%-- <p>사용자 아이디 : <sec:authentication property="principal.username"/></p> --%>



<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header">Board List</h1>
      <p>${pinfo.username }</b>님 반갑습니다.</p>
   </div>
</div>
<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">
         <div class="panel-heading">
            Board List Pages
				<button type="button" id="regBtn" class="btn btn-xs pull-right btn-danger">
<!-- 시큐리티 CSRF 사용 안할땐 링크 사용 | security-context.xml -->
					<a href="/customLogout">Logout</a>
				</button>
         </div>
         <div class="panel-body">
            <table width="100%" class="table table-striped table-bordered table-hover">
               <tr>
                  <th>#번호</th>
                  <th>제목</th>
                  <th>작성자</th>
                  <th>작성일</th>
                  <th>수정일</th>
               </tr>
            </table>
         </div>
      </div>
   </div>
</div>

<%@ include file="../includes/footer.jsp"%>

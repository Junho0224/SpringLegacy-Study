<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ include file="../includes/header.jsp"%>

<!-- 
	조회 페이지
	: 목록 페이지 제목 링크를 통해 -> GET 방식으로 화면 이동
	작업
	 a. 게시물 번호를 보여줄 수 있는 필드 추가
	 b. 모든 데이터는 readonly 지정 작성
	 c. form 태그 제거
	 d. 수정/삭제 페이지 버튼 추가, 이동
	 f. 목록 페이지 이동 버튼 추가
 -->
<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header"> Board Read </h1>
   </div>
</div>

<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">
      
       <div class="panel-heading">Board Read Page</div>
       <div class="panel-body">
       
       		<div class="form-group">
       			<label>Bno</label>
       			<input type="text" class="form-control" name ="bno" value=<c:out value="${board.bno }"/> readonly/>
       		</div>
       		<div class="form-group">
       			<label>Title</label>
       			<input type="text" class="form-control" name ="title" value=<c:out value="${board.title }"/> readonly/>
       		</div>
       		<div class="form-group">
       			<label>Text Area</label>
       			<textarea name="content" rows="10" class="form-control" readonly><c:out value="${board.content }"/></textarea>
       		</div>
       		<div class="form-group">
       			<label>Writer</label>
       			<input type="text" class="form-control" name ="writer" value=<c:out value="${board.writer }"/> readonly/>
       		</div>
       		
       		<!-- 수정, 목록, 삭제 버튼 -->	
       		<button data-oper='modify' class="btn btn-default">Modify</button>
       		<button data-oper='list' class="btn btn-info">List</button>
       		<button data-oper='remove' class="btn btn-danger">Remove</button>
       		
       		<!-- 수정 폼 -->
       		<form action="/board/modify" method="get" id="operForm">
       			<input type="hidden" name="bno" id="bno" value="${board.bno }" />
       		</form>
       		
       		       		
       </div>
      
      </div>
   </div>
</div>

<script type="text/javascript">
$(document).ready(function(){
   // 수정페이지    
   var operForm = $("#operForm");
   //속성선택자로 moidfy 선택
   $('button[data-oper="modify"]').click(function(e){
      // action값 동적 변경후 submit
      operForm.attr("action","/board/modify").submit();
   });
   
   // 목록페이지 = 이동시 연관된 데이터가 필요없음 => bno값 삭제
   $('button[data-oper="list"]').on('click',function(e){
      operForm.find("#bno").remove();
      operForm.attr("action","/board/list");
      operForm.submit();      
   });
   
   // 삭제 페이지 
   $("button[data-oper='remove']").on('click',function(e){
	  operForm.attr("action", "/board/remove").attr("method","post").submit();			   
   });   
   
});
</script>


<%@ include file="../includes/footer.jsp"%>
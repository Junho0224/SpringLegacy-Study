<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ include file="../includes/header.jsp"  %>

<div class="row">
	<div class="col-lg-12">
		<h1 class="page-header"> Board Read </h1>
	</div>
</div>

<div class="row">
	<div class="col-lg-12">
		<div class="panel panel-default">
		
			<div class="panel-heading"> Board Read Page </div>
			<div class="panel-body">
			
				<div class="form-group">
					<label>Bno</label>
					<input type="text" class="form-control" name="bno" value='<c:out value="${board.bno }"/>'  
						readonly>
				</div>
				
				<div class="form-group">
					<label>Title</label>
					<input type="text" class="form-control" name="title" value='<c:out value="${board.title }"/>' 
						readonly>
				</div>
				
				<div class="form-group">
					<label>Text Area</label>
					<textarea name="" rows="3" class="form-control" name="content" readonly><c:out value="${board.content }"/></textarea>
				</div>
				
				<div class="form-group">
					<label>Writer</label>
					<input type="text" class="form-control"  name="writer"  value='<c:out value="${board.writer }"/>' 
						readonly>
				</div>
				
				<!-- 수정, 목록, 삭제 버튼 -->
				<button data-oper='modify' class="btn btn-default">Modify</button>
				<button data-oper='list' class="btn btn-info">List</button>
				<button data-oper='remove' class="btn btn-danger">Remove</button>
<!-- 
	조회페이지 작업 폼 추가 = 수정/삭제 페이지도 자동으로 처리
	= 목록 버튼 클릭시 필요한 데이터 추가해서 이동
	= submit은 가장 가까운 action으로 이동하고, 폼 태그안에 hidden값들이 추가 됨
 -->				
				<!-- 수정 폼 -->
				<form action="/board/modify" method="get" id="operForm">
					<input type="hidden" name="bno" id="bno" value='<c:out value="${board.bno }" />' />
					<!-- Criteria를 사용 = Model 객체 cri에 담겨서 전달 -->
					<input type="hidden" name="pageNum" value='<c:out value="${cri.pageNum }" />'>
					<input type="hidden" name="amount" value='<c:out value="${cri.amount }" />'>
				</form>
			</div>

		</div>
	</div>
</div>
<!-- 스크립트 처리 -->
<script type="text/javascript">
$(document).ready(function(){
	// 수정 페이지
	var operForm = $("#operForm");
	// 속성 선택자 사용 = modify 선택
	$("button[data-oper='modify']").on('click',function(e){
		// action값 동적 변경후 submit
		operForm.attr("action","/board/modify").submit();
	});
	
	// 목록 페이지 = 이동시 연관된 데이터가 필요없음 => bno값 삭제
	$("button[data-oper='list']").on('click',function(e){		
		operForm.find("#bno").remove();
		operForm.attr("action","/board/list");
		operForm.submit();
	});
	
	// 삭제 페이지 = post 방식 연동
	$("button[data-oper='remove']").on('click',function(e){
		operForm.attr("action","/board/remove").attr("method","post").submit();
	});

});
</script>

<%@ include file="../includes/footer.jsp"  %>
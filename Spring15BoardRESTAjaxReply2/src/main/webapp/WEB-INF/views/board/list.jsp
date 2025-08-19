<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ include file="../includes/header.jsp"%>

<div class="row">
	<div class="col-lg-12">
		<h1 class="page-header">Tables</h1>
	</div>
</div>
<div class="row">
	<div class="col-lg-12">
		<div class="panel panel-default">
			<div class="panel-heading">
				Board List Pages
				<button type="button" id="regBtn" class="btn btn-xs pull-right btn-primary">
					Register New Board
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
					<c:forEach items="${list }" var="board">
						<tr>
							<td><c:out value="${board.bno }" /></td>
							<td>
								<a class="move" href='<c:out value="${board.bno }"/>'>
									<c:out value="${board.title }" />
								</a>
							</td>
							<td><c:out value="${board.writer }" /></td>
							<td><fmt:formatDate pattern="yyyy-MM-dd" value="${board.regdate }"/></td>
							<td><fmt:formatDate pattern="yyyy-MM-dd" value="${board.updateDate }"/></td>
						</tr>						
					</c:forEach>
				</table>
<!-- 화면 검색 조건 처리 
	# 검색 작업시 주의 사항
	  1) 페이지 번호가 파라미터로 유지되는 것처럼 -> 검색조건과 키워드 역시 항상 화면 이동시 같이 전송해 줘야 함
	  2) 화면에서 검색 버튼을 클릭하면 -> 새로 검색을 한다는 의미로 1페이지로 이동
	  3) 한글의 경우 GET방식으로 이동하는 경우 깨짐 현상 발생할 수 있음
-->
<!-- 검색창 UI -->
				<div class="row">
					<div class="col-lg-12">
						<form action="/board/list" id="searchForm" method="get">
						
							<select name="type">
								<option value=""
									<c:out value="${pageMaker.cri.type == null ? 'selected' : '' }"/> >
									--
								</option>
<!-- 선택시 Criteria 객체 멤버로 할당 
	=> type=T, selected 됨 -->
								<option value="T"
									<c:out value="${pageMaker.cri.type eq 'T' ? 'selected' : '' }"/> >
									제목
								</option>
								<option value="C"
									<c:out value="${pageMaker.cri.type eq 'C' ? 'selected' : '' }"/> >
									내용
								</option>
								<option value="W"
									<c:out value="${pageMaker.cri.type eq 'W' ? 'selected' : '' }"/> >
									작성자
								</option>
								<option value="TC"
									<c:out value="${pageMaker.cri.type eq 'TC' ? 'selected' : '' }"/> >
									제목 or 내용
								</option>
								<option value="TW"
									<c:out value="${pageMaker.cri.type eq 'TW' ? 'selected' : '' }"/> >
									제목 or 작성자
								</option>
								<option value="TWC"
									<c:out value="${pageMaker.cri.type eq 'TWC' ? 'selected' : '' }"/> >
									제목 or 내용 or 작성자
								</option>
							</select>
							<!-- keyword = 입력 키워드 -->
							<input type="text" name="keyword" value='<c:out value="${pageMaker.cri.keyword }"/>'>
							<input type="hidden" name="pageNum" value='<c:out value="${pageMaker.cri.pageNum }"/>'>
							<input type="hidden" name="amount" value='<c:out value="${pageMaker.cri.amount }"/>'>
							<button type="submit" class="btn btn-default">Search</button>
						</form>
					</div>
				</div>		
<!-- /검색창 -->				
				
				<div class='pull-right'>
					<ul class="pagination">

						<c:if test="${pageMaker.prev}">
							<li class="paginate_button previous">
								<a href="${pageMaker.startPage -1}">Previous</a>
							</li>
						</c:if>

						<c:forEach var="num" begin="${pageMaker.startPage}" end="${pageMaker.endPage}">
							<li class='paginate_button ${pageMaker.cri.pageNum == num ? "active":"" } '>
								<a href="${num}">${num}</a>
							</li>
						</c:forEach>

						<c:if test="${pageMaker.next}">
							<li class="paginate_button next">
								<a href="${pageMaker.endPage +1}">Next</a>
							</li>
						</c:if>

					</ul>
				</div>
			</div>				
			<form action="/board/list" method="get" id="actionForm">
				<input type="hidden" name="pageNum" value="${pageMaker.cri.pageNum }">
				<input type="hidden" name="amount" value="${pageMaker.cri.amount }">
<!-- 검색 조건 키워드 같이 전달 
= 검색 결과가 여러 페이지 일때 페이지 번호 이동시 동일한 검색조건과 키워드 유지를 위해 값 전달 -->
				<input type="hidden" name="type" value='<c:out value="${pageMaker.cri.type }" />'/>				
				<input type="hidden" name="keyword" value='<c:out value="${pageMaker.cri.keyword }" />'/>				

			</form>

			<!-- Modal -->
			<div class="modal fade" id="myModal" tabindex="-1" role="dialog"
				aria-labelledby="myModalLabel" aria-hidden="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"
								aria-hidden="true">&times;</button>
							<h4 class="modal-title" id="myModalLabel">Modal title</h4>
						</div>
						<div class="modal-body">처리가 완료되었습니다.</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default"
								data-dismiss="modal">Close</button>
							<button type="button" class="btn btn-primary"
								data-dismiss="modal">Save changes</button>
						</div>
					</div>
				</div>
			</div>
			<!-- /Modal -->				
		</div>
	</div>
</div>
<%@ include file="../includes/footer.jsp"%>

<script type="text/javascript">
	$(document).ready(function(){
		/* 모달창 스크립트 */
		// 글번호 변수에 담기
		var result = '<c:out value= "${result}"/>';
		
		// 실행 함수 호출
		checkModal(result);
		
/** 뒤로가기 문제 해결 = 모달창 한번 보여준 후 스택의 상단에 모달창이 필요하지 않다는 표시를 해 주어야 함 */
// {} = 현재 페이지와 관련된 정보 = 현재 상태를 나타내는 객체
// 두번째 인수 = 새로운 URL => null이므로 현재 URL이 변경되지 않음
// 세번째 인수 = 제목 => 큰 의미 없는 인수값
	history.replaceState({},null,null);
	
	// 모달창 실행 함수 | history 브라우저 동작을 스택으로 기록하면서 쌓아놓음. 등록-모달-목록-조회-(뒤로가기)모달 순
	function checkModal(result) {
		if(result === '' || history.state){ // 글번호가 없거나, 또는 history 상태 체크(=처음 실행시 모달창 보임)
			return;
		}
		if(parseInt(result) > 0){
			$('.modal-body').html("게시글 " + parseInt(result) + " 번이 등록되었습니다.");
		}
		$("#myModal").modal("show");
	}
	
	/* 글쓰기 버튼 스크립트 */
	$('#regBtn').on('click',function(){
		location.href = "/board/register";
	});
	
	/* #c. 페이지 번호 클릭 스크립트 */
	var actionForm = $("#actionForm");
	$(".paginate_button a").on('click',function(e){
		e.preventDefault();
		// pageNum에 클릭된 페이지 번호 값 할당 = (예)2면 pageNum=2 나오도록
		actionForm.find("input[name='pageNum']").val($(this).attr("href"));
		// 폼 전송
		actionForm.submit();
	});
	
	/* 조회 페이지 스크립트 = 기존 링크 방식으로 스크립트로 변경 */
	$(".move").on('click',function(e){
		e.preventDefault();
		// hidden값으로 href 속성값 bno를 추가로 전송하기 위해 append()사용
		actionForm.append("<input type='hidden' name='bno' value='"
				+ $(this).attr("href")+ "'>");
		actionForm.attr("action","/board/get");
		actionForm.submit();
	});
	
	/* 검색 버튼 스크립트 */
	var searchForm = $("#searchForm");
	$("#searchForm button").on('click',function(e){
		if(!searchForm.find("option:selected").val()){
			alert("검색 종류를 선택하세요");
			return false;
		}
		
		if(!searchForm.find("input[name='keyword']").val()){
			alert("키워드를 입력하세요");
			return false;
		}
		
		/* 검색 결과 후 페이지 번호 1페이지로 이동 */
		searchForm.find("input[name='pageNum']").val("1");
		e.preventDefault();
		searchForm.submit();
	});
	
});
</script>




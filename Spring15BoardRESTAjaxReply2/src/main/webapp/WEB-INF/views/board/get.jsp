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
				<button data-oper='modify' class="btn btn-default">Modify</button>
				<button data-oper='list' class="btn btn-info">List</button>
				<button data-oper='remove' class="btn btn-danger">Remove</button>

				<form action="/board/modify" method="get" id="operForm">
					<input type="hidden" name="bno" id="bno" value='<c:out value="${board.bno }" />' />
					<input type="hidden" name="pageNum" value='<c:out value="${cri.pageNum }" />'>
					<input type="hidden" name="amount" value='<c:out value="${cri.amount }" />'>				
					<input type="hidden" name="type" value='<c:out value="${pageMaker.cri.type }" />'/>				
					<input type="hidden" name="keyword" value='<c:out value="${pageMaker.cri.keyword }" />'/>	
				</form>
			</div>
		</div>
	</div>
</div>

<!-- 댓글 추가 HTML -->
<div class='row'>
	<div class="col-lg-12">
		<div class="panel panel-default">
			<div class="panel-heading">
				<i class="fa fa-comments fa-fw"></i> Reply
				<button id='addReplyBtn' class='btn btn-primary btn-xs pull-right'>New Reply</button>
			</div>
			<div class="panel-body">
				<ul class="chat" style="cursor:pointer;">
					<!-- data-rno 속성을 이용하여 -> 수정이나 삭제시 반드시 댓글번호 rno가 필요함 -->
					<li class="left clearfix" data-rno="12">
						<div>
							<div class="header">
								<strong class="primary-font">user00</strong> 
								<small class="pull-right text-muted">2024-02-05</small>
							</div>
						</div>
					</li>
				</ul>
			</div>
			<div class="panel-footer"></div>
		</div>
	</div>
</div>
<!-- /댓글 추가 HTML -->

<!-- 새 댓글 Modal -->
<div class="modal fade" id="myModal" tabindex="-1" role="dialog"
	aria-labelledby="myModalLabel" aria-hidden="true">
	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal" aria-hidden="true">
					&times;
				</button>
				<h4 class="modal-title" id="myModalLabel">REPLY MODAL</h4>
			</div>
			<div class="modal-body">
				<div class="form-group">
					<label>Reply</label>
					<input class="form-control" name='reply' value='New Reply!!!!'>
				</div>
				<div class="form-group">
					<label>Replyer</label>
					<input class="form-control" name='replyer' value='replyer'>
				</div>
				<!-- closest()에 의해 div 가려짐 -->
				<div class="form-group">
					<label>Reply Date</label>
					<input class="form-control" name='replyDate' value='2018-01-01 13:13'>
				</div>

			</div>
			<div class="modal-footer">
				<button id='modalModBtn' type="button" class="btn btn-warning">Modify</button>
				<button id='modalRemoveBtn' type="button" class="btn btn-danger">Remove</button>
				<button id='modalRegisterBtn' type="button" class="btn btn-primary">Register</button>
				<button id='modalCloseBtn' type="button" class="btn btn-default">Close</button>
			</div>
		</div>
	</div>
</div>
<!-- /새 댓글 Modal -->

<!-- 댓글 스크립트 삽입 -->
<script type="text/javascript" src="/resources/js/reply.js"></script>

<!-- ajax 관련 스크립트 -->
<script type="text/javascript">
	$(document).ready(function(){
		// 글번호 bno
		var bnoValue = '${board.bno}';
		// 댓글 li로 불러올 DOM
		var replyUL = $(".chat");
		console.log(bnoValue);
		console.log(replyUL);
// showList 호출
		// 댓글 목록의 페이지번호 1 = 로딩시 자동 함수 호출
		// 페이지를 1로 설정하여 첫번째 페이지의 댓글 목록을 가져올
		showList(1);

/* 댓글 페이지 화면 처리 함수 */
		function showList(page) {
		   console.log("show list " + page);
		   // 모듈 함수 목록 불러오기
			replyService.getList(
				{
					bno : bnoValue,
					page : page || 1
				},
				function(replyCnt, list) { // (추가)파라미터 replyCnt 
					/* (추가 코드) */
					console.log("replyCnt: "+ replyCnt );
				    console.log("list: " + list);
				    console.log(list);
/* 여기에서 -1값은 특별한 용도로 사용됨
	= showList 함수 내에서 이 값이 사용될 때는 마지막 페이지를 나타내는 것으로 처리됨
	  => 댓글이 추가된 후 마지막 페이지를 보여주고 싶을 때, -1이라는 값이 사용 됨
	    => 이때는 마지막 페이지를 계산하고 해당 페이지를 보여주기 위해 다시 함수를 호출하게 됨
	      => -1은 마지막 페이지를 나타내는 것으로 사용되고 있음 */		    
				    if(page == -1){
				        pageNum = Math.ceil(replyCnt/10.0);
				        showList(pageNum);
				        return;
					}			    
				    /* 기존 코드 유지 */
					var str = "";
					if (list == null || list.length == 0) {// null 처리 = 댓글이 없는 경우
						replyUL.html(""); // .chat에 빈문자열
						return;
					}
					// 댓글 있으면 반복문으로 해당글에 댓글 출력
					for (var i=0, len=list.length || 0; i<len; i++) {
						str += "<li class='left clearfix' data-rno='"+list[i].rno+"'>";
						str += "  <div><div class='header'><strong class='primary-font'>["
								+ list[i].rno
								+ "] "
								+ list[i].replyer
								+ "</strong>";
						str += "    <small class='pull-right text-muted'>"	
								// 날짜 처리						
								+ replyService
										.displayTime(list[i].replyDate)
								+ "</small></div>";
	
						str += "    <p>"
								+ list[i].reply
								+ "</p></div></li>";
					}
					replyUL.html(str); // 태그 추가
					
					// showReplyPage() 호출		
					showReplyPage(replyCnt);					
					
				});
		} // end of showList
		

/* 댓글 페이지 번호 출력 */
		// 페이징 처리
		var pageNum = 1; // 현재 페이지 번호 | 초깃값 1
	    var replyPageFooter = $(".panel-footer"); // 페이지 번호표시 DOM객체,일반적으로 페이지 아래 footer에 해당
	    
	    	function showReplyPage(replyCnt){
	     		// 현재 페이지 그룹의 마지막 페이지 번호 = 페이지 그룹은 10페이지씩 묶어서 보여주기 때문에 아래 로직처럼 계산
		    	var endNum = Math.ceil(pageNum / 10.0) * 10; 
	     		// 페이지 그룹의 첫 번째 페이지 번호를 나타냄. 마지막 페이지 번호에서 9를 빼서 계산
		    	var startNum = endNum - 9; 
		   		// 이전 페이지로 이동하는 링크를 표시할지 여부를 결정 
		   		// = 첫 번째 페이지 그룹이 아닐 때만 이전 페이지로 이동하는 링크를 표시
		    	var prev = startNum != 1;
		   		// 다음 페이지로 이동하는 링크를 표시할지 여부를 결정 
		   		// = 전체 댓글 수를 기준으로 페이지 번호를 계산하여, 마지막 페이지 그룹이 아닐 때만 다음 페이지로 이동하는 링크를 표시
		    	var next = false;
		      	// 댓글번호가 페이지그룹의 마지막페이지번호*10 보다 작으면
				if(endNum * 10 >= replyCnt){
					// 페이지그룹의 마지막페이지번호로 설정
					endNum = Math.ceil(replyCnt/10.0);
				}
				// 댓글번호가 페이지그룹의 마지막페이지번호*10 보다 작으면
				if(endNum * 10 < replyCnt){
					// 링크 표시
					next = true;
				}
				// 페이지 번호를 HTML로 렌더링하여 저장 = replyPageFooter 요소에 str을 할당하여 페이지 번호를 렌더링
				var str = "<ul class='pagination pull-right'>";
				
				if(prev){
				  str+= "<li class='page-item'><a class='page-link' href='"+(startNum -1)+"'>Previous</a></li>";
				}
				
				for(var i = startNum ; i <= endNum; i++){
				  
				  var active = pageNum == i? "active":"";
				  
				  str+= "<li class='page-item "+active+" '><a class='page-link' href='"+i+"'>"+i+"</a></li>";
				}
				
				if(next){
				  str+= "<li class='page-item'><a class='page-link' href='"+(endNum + 1)+"'>Next</a></li>";
				}
				
				str += "</ul></div>";
				
				console.log(str);
				
				replyPageFooter.html(str);
	    }
		/* 페이징 처리 끝 */

/*
	이벤트 위임
	= DOM에서 이벤트 리스너로 등록하는 것은 -> 반드시 해당 DOM 요소가 존재해야만 가능
	  => 하지만, 동적으로 Ajax를 통해서 <li> 태그들을 만들어지면
	    => 이후에 이벤트를 등록해야 하기 때문에 -> 일반적인 방식이 아니라 => 이벤트 위임의 형태로 작성해야 함
	      => 이벤트 위임은 실제로 이벤트 동적으로 생성되는 요소가 아닌 이미 존재하는 요소에 이벤트를 걸어주고
	        => 나중에 이벤트의 대상을 변경해 주는 방식임
	          => jQuery on을 이용해 쉽게 처리 가능 함 */
	
/* 페이지 번호 클랙하면 해당 페이징의 댓글 목록 보여주는 작업 */
		// 댓글 목록 하단의 페이지 번호를 클릭했을 때의 이벤트 처리
		replyPageFooter.on("click","li a", function(e){ // 이벤트 위임 = 동적DOM과 관련
			e.preventDefault();
			console.log("page click");
			
			var targetPageNum = $(this).attr("href");  // 클릭한 페이지 번호
			console.log("targetPageNum: " + targetPageNum);
			
			pageNum = targetPageNum;   // pageNum 변수에 클릭한 페이지 번호를 저장
			
			showList(pageNum);  // 클릭한 페이지의 댓글 목록을 보여주는 함수를 호출
		});
		
/* 새로운 댓글 추가 버튼 이벤트 
	= 댓글 목록 상단의 New Reply 클릭시 -> 화면에서 모달창을 보이게 처리
	  => 모달과 관련된 객체들은 여러 함수에서 사용할 것이므로 -> 스트립트 바깥쪽에 빼두어 jQuery 호출하지 않도록 한다
*/		
		
		// a. 댓글 작성 버튼을 클릭했을 때 모달 창이 나타나는 코드
	    var modal = $(".modal");   // 모달 창 선택
	    var modalInputReply = modal.find("input[name='reply']"); // 댓글 입력 필드 선택
	    var modalInputReplyer = modal.find("input[name='replyer']"); // 작성자 입력 필드 선택
	    var modalInputReplyDate = modal.find("input[name='replyDate']");  // 작성일 입력 필드 선택
	    
	    var modalModBtn = $("#modalModBtn");   // 수정 버튼 선택
	    var modalRemoveBtn = $("#modalRemoveBtn");   // 삭제 버튼 선택
	    var modalRegisterBtn = $("#modalRegisterBtn");   // 등록 버튼 선택
	    
	    /* $("#modalCloseBtn").on("click", function(e){
	    	modal.modal('hide');
	    }); */
	    
	   // b. 댓글 작성 버튼 클릭 시 실행될 코드
	    $("#addReplyBtn").on("click", function(e){
	      modal.find("input").val("");  // 모달 내의 입력 필드 초기화
/*
	closest() 메서드 
	 = modalInputReplyDate 요소에서 가장 가까운 상위 <div) 요소를 찾음
	 = <div>에 속하지 않더라도, 그 부모나 더 상위의 조상 요소들 중 첫번째 <div>를 찾음
	   => (여기서 결론) 작업일 <div> 숨김
*/
	      modalInputReplyDate.closest("div").hide();   // 댓글 작성일 숨김
	      modal.find("button[id !='modalCloseBtn']").hide();  // 모달 내의 버튼 숨김
	      
	      modalRegisterBtn.show();  // 등록 버튼 표시
	      
	      $(".modal").modal("show");  // 모달 창 표시
	    }); // end addReplyBtn

/* 댓글 등록  = (브라우저) a. 댓글 작성하고 버튼 클릭 b.경고창으로 success가 나와야 함 */
	    modalRegisterBtn.on("click",function(e){
	        var reply = {
	            reply: modalInputReply.val(),// 댓글내용
	            replyer: modalInputReplyer.val(),// 작성자
	            bno: bnoValue // 게시글번호
	        };
// reply.js 모듈패턴에 add()함수 호출 = ajax로 서버에 요청 => 서버데이터 받을때는 프론트컨트롤러
	        replyService.add(reply, function(result){ // 위의 객체값 넣어즘
	        	/* 댓글이 정상적으로 추가되었을때 아래 코딩 실행 */
	        	// 컨트롤러에 설정된 성공 문자열 경고창으로 출력
	        	alert(result);
	          	// input값 초기화 = 등록한 내용으로 다시 등록할수 없도록 비움
	          	modal.find("input").val("");
	          	// 모달창 가려줌 = = 등록한 내용으로 다시 등록할수 없도록 모달창 닫아줌
	          	modal.modal("hide");
/* showList(-1) 
	= 파라미터로 전달되는 page변수를 이용해서 원하는 댓글 페이지를 가져오게 함
	= 이때 만일 page번호가 -1이 전달되면 마지막 페이지를 찾아서 다시 호출하게 됨
	= 사용자가 새로운 댓글을 추가하면 showList(-1)를 호출하여 우선 전체 댓글의 숫자를 파악하게 함
	= 이후 다시 마지막 페이지를 호출해서 이동시키는 방법으로 작동함
	= -1을 안쓰면 댓글설정 10개 이상이 넘어갈 때 최신 댓글이 안보이게 됨
(로직)
	a. 새로운 댓글이 등록되면, showList()함수 호출 -> 사용자가 댓글을 확인할때 항상 마지막 페이지에 있는 댓글을 보여주고 싶음
  	b. 그래서 새로운 댓글이 등록되면, 마지막 페이지로 이동해서 사용자에게 최신 댓글을 보여준다
  	c. 그렇게 하기 위해 -1이라는 숫자를 사용 => 마지막 페이지를 나타냄 */	
				showList(-1);
				
	        });
	        
	    }); //modalRegisterBtn
	    
/* 특정 댓글 클릭 이벤트 처리 
  	a. 해당 댓글을 수정하거나 삭제하는 경우 이벤트 발생
  	b. 여기서는 어떠한 댓글도 수정/삭제 되도록 작성 */
/*  data() = jQuery() 메서드
	 = 요소에 데이터를 연결하거나 저장할 수 있음
	 = 모달 요소에 rno라는 이름의 데이터를 저장
	 = 나중에 모달 내에서 해당 데이터에 접근하여 사용함 */
	 
	 	// 댓글 조회 클릭 이벤트 처리 = chat 클래스에 속한 li 요소가 클릭되었을 때 실행되는 함수
	    $(".chat").on("click", "li", function(e){ // 이벤트 위임
	    	var rno = $(this).data("rno"); // 댓글의 번호(rno)를 추출 = data() 사용
	   	      
// (모듈함수) 댓글 조회 요청, 모듈패턴의 replyService.get() 함수를 호출하여 해당 댓글의 정보를 서버로 가져옴
		    replyService.get(rno, function(reply){
	   	        // 댓글 정보 표시
	   	        modalInputReply.val(reply.reply);  // 댓글내용
	   	        modalInputReplyer.val(reply.replyer); // 작성자
	   	  		// 작성일 = 변경 못하도록 readonly 사용
	   	        modalInputReplyDate.val(replyService.displayTime( reply.replyDate)).attr("readonly","readonly");
	   	        modal.data("rno", reply.rno); // 모달에 현재 조회된 댓글의 번호(rno)를 저장 = data() 사용
	   	  		// 다른 버튼들 숨김 = modalCloseBtn 제외
	   	        modal.find("button[id !='modalCloseBtn']").hide();
	   	  		// 조회된 댓글은 수정(Modify)과 삭제(Delete) 버튼 보이기 = 상단 구조에 코딩되어 있음
	   	        modalModBtn.show(); // 수정버튼 표시
	   	        modalRemoveBtn.show();  // 삭제버튼 표시
	   	        // 모달창 
	   	        $(".modal").modal("show");          
   	    	});
    	});

/* 댓글 수정 = 수정 작업이 끝난 후에 다시 댓글 목록을 갱신해줘야 함 */
		modalModBtn.on("click", function(e){
			var reply = {rno:modal.data("rno"), reply: modalInputReply.val()};
// (모듈함수)모듈패턴 update 사용
			replyService.update(reply, function(result){
				alert(result); // 경고창
				modal.modal("hide"); // 사용후 모달창 가리기
// showList 함수 호출
				showList(pageNum); //현재 페이지의 댓글 목록 다시 로드
				
			});      
		}); //end modalModBtn
		
/* 댓글 내용 삭제 = 수정 작업이 끝난 후에 다시 댓글 목록을 갱신해줘야 함 */	
		modalRemoveBtn.on("click", function (e){
			var rno = modal.data("rno"); // data()사용하여 rno 할당
// (모듈함수)모듈패턴 remove 사용
			replyService.remove(rno, function(result){
				alert(result); // 경고창
				modal.modal("hide"); // 사용후 모달창 가리기
				showList(pageNum); //현재 페이지의 댓글 목록 다시 로드
			});  
		}); //end modalRemoveBtn
	   
/* (마무리작업) Close 버튼 클릭시 모달창 닫기 */  
		$('#modalCloseBtn').on('click', function() {      
		    $('#myModal').modal('hide');
		});
		
	
	}); // end of jQuery
</script>
<!-- /ajax 관련 스크립트 -->












<!-- 기존 스크립트 처리 -->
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
/* 자바스크립트 CRUD 모듈코딩 */
console.log("Reply Module.......");   
var replyService = (function(){
	/* a. Create = 등록 */
	function add(reply, callback, error){ 
		console.log("Reply Module.........");
		$.ajax({
	      type: "post",
	      url: "/replies/new",
	      data: JSON.stringify(reply),
	      contentType: "application/json; charset=utf-8",
	      success: function (result, status, xhr) {
	        if (callback) {
	          callback(result);
	        }
	      },
	      error: function (xhr, status, er) {
	        if (error) {
	          error(er);
	        }
	      },
	    });
   }
   
   /* bb. Read */
	//댓글 전체테이터 가져오기
	function getList(param, callback, error) {
		var bno = param.bno;
      var page = param.page || 1;
/*
      (메서드) jQuery의 getJSON()
      = HTTP get 요청을 통해서 JSON DATA를 가져올 수 있
      (형식) $.getJSON(url [, data] [, success])
        a. url (필수) : 가져올 JSON 데이터를 포함하는 파일의 URL
        b. data 선택) : 서버에 전송할 추가 데이터를 지정
        c. success (선택) : 요청이 성공한 경우 실행할 함
           success 함수는 세 개의 매개변수를 받음
           => data(서버에서 가져온 JSON 데이터), status(요청 상태). jqXHR(jQuery XMLHTTpRequest 객체
      AJAX() 메서드와 차이점
        a. ajax() = 모든 유형의 HTTP 요청을 수행할 수 있으며, datatType 속성을 사용하여 요청된 데이터 형식을 지정할 수 있음
        b. getJSON() = JSON 형식으로 응답이 수신될 것으로 예상되므로 dataType을 JSON으로 설정할 필요가 없음
                      => 요청이 성공한 경우 success/error 콜백함수 자동으로 호출 */

      // url , 성공하면 콜백함수
	    $.getJSON("/replies/pages/" + bno + "/" + page + ".json", function (data) {
	      if (callback) {
	        //callback(data); // 댓글 목록만 가져오는 경우
	        callback(data.replyCnt, data.list); //댓글 숫자와 목록을 가져오는 경우
	      }
	    }).fail(function (xhr, status, err) { // 실패하면
	      if (error) {
	        error();
	      }
		});
   }
   
	/* c. Delete */
	function remove(rno, callback, error) {
	    $.ajax({
	      type: "delete",
	      url: "/replies/" + rno,
	      success: function (result, status, xhr) {
	        if (callback) {
	          callback(result);
	        }
	      },
	      error: function (xhr, status, er) {
	        if (error) {
	          error(er);
	        }
	      },
	    });
	}
	/* d. Update */
	function update(reply, callback, error) {
	    $.ajax({
	      type: "put",
	      url: "/replies/" + reply.rno,
	      data: JSON.stringify(reply),
	      contentType: "application/json; charset=utf-8",
	      success: function (result2, status, xhr) {
	        if (callback) {
	          callback(result2);
	        }
	      },
	      error: function (xhr, status, er) {
	        if (error) {
	          error(er);
	        }
	      },
	    });
	}
	/* e. 하나의 Read */
	function get(rno, callback, error) {
	    $.ajax({
	      type: "get",
	      url: "/replies/" + rno + ".json",
	      success: function (result, status, xhr) {
	        if (callback) {
	          callback(result);
	        }
	      },
	      error: function (xhr, status, er) {
	        if (error) {
	          error(er);
	        }
	      },
	    });
	  }


/* 시간에 대한 처리 
     = xml이나 JSON 형태로 데이터를 받을 때는 순수하게 숫자로 표현되는 시간 값이 나오게 되어 있으므로
       -> 화면에서는 이를 변환해서 사용함
          => 날짜 포맷의 경우 문화권마다 표기 순서등이 다르기 때문에 화면에서 포맷을 처리하는 방식을 권장함
   최근 웹페이들은 해당일에 해당하는 데이트는 시/분/초를 보여주고,
   전날에 등록된 데이터들은 년/월/일등을 보여주는 경우가 많음 */
/* 시간 함수 처리 
     = 주어진 시간을 현재 시간과 비교하여, 24시간 이내라면 시:분:초로, 그 이상이면 년/월/일로 표시 
       => 이 함수의 목적은 시간값을 받아와서 사람이 읽기 쉬운 형태로 변환하여 반환해 주는 것 */
   // 시간값을 매개변수로 받음 = get.jsp 호출할때 받음 => 이 시간값은 JS의 Date 객체를 생성
	function displayTime(timeValue) { 
		var today = new Date(); // 현재 시간을 나타내는 Date 객체를 생성
		var gap = today.getTime() - timeValue; // 현재 시간과 매개변수로 받은 시간값과의 차이를 계산
		var dateObj = new Date(timeValue); // 매개변수로 받은 시간값을 사용하여 Date 객체를 생성
		var str = "";
		// 현재 시간과의 차이가 하루 이내인지를 확인
		if(gap < (1000 * 60 * 60 * 24)) { // 하루를 밀리초 단위로 계산한 값 => gap이 하루보다 작으면 | 즉 하루 안 지났으면
			// Date 객체에서 시간, 분, 초를 추출
			var hh = dateObj.getHours();
			var mi = dateObj.getMinutes();
			var ss = dateObj.getSeconds();
			// 시간, 분, 초를 각각 2자리로 표시하고 콜론(:)으로 구분하여 문자열로 반환
			return [ (hh > 9 ? '' : '0') + hh, ':', (mi > 9 ? '' : '0') + mi, ':', (ss > 9 ? '' : '0') + ss ].join('');
		}else { // 현재 시간과의 차이가 하루 이상인 경우에 실행 = 즉, 하루 지났으면
			// 년,월,일 추출
			var yy = dateObj.getFullYear();
			var mm = dateObj.getMonth() + 1; // getMonth() is zero-based
			var dd = dateObj.getDate();
			// 날짜를 YYYY/MM/DD 형식으로 반환
			return [ yy, '/', (mm > 9 ? '' : '0') + mm, '/', (dd > 9 ? '' : '0') + dd ].join('');
		}
	}
/* 요약 
   displayTime 함수 = 입력된 시간값을 사람이 읽기 쉬운 형태로 변환하여 반환
   현재 시간과의 차이 계산 = 현재 시간과 입력된 시간값과의 차이를 계산
   하루 이내인 경우 = 시간을 HH:MM:SS 형식으로 표시
   하루 이상인 경우 = 날짜를 YYYY/MM?DD 형식으로 표시
   이 함수는 입력된 시간값이 현재로부터 얼마나 떨어져 있는지에 따라 시간이나 날짜로 변환하여 반환 */

	/* (중요)결괏값 add,getList, remove, update, get, displayTime 으로 리턴 */
	return {
		add: add,
		getList: getList,
		remove: remove,
		update: update,
		get: get,
		displayTime: displayTime,
	};
	  
})(); // end of JS즉시실행함수

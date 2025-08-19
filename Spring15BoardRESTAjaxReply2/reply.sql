-- 댓글 테이블
create table tbl_reply (
  rno number(10,0), 
  bno number(10,0) not null,
  reply varchar2(1000) not null,
  replyer varchar2(50) not null, 
  replyDate date default sysdate, 
  updateDate date default sysdate
);
-- 시퀀스 만들기
create sequence seq_reply;
-- rno 기본키 만들기
alter table tbl_reply add constraint pk_reply primary key (rno);
-- 참조키명 만들기 , 참조키 bno와 게시판의 bno기본키와 연결
alter table tbl_reply  add constraint fk_reply_board
foreign key (bno)  references  tbl_board (bno); 

commit;
-- 게시판 테이블에 bno 번호 확인
select * from tbl_board where rownum < 10 order by bno desc;
-- 댓글 게시판 테스트 댓글 등록후 PK/FK 확인 쿼리
select * from tbl_reply order by rno desc;

-- 댓글의 페이징 처리
-- tbl_reply 테이블에 bno 열을 내림차순으로, rno 열을 오름차순으로 정렬하는 idx_reply라는 인덱스를 생성
create index idx_reply on tbl_reply(bno desc, rno asc);





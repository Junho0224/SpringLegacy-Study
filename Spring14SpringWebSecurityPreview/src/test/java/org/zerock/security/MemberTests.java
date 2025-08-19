package org.zerock.security;

import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.sql.DataSource;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;

import lombok.extern.log4j.Log4j;

/* 인코딩된 패스워드를 가지는 사용자 추가 테스트 코드 */

@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration({"file:src/main/webapp/WEB-INF/spring/security-context.xml", 
   "file:src/main/webapp/WEB-INF/spring/root-context.xml"})
@Log4j
public class MemberTests {
   @Autowired
   @Qualifier("bcryptPasswordEncoder")
   private PasswordEncoder passwordEncoder;
   @Autowired
   private DataSource ds;
   
/* PasswordEncoder와 DataSource 주입후 100명 회원정보 등록
    = PasswordEncoder를 이용 암호화된 문자열을 추가하는 과정을 통하게 됨
      => 코드 실행 후 BCryptPasswordEncoder를 이용 -> 암호화 된 패스워드가 기록된 것을 확인 */
   @Test
   public void testInsertMember() {
      String sql = "insert into tbl_member(userid, userpw, username) values(?,?,?)";
      
      for(int i=0; i<100; i++) {
         Connection con = null;
         PreparedStatement pstmt = null;
         try {
            con = ds.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setString(2, passwordEncoder.encode("pw" + i));
            if(i<80) {
               pstmt.setString(1, "user"+i);
               pstmt.setString(3, "일반사용자"+i);
            }else if(i<90) {
               pstmt.setString(1, "member"+i);
               pstmt.setString(3, "운영자"+i);
            }else {
               pstmt.setString(1, "admin"+i);
               pstmt.setString(3, "관리자"+i);
            }
            pstmt.executeUpdate();
         }catch(Exception e) {
            e.printStackTrace();
         }finally {
            if(pstmt != null) {
               try {
                  pstmt.close();
               }catch(Exception e) {
                  e.addSuppressed(e);
               }
            }
            if(con != null) {
               try {
                  con.close();
               }catch(Exception e) {
                  e.addSuppressed(e);
               }
            }
         }
      }
   }
/* (쿼리문 실행) select * from tbl_member; */
/* #b. 생성된 사용자에 대한 권한 추가
     가. user = ROLE_USER 권한
     나. manager = ROLE_MEMBER 권한
     다. admin = ROLE_ADMIN 권한 */
   @Test
    public void testInsertAuth() {
      String sql = "insert into tbl_member_auth (userid, auth) values (?,?)";
      for(int i = 0; i < 100; i++) {
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
          con = ds.getConnection();
          pstmt = con.prepareStatement(sql);
        
          
          if(i <80) {
            
            pstmt.setString(1, "user"+i);
            pstmt.setString(2,"ROLE_USER");
            
          }else if (i <90) {
            
            pstmt.setString(1, "manager"+i);
            pstmt.setString(2,"ROLE_MEMBER");
            
          }else {
            
            pstmt.setString(1, "admin"+i);
            pstmt.setString(2,"ROLE_ADMIN");
            
          }
          
          pstmt.executeUpdate();
          
        }catch(Exception e) {
          e.printStackTrace();
        }finally {
          if(pstmt != null) { try { pstmt.close();  } catch(Exception e) {} }
          if(con != null) { try { con.close();  } catch(Exception e) {} }
          
        }
      }//end for
    }
}

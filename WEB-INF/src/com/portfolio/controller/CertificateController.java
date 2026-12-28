package com.portfolio.controller;

import com.portfolio.model.Certificate;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.*;
import java.util.*;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

@WebServlet(name="certificateController",urlPatterns={"/certificates/*"})
@MultipartConfig(fileSizeThreshold=1024*1024,maxFileSize=5*1024*1024,maxRequestSize=6*1024*1024)
public class CertificateController extends HttpServlet {
    private static final long serialVersionUID=1L;
    private static final String UPLOAD_DIR="portfolio-certificate-files";

    private boolean usesCloudDatabase(){
        return System.getenv("PORTFOLIO_DB_HOST")!=null;
    }

    private Connection connection()throws SQLException{
        try{Class.forName("com.mysql.cj.jdbc.Driver");}catch(ClassNotFoundException e){throw new SQLException("MySQL driver unavailable",e);}
        if(usesCloudDatabase()){
            String host=System.getenv("PORTFOLIO_DB_HOST"),user=System.getenv("PORTFOLIO_DB_USER"),password=System.getenv("PORTFOLIO_DB_PASSWORD");
            if(!host.matches("[A-Za-z0-9.-]+")||user==null||user.trim().isEmpty()||password==null||password.isEmpty())
                throw new SQLException("Cloud database configuration is incomplete");
            return DriverManager.getConnection("jdbc:mysql://"+host+":4000/portfolio_site?sslMode=VERIFY_IDENTITY&connectTimeout=10000&socketTimeout=10000",user,password);
        }
        return DriverManager.getConnection("jdbc:mysql://127.0.0.1:3306/portfolio_site?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC","root","");
    }
    @Override protected void doGet(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
        String p=r.getPathInfo();
        if(p!=null&&p.startsWith("/file/")){serveFile(p.substring(6),s);return;}
        if("/admin".equals(p)){showAdmin(r,s);return;}
        r.setAttribute("certificates",listCertificates());
        r.getRequestDispatcher("/WEB-INF/views/certificates-section.jsp").include(r,s);
    }
    @Override protected void doPost(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
        if(!"/admin".equals(r.getPathInfo())){s.sendError(404);return;}
        String action=r.getParameter("action");
        try {
            if("setup".equals(action)){setupAdmin(r,s);return;}
            if("login".equals(action)){login(r,s);return;}
            if(!isAdmin(r)){s.sendRedirect(r.getContextPath()+"/certificates/admin");return;}
            if("logout".equals(action)){r.getSession().removeAttribute("certificateAdmin");s.sendRedirect(r.getContextPath()+"/certificates/admin");return;}
            if("add".equals(action)){addCertificate(r,s);return;}
            if("delete".equals(action)){deleteCertificate(r,s);return;}
            showAdmin(r,s);
        } catch (Exception e) {
            throw new ServletException("Unable to process certificate request", e);
        }
    }
    private void showAdmin(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
        try{
            if(!hasAdmin()&&usesCloudDatabase()){r.setAttribute("adminMode","login");r.setAttribute("adminError","Certificate administrator is not configured.");}
            else if(!hasAdmin())r.setAttribute("adminMode","setup");
            else if(isAdmin(r)){r.setAttribute("adminMode","dashboard");r.setAttribute("certificates",listCertificates());}
            else r.setAttribute("adminMode","login");
        }catch(SQLException e){getServletContext().log("Unable to access certificate database",e);r.setAttribute("adminMode","login");r.setAttribute("adminError","Unable to access certificate database.");}
        r.getRequestDispatcher("/WEB-INF/views/certificate-admin.jsp").forward(r,s);
    }
    private List<Certificate> listCertificates(){
        List<Certificate> out=new ArrayList<>();
        try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT id,title,category,level,year_label,sort_year,issuer,description,storage_name,file_type FROM certificates ORDER BY sort_year DESC,id DESC");ResultSet x=q.executeQuery()){
            while(x.next())out.add(new Certificate(x.getLong("id"),x.getString("title"),x.getString("category"),x.getString("level"),x.getString("year_label"),x.getInt("sort_year"),x.getString("issuer"),x.getString("description"),x.getString("storage_name"),x.getString("file_type")));
        }catch(SQLException e){getServletContext().log("Unable to list certificates",e);if(usesCloudDatabase())throw new IllegalStateException("Unable to list certificates",e);}
        return out;
    }
    private boolean hasAdmin()throws SQLException{try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT 1 FROM certificate_admin LIMIT 1");ResultSet x=q.executeQuery()){return x.next();}}
    private boolean isAdmin(HttpServletRequest r){HttpSession h=r.getSession(false);return h!=null&&Boolean.TRUE.equals(h.getAttribute("certificateAdmin"));}
    private void setupAdmin(HttpServletRequest r,HttpServletResponse s)throws Exception{
        if(usesCloudDatabase()){s.sendError(403);return;}
        if(hasAdmin()){showAdmin(r,s);return;}
        String password=r.getParameter("password"),confirm=r.getParameter("confirmPassword");
        if(password==null||password.length()<12||!password.equals(confirm)){r.setAttribute("adminError","Password must be at least 12 characters and match.");showAdmin(r,s);return;}
        byte[]salt=new byte[16];new SecureRandom().nextBytes(salt);byte[]hash=hash(password,salt,120000);
        try(Connection c=connection();PreparedStatement q=c.prepareStatement("INSERT INTO certificate_admin(id,password_salt,password_hash,password_iterations) VALUES(1,?,?,?)")){q.setBytes(1,salt);q.setBytes(2,hash);q.setInt(3,120000);q.executeUpdate();}
        r.getSession(true).setAttribute("certificateAdmin",Boolean.TRUE);s.sendRedirect(r.getContextPath()+"/certificates/admin");
    }
    private void login(HttpServletRequest r,HttpServletResponse s)throws Exception{
        try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT password_salt,password_hash,password_iterations FROM certificate_admin WHERE id=1");ResultSet x=q.executeQuery()){
            if(x.next()){String password=r.getParameter("password");if(password!=null&&MessageDigest.isEqual(x.getBytes("password_hash"),hash(password,x.getBytes("password_salt"),x.getInt("password_iterations")))){r.getSession(true).setAttribute("certificateAdmin",Boolean.TRUE);s.sendRedirect(r.getContextPath()+"/certificates/admin");return;}}
        }
        r.setAttribute("adminError","Incorrect password.");showAdmin(r,s);
    }
    private byte[]hash(String password,byte[]salt,int iterations)throws Exception{PBEKeySpec spec=new PBEKeySpec(password.toCharArray(),salt,iterations,256);return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();}
    private void addCertificate(HttpServletRequest r,HttpServletResponse s)throws Exception{
        Part file=r.getPart("file");if(file==null||file.getSize()==0){r.setAttribute("adminError","Please upload the original certificate.");showAdmin(r,s);return;}
        String name=file.getSubmittedFileName()==null?"":file.getSubmittedFileName().toLowerCase(Locale.ROOT),sub=file.getContentType()==null?"":file.getContentType().toLowerCase(Locale.ROOT);
        String ext=".jpg";if(name.endsWith(".pdf")||sub.contains("pdf"))ext=".pdf";else if(name.endsWith(".png")||sub.contains("png"))ext=".png";else if(name.endsWith(".webp")||sub.contains("webp"))ext=".webp";
        if(!(name.endsWith(".jpg")||name.endsWith(".jpeg")||name.endsWith(".png")||name.endsWith(".webp")||name.endsWith(".pdf"))){r.setAttribute("adminError","Use JPG, PNG, WebP or PDF.");showAdmin(r,s);return;}
        String storage=UUID.randomUUID()+ext;
        String type=ext.equals(".pdf")?"application/pdf":ext.equals(".png")?"image/png":ext.equals(".webp")?"image/webp":"image/jpeg";
        if(usesCloudDatabase()){
            try(Connection c=connection();InputStream in=file.getInputStream();PreparedStatement q=c.prepareStatement("INSERT INTO certificates(title,category,level,year_label,sort_year,issuer,description,storage_name,file_type,file_content) VALUES(?,?,?,?,?,?,?,?,?,?)")){
                q.setString(1,r.getParameter("title"));q.setString(2,r.getParameter("category"));q.setString(3,r.getParameter("level"));q.setString(4,r.getParameter("yearLabel"));q.setInt(5,Integer.parseInt(r.getParameter("sortYear")));q.setString(6,r.getParameter("issuer"));q.setString(7,r.getParameter("description"));q.setString(8,storage);q.setString(9,type);q.setBinaryStream(10,in,file.getSize());q.executeUpdate();
            }
        }else{
            String dirPath=System.getProperty("catalina.base")+File.separator+UPLOAD_DIR;File dir=new File(dirPath);if(!dir.exists()&&!dir.mkdirs())throw new IOException("Unable to create certificate directory");file.write(dirPath+File.separator+storage);
            try(Connection c=connection();PreparedStatement q=c.prepareStatement("INSERT INTO certificates(title,category,level,year_label,sort_year,issuer,description,storage_name,file_type) VALUES(?,?,?,?,?,?,?,?,?)")){
                q.setString(1,r.getParameter("title"));q.setString(2,r.getParameter("category"));q.setString(3,r.getParameter("level"));q.setString(4,r.getParameter("yearLabel"));q.setInt(5,Integer.parseInt(r.getParameter("sortYear")));q.setString(6,r.getParameter("issuer"));q.setString(7,r.getParameter("description"));q.setString(8,storage);q.setString(9,type);q.executeUpdate();
            }
        }
        s.sendRedirect(r.getContextPath()+"/certificates/admin");
    }
    private void deleteCertificate(HttpServletRequest r,HttpServletResponse s)throws Exception{
        long id=Long.parseLong(r.getParameter("id"));String storage=null;
        try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT storage_name FROM certificates WHERE id=?")){q.setLong(1,id);try(ResultSet x=q.executeQuery()){if(x.next())storage=x.getString(1);}}
        if(storage!=null){try(Connection c=connection();PreparedStatement q=c.prepareStatement("DELETE FROM certificates WHERE id=?")){q.setLong(1,id);q.executeUpdate();}}
        if(storage!=null&&!usesCloudDatabase()){File f=new File(System.getProperty("catalina.base")+File.separator+UPLOAD_DIR+File.separator+storage);if(f.exists()&&!f.delete())getServletContext().log("Unable to delete certificate file: "+storage);}
        s.sendRedirect(r.getContextPath()+"/certificates/admin");
    }
    private void serveFile(String storage,HttpServletResponse s)throws IOException{
        if(!storage.matches("[A-Za-z0-9.-]+")){s.sendError(400);return;}
        if(usesCloudDatabase()){
            try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT file_type,file_content FROM certificates WHERE storage_name=?")){
                q.setString(1,storage);
                try(ResultSet x=q.executeQuery()){
                    if(!x.next()){s.sendError(404);return;}
                    Blob blob=x.getBlob("file_content");
                    if(blob==null){throw new IOException("Certificate file is missing");}
                    s.setContentType(x.getString("file_type"));s.setHeader("Content-Disposition","inline; filename=\""+storage+"\"");s.setContentLengthLong(blob.length());
                    try(InputStream in=blob.getBinaryStream()){byte[]b=new byte[8192];int n;while((n=in.read(b))!=-1)s.getOutputStream().write(b,0,n);}
                }
            }catch(SQLException e){throw new IOException("Unable to find certificate",e);}
            return;
        }
        String type=null;
        try(Connection c=connection();PreparedStatement q=c.prepareStatement("SELECT file_type FROM certificates WHERE storage_name=?")){q.setString(1,storage);try(ResultSet x=q.executeQuery()){if(x.next())type=x.getString(1);}}catch(SQLException e){throw new IOException("Unable to find certificate",e);}
        File f=new File(System.getProperty("catalina.base")+File.separator+UPLOAD_DIR+File.separator+storage);
        if(type==null||!f.isFile()){s.sendError(404);return;}
        s.setContentType(type);s.setHeader("Content-Disposition","inline; filename=\""+storage+"\"");s.setContentLengthLong(f.length());
        try(FileInputStream i=new FileInputStream(f);OutputStream o=s.getOutputStream()){byte[]b=new byte[8192];int n;while((n=i.read(b))!=-1)o.write(b,0,n);}
    }
}

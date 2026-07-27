package Book;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;


@WebServlet("/bookR")
public class bookR extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		PrintWriter out=response.getWriter();
		
		String id=request.getParameter("bookid");
		String bname=request.getParameter("bookname");
		String autor=request.getParameter("bookauthor");
		String price=request.getParameter("bookprice");
		
		B_Bean o=new B_Bean();
		o.setId(0);
		o.setBookname(bname);
		o.setAuthor(autor);
		o.setPrice(price);
		
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		cfg.addAnnotatedClass(B_Bean.class);
		SessionFactory factory=cfg.buildSessionFactory();
		Session s=factory.openSession();
		Transaction t=s.beginTransaction();
		
		s.save(o);
		t.commit();
		s.close();
		System.out.println("Data Insert Succussfully...");
		
		
		
	}

}

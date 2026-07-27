package Log;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import boss.Beanf;

@WebServlet("/login")  
public class LoginngPage extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		
		
		String name = request.getParameter("username");
		String pass = request.getParameter("userpass");
		
		
		HttpSession hs = request.getSession();
		hs.setAttribute(name,"Name1");
		
		Configuration cfg = new Configuration();
		cfg.configure("hibernate.cfg.xml");
		cfg.addAnnotatedClass(Beanf.class);
		
		SessionFactory factory = cfg.buildSessionFactory();
		Session session = factory.openSession();
		Transaction tr = session.beginTransaction();
		
		
		String hql = "from Beanf where username = :username and userpass = :userpass";
		
		
		Query query = session.createQuery(hql);
		query.setParameter("username", name);
		query.setParameter("userpass", pass);
		
		
		Beanf user = (Beanf) query.uniqueResult();
		
		
		if (user != null) {
			
			hs.setAttribute("user", user);
			
			
			RequestDispatcher rd = request.getRequestDispatcher("welcome.jsp");
			rd.forward(request, response);
		} else {
			
			out.print("Invalid username or password");
		}
		
		// Commit the transaction and close session
		tr.commit();
		session.close();
		factory.close();
	}
}

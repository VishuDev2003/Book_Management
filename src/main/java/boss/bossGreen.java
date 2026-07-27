package boss;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

@WebServlet("/bossGreen")
public class bossGreen extends HttpServlet {

    private static SessionFactory factory;

    @Override
    public void init() throws ServletException {
        Configuration cfg = new Configuration();
        cfg.configure("hibernate.cfg.xml");
        cfg.addAnnotatedClass(Beanf.class);
        factory = cfg.buildSessionFactory();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("username");
        String pass = request.getParameter("userpass");
        String email = request.getParameter("useremail");
        String gender = request.getParameter("usergender");

        Beanf t = new Beanf();
        t.setUsername(name);
        t.setUserpass(pass);
        t.setUseremail(email);
        t.setUsergender(gender);

        Session s = factory.openSession();
        Transaction tx = s.beginTransaction();

        s.save(t);
        tx.commit();

        s.close();

        out.println("<h2 style='color: green;'>Registration Successful!</h2>");
    }
}
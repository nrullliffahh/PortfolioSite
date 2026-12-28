package com.portfolio.controller;

import java.io.IOException;
import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.AddressException;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ContactController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final int MAX_REQUEST_BYTES = 16384;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-store");
        request.setCharacterEncoding("UTF-8");

        if (request.getContentLengthLong() > MAX_REQUEST_BYTES) {
            respond(response, HttpServletResponse.SC_BAD_REQUEST, "Message is too long.");
            return;
        }

        String name = trim(request.getParameter("name"));
        String email = trim(request.getParameter("email"));
        String text = trim(request.getParameter("message"));
        if (name.isEmpty() || name.length() > 100 || hasLineBreak(name)
                || email.isEmpty() || email.length() > 254 || hasLineBreak(email)
                || text.isEmpty() || text.length() > 5000) {
            respond(response, HttpServletResponse.SC_BAD_REQUEST, "Please check your name, email and message.");
            return;
        }

        InternetAddress replyTo;
        try {
            replyTo = new InternetAddress(email, true);
            replyTo.validate();
            if (!email.equals(replyTo.getAddress()) || replyTo.getPersonal() != null) {
                throw new AddressException("Invalid email address");
            }
        } catch (AddressException ex) {
            respond(response, HttpServletResponse.SC_BAD_REQUEST, "Please enter a valid email address.");
            return;
        }

        final String account = getServletContext().getInitParameter("contactEmail");
        final String password = System.getenv("PORTFOLIO_GMAIL_APP_PASSWORD");
        if (account == null || account.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            log("Contact email is not configured.");
            respond(response, HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Messaging is not configured yet. Please use the email address shown.");
            return;
        }

        Properties properties = new Properties();
        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");
        properties.put("mail.smtp.starttls.required", "true");
        properties.put("mail.smtp.ssl.checkserveridentity", "true");
        properties.put("mail.smtp.connectiontimeout", "10000");
        properties.put("mail.smtp.timeout", "10000");
        properties.put("mail.smtp.writetimeout", "10000");

        Session session = Session.getInstance(properties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(account, password);
            }
        });

        try {
            MimeMessage message = new MimeMessage(session);
            InternetAddress destination = new InternetAddress(account, true);
            destination.validate();
            message.setFrom(destination);
            message.setRecipient(Message.RecipientType.TO, destination);
            message.setReplyTo(new InternetAddress[] { replyTo });
            message.setSubject("Portfolio enquiry from " + name, "UTF-8");
            message.setText("Name: " + name + "\nEmail: " + email + "\n\n" + text, "UTF-8");
            Transport.send(message);
            respond(response, HttpServletResponse.SC_OK, "Message sent successfully.");
        } catch (MessagingException ex) {
            log("Could not send contact message.", ex);
            respond(response, HttpServletResponse.SC_BAD_GATEWAY, "Message could not be sent. Please try again or email me directly.");
        }
    }

    private static String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private static boolean hasLineBreak(String value) {
        return value.indexOf('\r') >= 0 || value.indexOf('\n') >= 0;
    }

    private static void respond(HttpServletResponse response, int status, String message) throws IOException {
        response.setStatus(status);
        response.getWriter().write("{\"message\":\"" + message + "\"}");
    }
}

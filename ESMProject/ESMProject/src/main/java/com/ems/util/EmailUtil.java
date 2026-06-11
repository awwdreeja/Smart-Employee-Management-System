package com.ems.util;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailUtil {
    public static void sendEmail(String toEmail, String subject, String body) {
        // Configure your SMTP settings (Example using a Mock/Local or Gmail server)
        final String fromEmail = "your-ems-email@gmail.com"; 
        final String password = "your-app-password"; 

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com"); 
        props.put("mail.smtp.port", "587"); 
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true"); 

        Authenticator auth = new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        };

        // Create a separate thread so web performance doesn't slow down during mail delivery
        new Thread(() -> {
            try {
                Session session = Session.getInstance(props, auth);
                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(fromEmail));
                message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
                message.setSubject(subject);
                message.setText(body);
                Transport.send(message);
            } catch (Exception e) {
                e.printStackTrace(); // Handle fallback error silently in background
            }
        }).start();
    }
}
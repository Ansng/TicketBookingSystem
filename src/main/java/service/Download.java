package service;

import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import entity.Booking;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import repository.BookingDao;

import com.itextpdf.text.Document;

import java.io.ByteArrayOutputStream;
@Service
public class Download {
    @Autowired
    private BookingDao bookingDao;

    public byte[] generateTicketPdf(int id) throws Exception {

        Booking booking = bookingDao.getById(id);
        String html =
                "<html>" +
                        "<body style='font-family: Arial; background-color:#f8f9fa; padding:20px;'>" +

                        "<div style='max-width:600px; margin:auto; border:2px dashed #0d6efd; border-radius:15px; padding:20px; background:white;'>" +

                        "<div style='display:flex; justify-content:space-between; align-items:center;'>" +
                        "<div>" +
                        "<h2 style='margin:0;'>SKYHIGH AIRWAYS</h2>" +
                        "<p style='margin:0; color:gray;'>Boarding Pass</p>" +
                        "</div>" +
                        "<div style='text-align:right;'>" +
                        "<h3 style='color:#0d6efd;'>ID: " + booking.getBookingId() + "</h3>" +
                        "</div>" +
                        "</div>" +

                        "<hr/>" +

                        "<div style='display:flex; justify-content:space-between; margin-top:20px;'>" +

                        "<div>" +
                        "<p style='font-size:12px; color:gray;'>PASSENGER</p>" +
                        "<h4 style='margin:0;'>" + booking.getPassengerName() + "</h4>" +
                        "</div>" +

                        "<div style='text-align:right;'>" +
                        "<p style='font-size:12px; color:gray;'>STATUS</p>" +
                        "<h4 style='color:green; margin:0;'>" + booking.getStatus() + "</h4>" +
                        "</div>" +

                        "</div>" +

                        "</div>" +

                        "</body></html>";

        ByteArrayOutputStream baos = new ByteArrayOutputStream();

        com.itextpdf.text.Document document = new com.itextpdf.text.Document();
        com.itextpdf.text.pdf.PdfWriter writer =
                com.itextpdf.text.pdf.PdfWriter.getInstance(document, baos);

        document.open();

        com.itextpdf.tool.xml.XMLWorkerHelper.getInstance()
                .parseXHtml(writer, document, new java.io.StringReader(html));

        document.close();

        return baos.toByteArray();
    }

}

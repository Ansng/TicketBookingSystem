package controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import service.BookingService;
import service.Download;

import javax.servlet.http.HttpServletResponse;
import java.io.OutputStream;
@Controller
public class DownloadController {
    @Autowired
    private Download download;

    @GetMapping("/downloadTicket/{id}")
    public void downloadTicket(@PathVariable("id") int id,
                               HttpServletResponse response) throws Exception {


        byte[] pdfData = download.generateTicketPdf(id);

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=ticket.pdf");

        OutputStream os = response.getOutputStream();
        os.write(pdfData);
        os.flush();
        os.close();
    }
}

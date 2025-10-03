package com.selfcare.servlet;

import com.selfcare.dao.EntryDAO;
import com.selfcare.model.Entry;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/entry")
public class EntryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        int userId = (int) s.getAttribute("userId");
        String op = req.getParameter("op");
        if ("delete".equals(op)) {
            int id = Integer.parseInt(req.getParameter("id"));
            EntryDAO.deleteEntry(id);
            resp.sendRedirect("dashboard.jsp");
            return;
        }
        if ("edit".equals(op)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Entry e = EntryDAO.findById(id);
            req.setAttribute("entry", e);
            req.getRequestDispatcher("editEntry.jsp").forward(req, resp);
            return;
        }

        List<Entry> list = EntryDAO.getEntriesForUser(userId);
        req.setAttribute("entries", list);
        req.getRequestDispatcher("dashboard.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        int userId = (int) s.getAttribute("userId");
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Entry e = new Entry();
            e.setUserId(userId);
            e.setEntryDate(Date.valueOf(req.getParameter("entry_date")));
            e.setWaterIntakeMl(Integer.parseInt(req.getParameter("water_intake_ml")));
            e.setSleepHours(Double.parseDouble(req.getParameter("sleep_hours")));
            e.setExerciseMinutes(Integer.parseInt(req.getParameter("exercise_minutes")));
            e.setMeditationMinutes(Integer.parseInt(req.getParameter("meditation_minutes")));
            e.setMood(req.getParameter("mood"));
            e.setNotes(req.getParameter("notes"));
            EntryDAO.addEntry(e);
            resp.sendRedirect("dashboard.jsp");
            return;
        } else if ("update".equals(action)) {
            Entry e = new Entry();
            e.setId(Integer.parseInt(req.getParameter("id")));
            e.setEntryDate(Date.valueOf(req.getParameter("entry_date")));
            e.setWaterIntakeMl(Integer.parseInt(req.getParameter("water_intake_ml")));
            e.setSleepHours(Double.parseDouble(req.getParameter("sleep_hours")));
            e.setExerciseMinutes(Integer.parseInt(req.getParameter("exercise_minutes")));
            e.setMeditationMinutes(Integer.parseInt(req.getParameter("meditation_minutes")));
            e.setMood(req.getParameter("mood"));
            e.setNotes(req.getParameter("notes"));
            EntryDAO.updateEntry(e);
            resp.sendRedirect("dashboard.jsp");
            return;
        }
        resp.sendRedirect("dashboard.jsp");
    }
}

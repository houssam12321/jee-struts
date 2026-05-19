package com.gestion.servlet;

import com.gestion.model.Employe;
import com.gestion.service.EmployeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/employes")
public class EmployeServlet extends HttpServlet {

    private EmployeService employeService = new EmployeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            // Supprimer un employé
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                try {
                    Long id = Long.parseLong(idParam);
                    boolean deleted = employeService.deleteById(id);
                    if (deleted) {
                        request.setAttribute("message", "Employé supprimé avec succès !");
                    } else {
                        request.setAttribute("error", "Employé non trouvé !");
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "ID invalide !");
                }
            }
        }

        // Récupérer tous les employés
        List<Employe> employes = employeService.findAll();
        request.setAttribute("employes", employes);

        // Afficher la JSP
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Récupérer les paramètres du formulaire
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String email = request.getParameter("email");
        String service = request.getParameter("service");
        String salaireStr = request.getParameter("salaire");

        // Validation simple
        if (nom != null && !nom.trim().isEmpty() && salaireStr != null) {
            try {
                Double salaire = Double.parseDouble(salaireStr);
                Employe employe = new Employe(null, nom, prenom, email, service, salaire);
                employeService.save(employe);
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Salaire invalide");
            }
        }

        // Rediriger vers la liste (doGet)
        response.sendRedirect(request.getContextPath() + "/employes");
    }
}
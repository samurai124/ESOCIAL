package org.example.esocial.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.esocial.model.Declaration;
import org.example.esocial.service.DeclarationService;

import java.io.IOException;
import java.util.List;


@WebServlet("/declaration")
public class DeclarationController extends HttpServlet {


    DeclarationService declarationService = new DeclarationService();

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException , IOException{
        String action = request.getParameter("action");
        if ("panel".equals(action)){
            panel(request,response);
        }

    }

    public void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException , IOException{
        int mois = Integer.parseInt(request.getParameter("mois"));
        int annee = Integer.parseInt(request.getParameter("annee"));
        declarationService.saveDeclaration(mois,annee,14);
        response.sendRedirect("/declaration?action=panel");
    }

    public void panel(HttpServletRequest request, HttpServletResponse response) throws ServletException , IOException{
        List<Declaration> declarations = declarationService.getAllDeclartion();
        request.setAttribute("declarations",declarations);
        request.getRequestDispatcher("/WEB-INF/views/declaration/declarationManagment.jsp").forward(request,response);
    }






}

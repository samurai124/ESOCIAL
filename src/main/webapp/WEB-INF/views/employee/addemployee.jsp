<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:employeur_layout>
    <jsp:attribute name="title">Nouveau employee</jsp:attribute>

    <jsp:body>
        <style>
            .page-header {
                margin-bottom: 30px;
                border-left: 5px solid #3498db;
                padding-left: 15px;
            }

            .page-header h2 {
                margin: 0;
                font-size: 24px;
                color: #2c3e50;
            }

            .page-header p {
                color: #7f8c8d;
                font-size: 14px;
                margin-top: 5px;
            }

            .form-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr); /* Two columns */
                gap: 25px;
                margin-top: 20px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
            }

            .form-group.full-width {
                grid-column: span 2;
            }

            .form-group label {
                font-size: 13px;
                text-transform: uppercase;
                letter-spacing: 1px;
                font-weight: 600;
                color: #95a5a6;
                margin-bottom: 8px;
            }

            .form-group input {
                padding: 12px 0;
                border: none;
                border-bottom: 2px solid #ecf0f1;
                font-size: 16px;
                background: transparent;
                transition: border-color 0.3s ease;
            }

            .form-group input:focus {
                outline: none;
                border-bottom-color: #3498db;
            }

            .actions-row {
                margin-top: 40px;
                display: flex;
                justify-content: flex-end;
                gap: 15px;
            }

            .btn {
                padding: 12px 30px;
                border-radius: 4px;
                font-weight: 600;
                cursor: pointer;
                transition: 0.3s;
                border: none;
            }

            .btn-save {
                background-color: #2c3e50;
                color: white;
            }

            .btn-save:hover {
                background-color: #34495e;
            }

            .btn-cancel {
                background-color: #ecf0f1;
                color: #7f8c8d;
                text-decoration: none;
                line-height: 40px;
                text-align: center;
            }
        </style>

        <div class="page-header">
            <h2>Gestion des Assurés</h2>
            <p>Enregistrement d'un nouvel employé dans le système e-Social</p>
        </div>

        <form action="employee" method="post">
            <input type="hidden" name="action" value="save"/>
            <div class="form-grid">
                <div class="form-group">
                    <label>Salaire de Base</label>
                    <input type="number" step="0.01" name="salary" placeholder="5000.00" required>
                </div>

                <div class="form-group full-width">
                    <label>Nom et Prénom</label>
                    <input type="text" name="employee_name" placeholder="Entrez le nom complet de l'assuré" required>
                </div>
            </div>

            <div class="actions-row">
<%--                <a href="employees?action=list" class="btn btn-cancel">Annuler</a>--%>
                <button type="submit" class="btn btn-save">Confirmer l'inscription</button>
            </div>
        </form>
    </jsp:body>
</t:employeur_layout>
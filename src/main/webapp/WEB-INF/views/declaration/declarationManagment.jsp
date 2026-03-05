<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<t:employeur_layout>
    <jsp:attribute name="title">Declarations Management</jsp:attribute>
    <jsp:body>
        <style>
            :root {
                --text-main: #2d3436;
                --text-light: #636e72;
                --accent: #0984e3;
                --bg: #ffffff;
                --border: #f1f2f6;
                --delete: #ff7675;
                --delete-hover: #d63031;
            }

            .container {
                max-width: 1000px;
                margin: 0 auto;
                padding: 20px;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                padding: 10px 0;
            }

            .header h1 {
                font-size: 24px;
                font-weight: 600;
                color: var(--text-main);
                letter-spacing: -0.5px;
            }

            .btn-new {
                background-color: var(--text-main);
                color: white;
                text-decoration: none;
                font-size: 13px;
                font-weight: 500;
                padding: 10px 22px;
                border-radius: 6px;
                transition: all 0.2s ease;
                border: none;
                cursor: pointer;
            }

            .btn-new:hover {
                background-color: var(--accent);
                transform: translateY(-1px);
                box-shadow: 0 4px 12px rgba(9, 132, 227, 0.2);
            }

            .table-container {
                background: white;
                border: 1px solid var(--border);
                border-radius: 12px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.03);
                overflow: hidden;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            thead th {
                background-color: #f8f9fa;
                text-align: left;
                font-size: 11px;
                text-transform: uppercase;
                color: var(--text-light);
                padding: 15px 25px;
                border-bottom: 2px solid var(--border);
                letter-spacing: 1px;
            }

            tbody td {
                padding: 18px 25px;
                font-size: 14px;
                color: var(--text-main);
                border-bottom: 1px solid var(--border);
                vertical-align: middle;
            }

            .date-badge {
                font-size: 12px;
                color: var(--text-light);
                background: #f8f9fa;
                padding: 4px 8px;
                border-radius: 4px;
            }

            .action-link {
                color: white;
                text-decoration: none;
                font-size: 11px;
                font-weight: 600;
                background: var(--delete);
                padding: 6px 14px;
                border-radius: 4px;
                transition: all 0.2s;
                text-transform: uppercase;
            }

            .action-link:hover {
                background: var(--delete-hover);
                box-shadow: 0 2px 8px rgba(214, 48, 49, 0.2);
            }

            /* Modal Styles */
            .modal-overlay {
                position: fixed;
                top: 0; left: 0;
                width: 100%; height: 100%;
                background: rgba(0, 0, 0, 0.4);
                display: none;
                justify-content: center;
                align-items: center;
                z-index: 2000;
                backdrop-filter: blur(3px);
            }

            .modal-content {
                background: white;
                padding: 35px;
                width: 100%;
                max-width: 420px;
                border-radius: 12px;
            }

            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
            }

            .form-group { margin-bottom: 18px; }
            .form-group label {
                display: block; font-size: 11px; text-transform: uppercase;
                font-weight: 600; color: var(--text-light); margin-bottom: 6px;
            }
            .form-group input, .form-group select {
                width: 100%; padding: 12px; border: 1px solid var(--border);
                border-radius: 6px; font-size: 14px; outline: none;
            }

            .btn-submit {
                width: 100%; background: var(--text-main); color: white;
                padding: 14px; border: none; border-radius: 6px;
                font-weight: 600; cursor: pointer; margin-top: 10px;
            }

            .modal-open { display: flex !important; }
        </style>

        <div class="container">
            <div class="header">
                <h1>Declarations.</h1>
                <button class="btn-new" onclick="toggleModal()">+ New Declaration</button>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>Période (Mois/Année)</th>
                        <th>Date de création</th>
                        <th>Employeur</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${declarations}" var="dec">
                        <tr>
                            <td>
                                <span style="font-weight: 600;">${dec.mois} / ${dec.annee}</span>
                            </td>
                            <td><span class="date-badge">${dec.date}</span></td>
                            <td><span style="color: var(--text-light);">${dec.employeur.raisonSociale}</span></td>
                            <td style="text-align: right;">
                                <a href="${pageContext.request.contextPath}/declaration?action=delete&id=${dec.id}"
                                   onclick="return confirm('Delete this declaration?')"
                                   class="action-link">Remove</a>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty declarations}">
                        <tr>
                            <td colspan="4" style="text-align: center; color: var(--text-light); padding: 50px;">
                                No declarations found.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="modal-overlay" id="declarationModal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 style="font-size: 18px; font-weight: 600;">Add Declaration</h2>
                    <span style="cursor:pointer; font-size: 24px;" onclick="toggleModal()">&times;</span>
                </div>

                <form action="${pageContext.request.contextPath}/declaration" method="post">
                    <input type="hidden" name="action" value="save" />

                    <div class="form-group">
                        <label>Mois (1-12)</label>
                        <input type="number" name="mois" min="1" max="12" required placeholder="Ex: 3">
                    </div>

                    <div class="form-group">
                        <label>Année</label>
                        <input type="number" name="annee" min="2020" max="2030" required placeholder="Ex: 2026">
                    </div>

                    <button type="submit" class="btn-submit">Generate Declaration</button>
                </form>
            </div>
        </div>

        <script>
            function toggleModal() {
                const modal = document.getElementById('declarationModal');
                modal.classList.toggle('modal-open');
            }

            window.onclick = function(event) {
                const modal = document.getElementById('declarationModal');
                if (event.target == modal) {
                    toggleModal();
                }
            }
        </script>
    </jsp:body>
</t:employeur_layout>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<t:admin_layout>
    <jsp:attribute name="title">Directory - Employers Management</jsp:attribute>
    <jsp:body>
        <style>
            :root {
                --text-main: #2d3436;
                --text-light: #636e72;
                --accent: #0984e3;
                --bg: #ffffff;
                --border: #f1f2f6;
                --delet : #ca3d3d;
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

            tbody tr:last-child td {
                border-bottom: none;
            }

            tbody tr:hover {
                background-color: #fafbfc;
            }

            .company-name {
                font-weight: 600;
                display: block;
                color: var(--text-main);
            }

            .secteur-badge {
                font-size: 12px;
                color: var(--text-light);
            }

            code {
                background: #f1f2f6;
                padding: 4px 8px;
                border-radius: 4px;
                font-family: monospace;
                font-size: 12px;
                color: var(--accent);
            }

            .action-link {
                color: var(--text-light);
                text-decoration: none;
                font-size: 12px;
                font-weight: 600;
                border: 1px solid var(--border);
                padding: 6px 12px;
                border-radius: 4px;
                transition: all 0.2s;
                background: var(--delet);
            }

            .action-link:hover {
                background: var(--text-main);
                color: white;
                border-color: var(--text-main);
            }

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
                box-shadow: 0 20px 50px rgba(0,0,0,0.15);
            }

            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
            }

            .close-btn {
                font-size: 24px;
                cursor: pointer;
                color: var(--text-light);
            }

            .form-group {
                margin-bottom: 18px;
            }

            .form-group label {
                display: block;
                font-size: 11px;
                text-transform: uppercase;
                font-weight: 600;
                color: var(--text-light);
                margin-bottom: 6px;
            }

            .form-group input {
                width: 100%;
                padding: 12px;
                border: 1px solid var(--border);
                border-radius: 6px;
                font-size: 14px;
                outline: none;
            }

            .form-group input:focus {
                border-color: var(--accent);
            }

            .btn-submit {
                width: 100%;
                background: var(--text-main);
                color: white;
                padding: 14px;
                border: none;
                border-radius: 6px;
                font-weight: 600;
                cursor: pointer;
                margin-top: 10px;
            }

            .modal-open { display: flex !important; }
        </style>

        <div class="container">
            <div class="header">
                <h1>Directory.</h1>
                <button class="btn-new" onclick="toggleModal()">+ Add Employer</button>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>Raison Sociale</th>
                        <th>ID Ref</th>
                        <th>Secteur</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${employeurs}" var="emp">
                        <tr>
                            <td><span class="company-name">${emp.raisonSociale}</span></td>
                            <td><code>#${emp.id}</code></td>
                            <td><span class="secteur-badge">${emp.secteurActivite}</span></td>
                            <td style="text-align: right;">
                                <a href="${pageContext.request.contextPath}/employeur?action=delet&id=${emp.id}"  onclick="return confirm('Delete this item?')" class="action-link">delete</a>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty employeurs}">
                        <tr>
                            <td colspan="4" style="text-align: center; color: var(--text-light); padding: 50px;">
                                No records found in the directory.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="modal-overlay" id="employerModal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 style="font-size: 18px; font-weight: 600;">Create Entry</h2>
                    <span class="close-btn" onclick="toggleModal()">&times;</span>
                </div>

                <form action="${pageContext.request.contextPath}/employeur" method="get">
                    <input type="hidden" name="action" value="save" />
                    <div class="form-group">
                        <label>Raison Sociale</label>
                        <input type="text" name="raisonSociale" required placeholder="Ex: Tech Solutions LLC">
                    </div>

                    <div class="form-group">
                        <label>Secteur d'Activité</label>
                        <input type="text" name="secteurActivite" required placeholder="Ex: Informatique">
                    </div>
                    <button type="submit" class="btn-submit">Confirm & Save</button>
                </form>
            </div>
        </div>

        <script>
            function toggleModal() {
                const modal = document.getElementById('employerModal');
                modal.classList.toggle('modal-open');
            }

            // Close on outside click
            window.onclick = function(event) {
                const modal = document.getElementById('employerModal');
                if (event.target == modal) {
                    toggleModal();
                }
            }
        </script>
    </jsp:body>
</t:admin_layout>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <c:set var="isEdit" value="${not empty student}" />
    <title>${isEdit ? 'Modifier' : 'Ajouter'} un étudiant — StudentHub</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f0f4f8;
            color: #111827;
            min-height: 100vh;
        }

        /* ── Topbar ── */
        .topbar {
            background: #fff;
            border-bottom: 1px solid #e5e7eb;
            padding: .9rem 2rem;
            display: flex;
            align-items: center;
            gap: .75rem;
        }

        .topbar-logo {
            width: 32px; height: 32px;
            border-radius: 8px;
            background: linear-gradient(135deg, #1a56db, #0e9f6e);
            display: flex; align-items: center; justify-content: center;
        }

        .topbar-logo svg { width: 18px; height: 18px; fill: #fff; }

        .topbar-title { font-size: 1.05rem; font-weight: 700; color: #111827; }
        .topbar-title span { color: #1a56db; }

        .topbar-sep { color: #d1d5db; margin: 0 .4rem; }
        .topbar-page { font-size: .92rem; color: #6b7280; font-weight: 500; }

        /* ── Layout ── */
        .page {
            max-width: 580px;
            margin: 3rem auto;
            padding: 0 1.5rem;
        }

        /* ── Back link ── */
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            color: #6b7280;
            text-decoration: none;
            font-size: .88rem;
            font-weight: 500;
            margin-bottom: 1.5rem;
            transition: color .15s;
        }

        .back-link:hover { color: #1a56db; }
        .back-link svg { width: 15px; height: 15px; fill: none; stroke: currentColor; stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }

        /* ── Card ── */
        .card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 1px 4px rgba(0,0,0,.07), 0 6px 24px rgba(0,0,0,.06);
            overflow: hidden;
        }

        .card-header {
            padding: 1.8rem 2rem 1.5rem;
            border-bottom: 1px solid #f3f4f6;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .header-icon {
            width: 48px; height: 48px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }

        .header-icon.add  { background: #eff6ff; }
        .header-icon.edit { background: #fef3c7; }
        .header-icon svg  { width: 24px; height: 24px; fill: none; stroke-width: 2; stroke-linecap: round; stroke-linejoin: round; }
        .header-icon.add  svg { stroke: #1a56db; }
        .header-icon.edit svg { stroke: #d97706; }

        .card-header h1 {
            font-size: 1.25rem;
            font-weight: 700;
            color: #111827;
        }

        .card-header p {
            font-size: .85rem;
            color: #9ca3af;
            margin-top: .2rem;
        }

        /* ── Form body ── */
        .card-body { padding: 2rem; }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem;
        }

        .field { display: flex; flex-direction: column; gap: .45rem; }
        .field.full { grid-column: 1 / -1; }

        label {
            font-size: .8rem;
            font-weight: 600;
            color: #374151;
            text-transform: uppercase;
            letter-spacing: .05em;
        }

        input {
            padding: .72rem 1rem;
            border: 1.5px solid #e5e7eb;
            border-radius: 9px;
            font-size: .95rem;
            font-family: inherit;
            color: #111827;
            background: #fafafa;
            transition: border-color .2s, box-shadow .2s, background .2s;
            outline: none;
        }

        input:focus {
            border-color: #1a56db;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(26,86,219,.12);
        }

        input::placeholder { color: #d1d5db; }

        /* ── Footer ── */
        .card-footer {
            padding: 1.5rem 2rem;
            border-top: 1px solid #f3f4f6;
            display: flex;
            gap: .75rem;
            justify-content: flex-end;
        }

        .btn-cancel {
            padding: .7rem 1.5rem;
            background: transparent;
            border: 1.5px solid #e5e7eb;
            border-radius: 9px;
            color: #6b7280;
            font-size: .92rem;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: border-color .15s, color .15s;
        }

        .btn-cancel:hover { border-color: #9ca3af; color: #374151; }

        .btn-submit {
            padding: .7rem 1.8rem;
            background: #1a56db;
            border: none;
            border-radius: 9px;
            color: #fff;
            font-size: .92rem;
            font-weight: 600;
            font-family: inherit;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: .45rem;
            transition: background .2s, transform .15s, box-shadow .2s;
            box-shadow: 0 2px 8px rgba(26,86,219,.3);
        }

        .btn-submit:hover { background: #1648c0; transform: translateY(-1px); box-shadow: 0 4px 14px rgba(26,86,219,.4); }
        .btn-submit svg { width: 16px; height: 16px; fill: none; stroke: #fff; stroke-width: 2.5; stroke-linecap: round; stroke-linejoin: round; }
    </style>
</head>
<body>

    <header class="topbar">
        <div class="topbar-logo">
            <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        </div>
        <span class="topbar-title">Student<span>Hub</span></span>
        <span class="topbar-sep">/</span>
        <span class="topbar-page">${isEdit ? 'Modifier un étudiant' : 'Ajouter un étudiant'}</span>
    </header>

    <main class="page">

        <a href="${pageContext.request.contextPath}/students?action=list" class="back-link">
            <svg viewBox="0 0 24 24"><polyline points="15 18 9 12 15 6"/></svg>
            Retour à la liste
        </a>

        <div class="card">

            <div class="card-header">
                <c:choose>
                    <c:when test="${isEdit}">
                        <div class="header-icon edit">
                            <svg viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                        </div>
                        <div>
                            <h1>Modifier un étudiant</h1>
                            <p>Mettez à jour les informations ci-dessous.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="header-icon add">
                            <svg viewBox="0 0 24 24"><path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="8.5" cy="7" r="4"/><line x1="20" y1="8" x2="20" y2="14"/><line x1="23" y1="11" x2="17" y2="11"/></svg>
                        </div>
                        <div>
                            <h1>Ajouter un étudiant</h1>
                            <p>Remplissez les informations du nouvel étudiant.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <form action="${pageContext.request.contextPath}/students" method="post">

                <input type="hidden" name="action" value="${isEdit ? 'edit' : 'add'}"/>
                <c:if test="${isEdit}">
                    <input type="hidden" name="id" value="${student.id}"/>
                </c:if>

                <div class="card-body">
                    <div class="form-grid">

                        <div class="field">
                            <label for="firstName">Prénom</label>
                            <input type="text" id="firstName" name="firstName"
                                   value="${isEdit ? student.firstName : ''}"
                                   placeholder="ex : Mohamed" required>
                        </div>

                        <div class="field">
                            <label for="lastName">Nom</label>
                            <input type="text" id="lastName" name="lastName"
                                   value="${isEdit ? student.lastName : ''}"
                                   placeholder="ex : Alami" required>
                        </div>

                        <div class="field full">
                            <label for="email">Adresse email</label>
                            <input type="email" id="email" name="email"
                                   value="${isEdit ? student.email : ''}"
                                   placeholder="ex : m.alami@uca.ma" required>
                        </div>

                        <div class="field">
                            <label for="age">Âge</label>
                            <input type="number" id="age" name="age" min="16" max="99"
                                   value="${isEdit ? student.age : ''}"
                                   placeholder="ex : 21" required>
                        </div>

                    </div>
                </div>

                <div class="card-footer">
                    <a href="${pageContext.request.contextPath}/students?action=list" class="btn-cancel">
                        Annuler
                    </a>
                    <button type="submit" class="btn-submit">
                        <c:choose>
                            <c:when test="${isEdit}">
                                <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
                                Enregistrer les modifications
                            </c:when>
                            <c:otherwise>
                                <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                                Ajouter l'étudiant
                            </c:otherwise>
                        </c:choose>
                    </button>
                </div>

            </form>

        </div>

    </main>

</body>
</html>

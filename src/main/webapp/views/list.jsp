<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Étudiants — StudentHub</title>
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
            flex-shrink: 0;
        }

        .topbar-logo svg { width: 18px; height: 18px; fill: #fff; }

        .topbar-title {
            font-size: 1.05rem;
            font-weight: 700;
            color: #111827;
        }

        .topbar-title span { color: #1a56db; }

        /* ── Layout ── */
        .page {
            max-width: 1100px;
            margin: 2.5rem auto;
            padding: 0 1.5rem;
        }

        /* ── Page header ── */
        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .page-header h1 {
            font-size: 1.6rem;
            font-weight: 700;
            color: #111827;
        }

        .page-header .count {
            display: inline-block;
            margin-left: .6rem;
            padding: .2rem .65rem;
            background: #e0e7ff;
            color: #3730a3;
            font-size: .78rem;
            font-weight: 600;
            border-radius: 999px;
            vertical-align: middle;
        }

        /* ── Add button ── */
        .btn-add {
            display: inline-flex;
            align-items: center;
            gap: .45rem;
            padding: .65rem 1.3rem;
            background: #1a56db;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-size: .9rem;
            font-weight: 600;
            transition: background .2s, transform .15s;
        }

        .btn-add:hover { background: #1648c0; transform: translateY(-1px); }
        .btn-add svg { width: 16px; height: 16px; fill: none; stroke: #fff; stroke-width: 2.5; stroke-linecap: round; stroke-linejoin: round; }

        /* ── Card ── */
        .card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 1px 4px rgba(0,0,0,.07), 0 4px 16px rgba(0,0,0,.05);
            overflow: hidden;
        }

        /* ── Table ── */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead tr {
            background: #f8fafc;
            border-bottom: 2px solid #e5e7eb;
        }

        th {
            padding: .85rem 1.2rem;
            text-align: left;
            font-size: .75rem;
            font-weight: 700;
            color: #6b7280;
            text-transform: uppercase;
            letter-spacing: .07em;
        }

        tbody tr {
            border-bottom: 1px solid #f3f4f6;
            transition: background .15s;
        }

        tbody tr:last-child { border-bottom: none; }
        tbody tr:hover { background: #f8fafc; }

        td {
            padding: 1rem 1.2rem;
            font-size: .92rem;
            color: #374151;
            vertical-align: middle;
        }

        /* ── Avatar badge ── */
        .avatar {
            width: 36px; height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, #c7d2fe, #a5f3fc);
            color: #1e40af;
            font-weight: 700;
            font-size: .8rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: .75rem;
            flex-shrink: 0;
        }

        .name-cell { display: flex; align-items: center; }

        .name-full { font-weight: 600; color: #111827; }

        /* ── ID badge ── */
        .id-badge {
            display: inline-block;
            padding: .2rem .55rem;
            background: #f3f4f6;
            color: #6b7280;
            font-size: .78rem;
            font-weight: 600;
            border-radius: 6px;
            font-family: monospace;
        }

        /* ── Age badge ── */
        .age-badge {
            display: inline-block;
            padding: .25rem .6rem;
            background: #ecfdf5;
            color: #065f46;
            font-size: .82rem;
            font-weight: 600;
            border-radius: 6px;
        }

        /* ── Email ── */
        .email-link {
            color: #1a56db;
            text-decoration: none;
            font-size: .88rem;
        }

        .email-link:hover { text-decoration: underline; }

        /* ── Actions ── */
        .actions { display: flex; align-items: center; gap: .5rem; }

        .btn-edit {
            display: inline-flex; align-items: center; gap: .35rem;
            padding: .4rem .9rem;
            background: #eff6ff;
            color: #1a56db;
            text-decoration: none;
            border-radius: 7px;
            font-size: .82rem;
            font-weight: 600;
            border: 1px solid #dbeafe;
            transition: background .15s, border-color .15s;
        }

        .btn-edit:hover { background: #dbeafe; }
        .btn-edit svg { width: 13px; height: 13px; fill: none; stroke: currentColor; stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }

        .btn-delete {
            display: inline-flex; align-items: center; gap: .35rem;
            padding: .4rem .9rem;
            background: #fff5f5;
            color: #dc2626;
            border: 1px solid #fee2e2;
            border-radius: 7px;
            font-size: .82rem;
            font-weight: 600;
            cursor: pointer;
            font-family: inherit;
            transition: background .15s, border-color .15s;
        }

        .btn-delete:hover { background: #fee2e2; }
        .btn-delete svg { width: 13px; height: 13px; fill: none; stroke: currentColor; stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }

        .delete-form { display: inline; }

        /* ── Empty state ── */
        .empty {
            padding: 4rem 2rem;
            text-align: center;
            color: #9ca3af;
        }

        .empty svg { width: 48px; height: 48px; margin-bottom: 1rem; opacity: .4; fill: none; stroke: #9ca3af; stroke-width: 1.5; stroke-linecap: round; stroke-linejoin: round; }
        .empty p { font-size: 1rem; margin-bottom: 1.5rem; }
    </style>
</head>
<body>

    <header class="topbar">
        <div class="topbar-logo">
            <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        </div>
        <span class="topbar-title">Student<span>Hub</span></span>
    </header>

    <main class="page">

        <div class="page-header">
            <h1>
                Liste des étudiants
                <c:if test="${not empty students}">
                    <span class="count">${students.size()}</span>
                </c:if>
            </h1>
            <a href="${pageContext.request.contextPath}/students?action=add" class="btn-add">
                <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Ajouter un étudiant
            </a>
        </div>

        <div class="card">
            <c:choose>
                <c:when test="${empty students}">
                    <div class="empty">
                        <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                        <p>Aucun étudiant enregistré pour le moment.</p>
                        <a href="${pageContext.request.contextPath}/students?action=add" class="btn-add" style="display:inline-flex;">
                            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                            Ajouter le premier étudiant
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Étudiant</th>
                                <th>Email</th>
                                <th>Âge</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${students}">
                                <tr>
                                    <td><span class="id-badge">#${s.id}</span></td>
                                    <td>
                                        <div class="name-cell">
                                            <div class="avatar">
    ${s.firstName.charAt(0)}${s.lastName.charAt(0)}


                                            </div>
                                            <span class="name-full">${s.firstName} ${s.lastName}</span>
                                        </div>
                                    </td>
                                    <td><a href="mailto:${s.email}" class="email-link">${s.email}</a></td>
                                    <td><span class="age-badge">${s.age} ans</span></td>
                                    <td>
                                        <div class="actions">
                                            <a href="${pageContext.request.contextPath}/students?action=edit&id=${s.id}" class="btn-edit">
                                                <svg viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                                                Modifier
                                            </a>
                                            <form action="${pageContext.request.contextPath}/students" method="post" class="delete-form">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${s.id}">
                                                <button type="submit" class="btn-delete"
                                                    onclick="return confirm('Supprimer ${s.firstName} ${s.lastName} ?')">
                                                    <svg viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6"/><path d="M14 11v6"/><path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
                                                    Supprimer
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

    </main>

</body>
</html>

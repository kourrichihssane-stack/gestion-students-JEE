<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudentHub — Gestion des étudiants</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .hero {
            text-align: center;
            padding: 3rem 2rem;
        }

        .logo-ring {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #1a56db, #0e9f6e);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem;
            box-shadow: 0 8px 32px rgba(26,86,219,.25);
        }

        .logo-ring svg { width: 40px; height: 40px; fill: #fff; }

        h1 {
            font-size: 2.6rem;
            font-weight: 700;
            color: #111827;
            letter-spacing: -0.03em;
            line-height: 1.15;
        }

        h1 span { color: #1a56db; }

        .subtitle {
            margin-top: .75rem;
            font-size: 1.05rem;
            color: #6b7280;
        }

        .cta {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            margin-top: 2.5rem;
            padding: .85rem 2rem;
            background: #1a56db;
            color: #fff;
            text-decoration: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            box-shadow: 0 4px 14px rgba(26,86,219,.35);
            transition: background .2s, transform .15s, box-shadow .2s;
        }

        .cta:hover {
            background: #1648c0;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(26,86,219,.45);
        }

        .cta svg { width: 18px; height: 18px; fill: none; stroke: #fff; stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }

        .stats {
            display: flex;
            gap: 2rem;
            justify-content: center;
            margin-top: 3.5rem;
        }

        .stat {
            text-align: center;
        }

        .stat-value {
            font-size: 1.6rem;
            font-weight: 700;
            color: #1a56db;
        }

        .stat-label {
            font-size: .8rem;
            color: #9ca3af;
            text-transform: uppercase;
            letter-spacing: .06em;
            margin-top: .2rem;
        }

        .divider {
            width: 1px;
            background: #e5e7eb;
            align-self: stretch;
        }
    </style>
</head>
<body>
    <div class="hero">

        <div class="logo-ring">
            <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        </div>

        <h1>Student<span>Hub</span></h1>
        <p class="subtitle">Plateforme de gestion des étudiants — simple, rapide, efficace.</p>

        <a href="<%= request.getContextPath() %>/students?action=list" class="cta">
            <svg viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
            Accéder au tableau de bord
        </a>

        <div class="stats">
            <div class="stat">
                <div class="stat-value">CRUD</div>
                <div class="stat-label">Opérations</div>
            </div>
            <div class="divider"></div>
            <div class="stat">
                <div class="stat-value">MVC</div>
                <div class="stat-label">Architecture</div>
            </div>
            <div class="divider"></div>
            <div class="stat">
                <div class="stat-value">MySQL</div>
                <div class="stat-label">Base de données</div>
            </div>
        </div>

    </div>
</body>
</html>

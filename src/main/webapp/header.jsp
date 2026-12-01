<!doctype html>
<html lang="pt-br">
    <head>
        <title>Capitulando</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="theme-color" content="#f6f0e4">
        <script src="assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="assets/css/estilos.css"/>
        <link rel="shortcut icon" href="assets/img/cursos.png" type="image/x-icon">
    </head>
    <body>
        <%
            /* Descobre a página atual para marcar o item de menu ativo (antes, "Início" ficava sempre ativo). */
            String uriAtual = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
            if (uriAtual == null) { uriAtual = request.getRequestURI(); }
            String ctxAtual = request.getContextPath();
            if (ctxAtual != null && !ctxAtual.isEmpty() && uriAtual.startsWith(ctxAtual)) {
                uriAtual = uriAtual.substring(ctxAtual.length());
            }
            String paginaAtual = uriAtual.replaceAll("^/+", "").replaceAll("/.*$", "").replaceAll("\\.jsp$", "");
            if (paginaAtual.isEmpty()) { paginaAtual = "index"; }
            boolean menuOpcoesAtivo = paginaAtual.matches("login|cadastroUsuario|cadastroProjeto|listaProjeto|editarProjeto|selecaoProjeto|minhasPostagens|novaPostagem|editarPostagem");
        %>
        <header>
            <div class="container">
                <nav class="navbar navbar-expand-lg bg-success-subtle" aria-label="Navegação principal">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="index" aria-label="Capitulando - página inicial">
                            <img src="assets/img/cursos.png" alt="" width="46" height="46">
                            <span class="navbar-brand__name">Capitulando</span>
                        </a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Toggle navigation">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNavDropdown">
                            <ul class="navbar-nav">
                                <% if (session.getAttribute("usuarioLogado") == null) { %>
                                    <li class="nav-item">
                                        <a class="nav-link<%= "index".equals(paginaAtual) ? " active" : "" %>" <%= "index".equals(paginaAtual) ? "aria-current=\"page\"" : "" %> href="index">Inicio</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link<%= "home".equals(paginaAtual) ? " active" : "" %>" <%= "home".equals(paginaAtual) ? "aria-current=\"page\"" : "" %> href="home">Home</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link<%= "contatos".equals(paginaAtual) ? " active" : "" %>" <%= "contatos".equals(paginaAtual) ? "aria-current=\"page\"" : "" %> href="contatos">Contatos</a>
                                    </li>
                                <% } %>
                                <li class="nav-item">
                                    <a class="nav-link<%= "postagens".equals(paginaAtual) ? " active" : "" %>" <%= "postagens".equals(paginaAtual) ? "aria-current=\"page\"" : "" %> href="postagens">Notícias e artigos</a>
                                </li>
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle<%= menuOpcoesAtivo ? " active" : "" %>" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                        Opções
                                    </a>
                                    <ul class="dropdown-menu">
                                        <% if (session.getAttribute("usuarioLogado") != null) { %>
                                            <li><a class="dropdown-item<%= "cadastroProjeto".equals(paginaAtual) ? " active" : "" %>" href="cadastroProjeto">Inserir Projetos</a></li>
                                            <li><a class="dropdown-item<%= "listaProjeto".equals(paginaAtual) ? " active" : "" %>" href="listaProjeto">Listar Projetos</a></li>
                                            <li><hr class="dropdown-divider"></li>
                                        <% } %>
                                        <% if (session.getAttribute("usuarioLogado") != null) { %>
                                            <li><a class="dropdown-item<%= "minhasPostagens".equals(paginaAtual) ? " active" : "" %>" href="minhasPostagens">Minhas postagens</a></li>
                                            <li><a class="dropdown-item" href="logout">Sair</a></li>
                                        <% } else { %>
                                            <li><a class="dropdown-item<%= "login".equals(paginaAtual) ? " active" : "" %>" href="login">Iniciar Sessão</a></li>
                                        <% } %>
                                    </ul>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>
            </div>
        </header>
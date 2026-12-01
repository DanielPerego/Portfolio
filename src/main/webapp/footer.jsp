<footer>
    <div class="container">
        <div class="footer__grid">
            <div class="footer__brand">
                <a class="footer__logo" href="index" aria-label="Página inicial">
                    <img src="assets/img/cursos.png" alt="" width="52" height="52">
                </a>
                <p class="footer__title">Capitulando</p>
                <p class="footer__text">
                    Site criado por Daniel Perego Viero para a disciplina Programação I do Ensino Médio Integrado - Informática do Instituto Federal Catarinense - Campus Videira.
                </p>
            </div>
            <nav class="footer__nav" aria-labelledby="footer-nav-titulo">
                <h2 class="footer__heading" id="footer-nav-titulo">Navegação</h2>
                <ul class="footer__list">
                    <% if (session.getAttribute("usuarioLogado") == null) { %>
                        <li><a href="index">Inicio</a></li>
                        <li><a href="home">Home</a></li>
                        <li><a href="contatos">Contatos</a></li>
                    <% } %>
                    <li><a href="postagens">Notícias e artigos</a></li>
                </ul>
            </nav>
            <nav class="footer__nav" aria-labelledby="footer-conta-titulo">
                <h2 class="footer__heading" id="footer-conta-titulo">Opções</h2>
                <ul class="footer__list">
                    <% if (session.getAttribute("usuarioLogado") != null) { %>
                        <li><a href="cadastroProjeto">Inserir Projetos</a></li>
                        <li><a href="listaProjeto">Listar Projetos</a></li>
                        <li><a href="minhasPostagens">Minhas postagens</a></li>
                        <li><a href="logout">Sair</a></li>
                    <% } else { %>
                        <li><a href="login">Iniciar Sessão</a></li>
                    <% } %>
                </ul>
            </nav>
        </div>
        <div class="footer__bottom">
            Todos os direitos reservados &copy; 2026
        </div>
    </div>
</footer>
</body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>
<jsp:include page="header.jsp" />

<div class="container">
    <h1>Notícias e artigos</h1>
    <p>Publicações da comunidade.</p>
    <% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>
    
    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="alert alert-info">Ainda não existem publicações.</div>
    <% } %>
    
    <% if (postagens != null) { for (Postagem postagem : postagens) { %>
        <article class="post">
            <h2 class="post__title"><%= postagem.getTitulo() %></h2>
            
            <% if (postagem.getImagem() != null) { %>
                <figure class="post__figure">
                    <img class="post__media" src="<%= postagem.getImagem() %>" alt="Imagem da postagem" loading="lazy" decoding="async">
                </figure>
            <% } %>
            
            <p class="post__body"><%= postagem.getConteudo() %></p>
            <small class="post__meta">Publicado por <strong><%= postagem.getAutorNome() %></strong> em
                <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
            </small>
        </article>
    <% } } %>
</div>
<jsp:include page="footer.jsp" />

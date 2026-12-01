
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/estilos.css" rel="stylesheet">
    <title>Erro interno</title>
</head>
<body>
<main class="error-page">
    <h1>Ops! Ocorreu um problema.</h1>
    <p>Não foi possível processar sua solicitação.</p>
    <p>Tente novamente mais tarde.</p>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/">
        Voltar ao início
    </a>
</main>
</body>
</html>
# Céu da Lívia

## 1. Supabase (onde ficam as fotos e os recados)
1. Crie uma conta grátis em https://supabase.com e clique em **New project** (escolha qualquer nome e senha).
2. Quando o projeto abrir, vá em **SQL Editor > New query**, cole todo o conteúdo do arquivo `supabase-setup.sql` e clique em **Run**.
3. Vá em **Authentication > Users > Add user > Create new user**, coloque seu email e uma senha, e marque **Auto Confirm User**. Esse é o login que você vai usar no site.
4. Vá em **Authentication > Sign In / Providers** e **desligue** a opção **Allow new users to sign up**. Assim ninguém além de você consegue criar conta e mexer nas fotos.
5. Vá em **Project Settings > API** e copie:
   - **Project URL**
   - a chave **anon public**

## 2. Colocar as chaves no site
Abra o `index.html`, procure por `CONFIGURAÇÃO` e cole a Project URL e a chave anon nos lugares indicados. Se quiser, coloque também seu WhatsApp (só números, com 55 e DDD).

## 3. GitHub Pages
1. Crie um repositório novo no GitHub (ex: `ceu-da-livia`) e suba o `index.html`.
2. Vá em **Settings > Pages**, em **Branch** escolha `main` e `/ (root)`, e salve.
3. Em 1 ou 2 minutos o site fica no ar em `https://SEU-USUARIO.github.io/ceu-da-livia/`.

## Como usar
- No fim do site tem um "entrar" bem discreto. Entre com o email e senha do passo 1.3.
- Logado, aparece o botão **adicionar fotos** e a lista de **recados que chegaram**.
- A Lívia não precisa de conta: ela vê as fotos e pode deixar recados.

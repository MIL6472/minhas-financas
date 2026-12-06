# Minhas Finanças

App pessoal de controle financeiro: receitas e despesas, calendário/agenda, Pix e cartão,
gastos fixos, orçamento por categoria, meta de poupança, viagens e investimentos.

- Roda 100% no navegador e é instalável no celular (PWA), com modo offline.
- **Com login (recomendado):** conta com e-mail e senha na nuvem (Supabase). Os dados sincronizam entre
  celular e computador e cada pessoa vê só os próprios dados.
- **Sem login:** se o `config.js` ficar vazio, o app guarda tudo apenas no navegador do aparelho.

## 1) Criar o login (Supabase, grátis)
1. Crie uma conta em https://supabase.com e clique em **New project** (escolha um nome, uma senha de banco e a região mais próxima, ex.: São Paulo).
2. Quando o projeto abrir, vá em **SQL Editor → New query**, cole o conteúdo de `supabase.sql` e clique em **Run**.
3. Vá em **Project Settings → API** e copie:
   - **Project URL** (algo como `https://abcdxyz.supabase.co`)
   - a chave **anon / public**.
   > Use **somente** a chave `anon`/`public`. **Nunca** use a `service_role` (ela dá acesso total e não pode ficar em um site).
4. Abra o `config.js` e preencha:
   ```js
   window.FINANCAS_CONFIG = {
     supabaseUrl: "https://abcdxyz.supabase.co",
     supabaseAnonKey: "SUA_CHAVE_ANON"
   };
   ```
   A chave `anon` é pública por natureza. Quem protege os dados é o `supabase.sql` (cada pessoa só acessa as próprias linhas).

## 2) Publicar no GitHub Pages
1. Suba todos os arquivos (com o `config.js` já preenchido) para um repositório; o `index.html` deve ficar na raiz.
2. **Settings → Pages → Deploy from a branch → `main` / `(root)` → Save**.
3. O endereço será `https://SEU-USUARIO.github.io/NOME-DO-REPOSITORIO/`.

## 3) Configurar o e-mail do Supabase
Em **Authentication → URL Configuration**:
- **Site URL**: o endereço do GitHub Pages acima.
- **Redirect URLs**: adicione o mesmo endereço (é para onde o link de "esqueci a senha" volta).

Em **Authentication → Sign In / Providers → Email**: a opção **Confirm email** pode ficar ligada
(o app avisa para confirmar o e-mail) ou desligada (entra direto após criar a conta).

> O e-mail embutido do Supabase grátis tem limite baixo de envios por hora. Para uso de uma família é suficiente.

## 4) Depois que você e sua esposa criarem as contas
Em **Authentication → Sign In / Providers**, desligue **Allow new users to sign up**.
Assim ninguém mais consegue criar conta no seu projeto.

## Como o app usa o login
- Cada pessoa cria a própria conta (e-mail + senha de 8+ caracteres) e vê apenas os próprios dados.
- Na primeira entrada, se houver dados salvos no aparelho de antes do login, o app oferece importá-los para a conta.
- Sem internet o app continua funcionando; ao voltar a conexão, ele envia o que ficou pendente.
- "Esqueci minha senha" envia um link por e-mail para criar uma nova.
- O botão **Sair** fica no topo.
- Seção **Backup**: gera um arquivo .json com todos os seus dados, por segurança.

## Atualizar o app
Depois de alterar o `index.html`, aumente a versão em `sw.js` (`financas-v3` → `financas-v4`) para que os aparelhos recebam a atualização.

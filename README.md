# Painel Sentir

Projeto estático para montar um mural de fotos, criar um quadro e escrever uma carta.

Publicado na Vercel (projeto `portalbemteverterapias`) em https://bemteverterapias.vercel.app, com deploy automático a cada push na `main`.

| Rota | Arquivo | Tela |
| --- | --- | --- |
| `/` | `index.html` | Boas-vindas aos pacientes, com login (Supabase Auth) e link para cadastro |
| `/home` | `home/index.html` | Escolha de ferramentas após o login (exige sessão; Painel do Sentir + 2 em breve) |
| `/novaconta` | `novaconta/index.html` | Cadastro de nova conta (Supabase Auth + tabela customers) |
| `/editarconta` | `editarconta/index.html` | Edição dos dados da conta e troca de senha (exige sessão) |
| `/painelsentir` | `painelsentir/index.html` | Entrada por código de voucher (validado e marcado como usado no Supabase) |
| `/painelsentir/escolherfotos` | `painelsentir/escolherfotos/index.html` | Mural de fotos aleatórias e barra com as fotos armazenadas |
| `/painelsentir/montarquadro` | `painelsentir/montarquadro/index.html` | Composição do quadro em moldura A4 |
| `/painelsentir/escrevercarta` | `painelsentir/escrevercarta/index.html` | Quadro em miniatura, carta e "Encerrar experiência" (salva quadro e carta no Supabase) |
| `/painelsentir/admin` | `painelsentir/admin/index.html` | Gerenciamento de vouchers (lista, criação e download do documento em PDF) |

Os endereços antigos (`/index1.html`, `/index3.html`, `/index4.html`, `/admin`) são redirecionados pelo `vercel.json`.

A tela de entrada chama a função `use_voucher` do Supabase: voucher ativo libera o acesso ao mural e passa a constar como usado; voucher já usado ou inexistente mostra uma mensagem de erro.

Para rodar localmente: `python3 -m http.server 8080` na pasta do projeto e abrir http://localhost:8080/painelsentir/.

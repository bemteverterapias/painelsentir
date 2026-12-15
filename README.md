# Painel Sentir

Projeto estático para montar um mural de fotos, criar um quadro e escrever uma carta.

| Rota | Arquivo | Tela |
| --- | --- | --- |
| `/` | `index.html` | Boas-vindas aos pacientes, com login (ainda só visual) e link para cadastro |
| `/home` | `home/index.html` | Escolha de ferramentas após o login (Painel do Sentir + 2 em breve; só visual) |
| `/novaconta` | `novaconta/index.html` | Cadastro de nova conta (ainda só visual, nada é enviado) |
| `/painelsentir` | `painelsentir/index.html` | Entrada por código de voucher (validado e marcado como usado no Supabase) |
| `/painelsentir/escolherfotos` | `painelsentir/escolherfotos/index.html` | Mural de fotos aleatórias e barra com as fotos armazenadas |
| `/painelsentir/montarquadro` | `painelsentir/montarquadro/index.html` | Composição do quadro em moldura A4 |
| `/painelsentir/escrevercarta` | `painelsentir/escrevercarta/index.html` | Quadro em miniatura, carta e "Encerrar experiência" (salva quadro e carta no Supabase) |
| `/painelsentir/admin` | `painelsentir/admin/index.html` | Gerenciamento de vouchers (lista, criação e download do documento em PDF) |

Os endereços antigos (`/index1.html`, `/index3.html`, `/index4.html`, `/admin`) são redirecionados pelo `vercel.json`.

A tela de entrada chama a função `use_voucher` do Supabase: voucher ativo libera o acesso ao mural e passa a constar como usado; voucher já usado ou inexistente mostra uma mensagem de erro.

Para rodar localmente: `python3 -m http.server 8080` na pasta do projeto e abrir http://localhost:8080/painelsentir/.

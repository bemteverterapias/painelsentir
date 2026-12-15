# Painel Sentir

Projeto estático para montar um mural de fotos, criar um quadro e escrever uma carta.

- `index.html`: entrada por código de voucher (validado e marcado como usado no Supabase).
- `index1.html`: mural de fotos aleatórias e armazenamento de links.
- `index2.html`: gerenciamento das fotos armazenadas.
- `index3.html`: composição do quadro em moldura A4.
- `index4.html`: quadro em miniatura e espaço para escrever uma carta.
- `admin/index.html` (rota `/admin`): gerenciamento de vouchers (lista e criação), gravados no Supabase.

A tela de entrada chama a função `use_voucher` do Supabase: voucher ativo libera o acesso ao mural e passa a constar como usado; voucher já usado ou inexistente mostra uma mensagem de erro.

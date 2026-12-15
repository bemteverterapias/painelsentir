// Cliente do Supabase compartilhado pelas telas de conta (/, /novaconta, /home).
// Precisa do script https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2 carregado antes.
window.banco = window.supabase.createClient(
  "https://otrxfrleaoyatzzrkonn.supabase.co",
  "sb_publishable_OqWM4yKOGODi62d2AQ_UnA_-7zDDweQ"
);

// Traduz as mensagens de erro mais comuns do Supabase Auth.
window.mensagemDeErro = function (erro) {
  const texto = (erro && erro.message) || "";
  const codigo = (erro && erro.code) || "";
  if (codigo === "invalid_credentials" || /invalid login credentials/i.test(texto)) return "E-mail ou senha incorretos.";
  if (codigo === "email_not_confirmed" || /email not confirmed/i.test(texto)) return "Seu e-mail ainda não foi confirmado. Abra o link que enviamos para a sua caixa de entrada.";
  if (codigo === "user_already_exists" || /already registered/i.test(texto)) return "Já existe uma conta com este e-mail. Tente entrar.";
  if (codigo === "weak_password" || /password/i.test(texto) && /least|weak|short/i.test(texto)) return "A senha precisa ter pelo menos 6 caracteres.";
  if (codigo === "over_email_send_rate_limit" || /rate limit/i.test(texto)) return "Muitas tentativas em pouco tempo. Aguarde alguns minutos e tente de novo.";
  if (/email.*invalid|invalid.*email/i.test(texto)) return "Digite um e-mail válido.";
  if (/fetch|network/i.test(texto)) return "Não foi possível conectar. Verifique sua internet e tente de novo.";
  return "Não foi possível concluir agora. Tente de novo em instantes.";
};

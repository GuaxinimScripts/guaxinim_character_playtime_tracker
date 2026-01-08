<h1>⏱️ Character Playtime Tracker (VORP)</h1>

Script simples para registrar o tempo jogado de cada personagem em servidores RedM usando VORP, salvando as horas diretamente no banco de dados.

<h2>📦 Dependências</h2>

- VORP Core
- oxmysql

<h2>📌 O que este script faz</h2>

- Conta o tempo que cada jogador permanece online

- Atualiza o tempo jogado a cada 10 minutos

- Salva o valor no campo hours da tabela characters

- O tempo é armazenado em horas decimais (ex: 1.5 = 1h30m)

- Funciona automaticamente enquanto o servidor estiver ligado

<h2>⚙️ Como funciona</h2>

- A cada 10 minutos, o script:

- Percorre todos os jogadores online

- Identifica o personagem ativo

- Soma o tempo correspondente no banco de dados (hours)

Exemplo:

```bash
10 minutos jogados → +0.1666 horas

60 minutos jogados → +1.0 hora
```

<h2>✅ Vantagens</h2>

- ✔ Simples e leve

- ✔ Compatível com VORP

- ✔ Persistente (não perde dados em restart)

- ✔ Ideal para sistemas de novato / veterano

- ✔ Útil para economia, benefícios e progressão

- ✔ Seguro para servidores médios e grandes

<h2>⚠️ Observações importantes</h2>

- O script não diferencia AFK

- O tempo é contado apenas enquanto o jogador estiver online

- Recomendado manter o intervalo em 10 minutos para melhor performance

- O campo hours precisa existir na tabela characters

<h2>🧩 Casos de uso comuns</h2>

- Identificar novatos e veteranos

- Aplicar benefícios baseados em tempo jogado

- Balanceamento econômico

- Regras progressivas de gameplay

- Estatísticas administrativas

# Mini Servidor ISO

Transforma um notebook antigo em um mini servidor de arquivos.

- Desktop leve (XFCE) com visual parecido com o Windows: menu Iniciar, barra embaixo, relógio, botões de janela à direita.
- Pasta **Meus Arquivos** (`/srv/arquivos`) compartilhada na rede (Samba). No Windows: `\\MINI-SERVIDOR\Arquivos` ou `\\IP-DO-NOTEBOOK\Arquivos`.
- Ícone **Instalar no HD/SSD** na área de trabalho (instalador Calamares), para os dados não se perderem.
- Fechar a tampa do notebook e a inatividade **não** suspendem o servidor.
- SSH ativado.

## Como gerar o ISO
1. Aba **Actions** → **Construir ISO** → **Run workflow** (`amd64` = PC de 64 bits, `i386` = 32 bits).
2. Quando terminar (~30-60 min), baixe o `.iso` em **Artifacts** (vem dentro de um .zip).
   Ou crie uma tag (`git tag v1.0 && git push --tags`) e o ISO vai para **Releases** (limite do GitHub: 2 GB por arquivo; se o ISO passar disso, use o Artifact).

## Como usar
1. Grave o ISO num pendrive com [Rufus](https://rufus.ie) (modo **DD**) ou [balenaEtcher](https://etcher.balena.io).
2. Dê boot pelo pendrive no notebook.
3. Modo live: usuário `user`, senha `live`.
4. ⚠️ **No modo live tudo fica na memória RAM e some ao desligar.** Para guardar dados de verdade, clique em **Instalar no HD/SSD** e siga o assistente.
   A instalação apaga o disco escolhido, a menos que você particione manualmente.

## Acesso pela rede (Windows)
- Usuário de rede: `servidor` — senha inicial: `servidor`.
- **Troque essa senha** pelo ícone "Trocar senha da rede" (ou `sudo smbpasswd servidor`).
- Arquivos criados direto no notebook (como seu usuário) podem ficar somente-leitura para quem acessa pela rede; arquivos criados pela rede podem ser editados dos dois lados.

## Segurança
- Use apenas em rede de casa e troque as senhas padrão (`live` e `servidor`) assim que possível.
- As chaves SSH são geradas no primeiro boot de cada instalação (não vêm no ISO).

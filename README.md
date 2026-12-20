# Mini Servidor ISO

Transforma um notebook antigo em um mini servidor de arquivos.

- Desktop leve (XFCE) com visual parecido com o Windows: menu Iniciar, barra embaixo, relógio.
- Pasta **Meus Arquivos** (`/srv/arquivos`) compartilhada na rede via Samba (aparece em *Rede* no Windows como `\\MINI-SERVIDOR\Arquivos`).
- Ícone **Instalar no HD/SSD** na área de trabalho (instalador Calamares) para os dados não se perderem.
- Fechar a tampa do notebook não suspende o servidor.
- SSH ativado.

## Como gerar o ISO
1. Aba **Actions** → **Construir ISO** → **Run workflow** (escolha `amd64` para PCs de 64 bits ou `i386` para 32 bits).
2. Quando terminar (~20-40 min), baixe o `.iso` em **Artifacts**.
   Ou crie uma tag (`git tag v1.0 && git push --tags`) e o ISO vai para a aba **Releases**.

## Como usar
1. Grave o ISO num pendrive com [Rufus](https://rufus.ie) (modo DD/ISO) ou [balenaEtcher](https://etcher.balena.io).
2. Dê boot pelo pendrive no notebook.
3. Usuário do modo live: `admin` / senha: `live`.
4. Para instalar no disco: clique em **Instalar no HD/SSD** e siga o assistente.
   ⚠️ Isso apaga o disco escolhido, a menos que você escolha particionar manualmente.

## Segurança
A pasta compartilhada é pública na rede local (sem senha) para ser simples.
Use apenas em rede de casa. Para exigir senha, edite `[Arquivos]` em `config/hooks/live/0100-setup.hook.chroot`.

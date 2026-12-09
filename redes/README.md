# 🔍 Diagnóstico de Rede & Suporte N1/N2

Script automatizado em Bash para triagem rápida de rede, testes de conectividade e verificação básica de segurança em sistemas Linux.

## 📋 Funcionalidades

O script realiza cinco etapas principais:

1. **Informações do sistema:** hostname, IP local e gateway padrão.
2. **Conectividade interna:** teste de comunicação com o gateway.
3. **Conectividade externa:** teste de acesso à internet pelo IP `8.8.8.8`.
4. **Resolução de nomes:** servidor DNS configurado e resolução de `google.com`.
5. **Segurança básica:** estado do UFW e portas TCP/UDP em escuta.

## ⚙️ Pré-requisitos

- Linux baseado em Debian/Ubuntu, Red Hat/CentOS ou distribuição compatível.
- Bash e utilitários `iproute2`, `iputils-ping`, `grep`, `awk` e `ss`.
- Permissão de superutilizador (`sudo`) para consultar o UFW.

## 🚀 Como utilizar

Entre na pasta do projeto e conceda permissão de execução:

```bash
cd redes
chmod +x diagnostico_rede.sh
```

Execute normalmente:

```bash
./diagnostico_rede.sh
```

Para incluir a verificação do firewall UFW:

```bash
sudo ./diagnostico_rede.sh
```

## 📄 Arquivos

- `diagnostico_rede.sh` — script principal de diagnóstico.

## 👤 Autor

Leonardo José Vilela de Oliveira — [GitHub](https://github.com/villelaprog)

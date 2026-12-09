#!/bin/bash

# ==============================================================================
# Nome: Diagnostico de Rede & Suporte N1/N2
# Autor: Leonardo José Vilela de Oliveira (https://github.com)
# Descrição: Script automatizado para triagem de rede, conectividade e 
#            verificação básica de segurança em sistemas Linux.
# ==============================================================================

# Cores para facilitar a leitura no terminal
VERDE='\033[0;32m'
VERMELHO='\033[0;31m'
AMARELO='\033[1;33m'
AZUL='\033[0;34m'
NC='\033[0m' # Sem cor

clear
echo -e "${AZUL}==============================================================${NC}"
echo -e "${AZUL}       FERRAMENTA DE DIAGNÓSTICO DE REDE & SUPORTE N1/N2      ${NC}"
echo -e "${AZUL}==============================================================${NC}"
echo -e "Data/Hora: $(date '+%d/%m/%Y %H:%M:%S') | Usuário: $USER"
echo ""

# 1. INFORMAÇÕES DO SISTEMA E INTERFACES DE REDE
echo -e "${AMARELO}[1/5] Verificando Interfaces de Rede e IP Local...${NC}"
HOSTNAME=$(hostname)
IP_LOCAL=$(hostname -I | awk '{print $1}')
GATEWAY=$(ip route | grep default | awk '{print $3}')

echo -e "  • Hostname: ${VERDE}$HOSTNAME${NC}"
echo -e "  • IP Local Principal: ${VERDE}${IP_LOCAL:-Não identificado}${NC}"
echo -e "  • Gateway Padrão (Roteador): ${VERDE}${GATEWAY:-Não identificado}${NC}"
echo ""

# 2. TESTE DE CONECTIVIDADE LOCAL (GATEWAY)
echo -e "${AMARELO}[2/5] Testando Comunicação com o Gateway (Rede Interna)...${NC}"
if [ -n "$GATEWAY" ]; then
    if ping -c 2 -W 2 "$GATEWAY" > /dev/null 2>&1; then
        echo -e "  ${VERDE}[OK]${NC} Comunicação com o roteador ($GATEWAY) estabelecida."
    else
        echo -e "  ${VERMELHO}[FALHA]${NC} Sem resposta do gateway ($GATEWAY). Verifique cabos ou Wi-Fi."
    fi
else
    echo -e "  ${VERMELHO}[ERRO]${NC} Nenhum gateway padrão configurado."
fi
echo ""

# 3. TESTE DE CONECTIVIDADE EXTERNA (INTERNET)
echo -e "${AMARELO}[3/5] Testando Acesso à Internet (Ping IP Público 8.8.8.8)...${NC}"
if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo -e "  ${VERDE}[OK]${NC} Acesso externo à internet funcionando normalmente."
else
    echo -e "  ${VERMELHO}[FALHA]${NC} Sem acesso à internet. O problema pode estar no provedor (ISP) ou roteamento."
fi
echo ""

# 4. TESTE DE RESOLUÇÃO DE NOMES (DNS)
echo -e "${AMARELO}[4/5] Verificando Resolução de Nomes (DNS)...${NC}"
DNS_SERVER=$(grep "nameserver" /etc/resolv.conf | awk '{print $2}' | head -n 1)
echo -e "  • Servidor DNS configurado: ${AZUL}${DNS_SERVER:-Não encontrado}${NC}"

if ping -c 2 -W 2 google.com > /dev/null 2>&1; then
    echo -e "  ${VERDE}[OK]${NC} Resolução DNS operando corretamente (google.com resolvido)."
else
    echo -e "  ${VERMELHO}[FALHA]${NC} Falha ao resolver nomes de domínio. Possível problema no DNS."
fi
echo ""

# 5. AUDITORIA BÁSICA DE SEGURANÇA (PORTAS ABERTAS E FIREWALL)
echo -e "${AMARELO}[5/5] Verificação Rápida de Segurança (Portas Locais & Firewall)...${NC}"
if command -v ufw > /dev/null 2>&1; then
    STATUS_UFW=$(sudo ufw status 2>/dev/null | grep "Status:" | awk '{print $2}')
    echo -e "  • Status do Firewall (UFW): ${AZUL}${STATUS_UFW:-Execute com sudo para ver}${NC}"
fi

echo -e "  • Portas TCP/UDP em escuta (Listening) nesta máquina:"
ss -tuln | grep LISTEN | awk '{print "    -> Protocolo: " $1 " | Endereço/Porta: " $5}'
echo ""

echo -e "${AZUL}==============================================================${NC}"
echo -e "${VERDE}Diagnóstico concluído! Pronto para registro no chamado.${NC}"
echo -e "${AZUL}==============================================================${NC}"

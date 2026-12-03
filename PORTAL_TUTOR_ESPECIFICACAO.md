# Portal do Tutor — Especificação (decisões da entrevista)

> Data: 26/11/2026. Documento de planejamento. **Nenhum código foi criado ainda.**
> Para retomar em outra máquina: abra o projeto `erp-pet` e peça ao assistente para ler este arquivo.

## 1. Objetivo
Portal web (celular e computador) para os clientes dos pet shops, integrado diretamente ao ERP-Pet, sem lançamentos manuais. Funções:
1. Agendamento de serviços (banho, tosa, consultas veterinárias) com dias e horários disponíveis.
2. Compra de produtos (catálogo, preços, compra online).
3. Cadastro de clientes (criar conta, login e senha).
4. Cadastro de animais (nome, raça, idade e outras informações).
5. Acompanhamento (agendamentos, histórico de serviços e compras).

Agendamentos, pedidos, clientes, animais e vendas devem ser registrados automaticamente no ERP.

## 2. Decisões tomadas

| Tema | Decisão |
|---|---|
| Arquitetura | Aplicação web dedicada na mesma Solution (ex.: `ERP.PortalTutor`), independente do ERP.Web, mas compartilhando o banco PostgreSQL e as camadas Domain/Application/Infrastructure. A loja é identificada por slug ou subdomínio. |
| Tecnologia | .NET 8 Blazor (C#), mobile-first, com suporte a PWA. Reaproveita models e regras do ERP. |
| Login do tutor | Telefone/WhatsApp ou e-mail com senha. Vínculo automático com o cliente já cadastrado no balcão (por CPF ou WhatsApp). |
| Agendamento | Fluxo híbrido: o agendamento entra como "Solicitado/Pendente". O pet shop aprova no ERP com 1 clique, e o WhatsApp de confirmação é enviado automaticamente ao tutor. |
| Compra de produtos | Pagamento online (Pix e cartão) ou pagar na retirada/entrega. Suporta Delivery e Clique & Retire. |
| Endereço de cada loja | URL com slug ou subdomínio (ex.: `portal.com/nomedopetshop`), com personalização de logo e cores e QR Code para o balcão. |
| Área do tutor | Completa: histórico de compras e serviços, status do banho em tempo real (Aguardando, Em Banho, Pronto) e carteira de vacinas digital. |

## 3. Diagrama

```mermaid
flowchart TD
    Tutor["Tutor (celular/desktop)"] --> Portal["ERP.PortalTutor (Blazor PWA)"]
    Portal --> App["ERP.Application"]
    App --> Dom["ERP.Domain"]
    Dom --> Infra["ERP.Infrastructure"]
    Infra --> DB[("PostgreSQL 16")]
    ERPWeb["ERP.Web (operador)"] --> App
```

## 4. Pontos do ERP atual já aproveitáveis
- `Cliente` (tutor) e `Pet` (`src/ERP.Domain/Core/Entities/Pet/Pet.cs`).
- `TabelaPrecoBanho` (preço e duração por Porte x Pelagem), `RecursoBanhoTosa`, atendimentos de Banho & Tosa (`BanhoTosa.cs`).
- Ambulatório e vacinas (`VetAmbulatorio.cs`).
- `ComandaAtendimento`, módulo de Vendas/PDV e Estoque.
- `NotificacaoWhatsAppOutbox` e `ConfiguracaoWhatsAppEmpresa` (envio de WhatsApp).
- `AcessoPortalTutor` (já existe uma base de acesso por token, em `TutorPortal.cs`).

## 5. Decisões ainda em aberto (a definir antes de codar)
- Provedor de pagamento online (Pix e cartão): qual usar?
- Regras de entrega: taxa por bairro, distância ou valor fixo?
- Como será a política de cancelamento e reagendamento pelo tutor?
- Quais produtos aparecem online (todos ou marcados como "vender online")?
- Recuperação de senha: por WhatsApp, e-mail ou ambos?
- Hospedagem (nuvem ou local) e domínio.
- Ordem de entrega sugerida: 1) estrutura + login + pets, 2) agendamento, 3) catálogo e pedidos, 4) pagamento, 5) acompanhamento e vacinas.

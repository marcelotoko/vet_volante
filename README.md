# 🐾 VetVolante

**VetVolante** é um aplicativo mobile para veterinários que atendem a domicílio (veterinários volantes), desenvolvido para organizar atendimentos, gerenciar prontuários, emitir receituários e consultar dosagens de medicamentos — tudo offline, direto do celular.

> Desenvolvido com ❤️ para a Dra. Rosana Papa Nakamura.

---

## 📱 Sobre o App

O VetVolante nasceu da necessidade real de uma veterinária volante que coordenava seus atendimentos pela memória e pelo WhatsApp. O app centraliza todas as informações clínicas e operacionais em um único lugar, funcionando 100% offline.

**Plataformas:** iOS e Android  
**Bundle ID:** `br.vet.volante.app`  
**Versão atual:** 1.0.0

---

## ✨ Funcionalidades

### 📅 Agenda
- Visualização diária de agendamentos
- Navegação por gestos (deslize para mudar de dia)
- Exibe nome do cliente, nome do pet e bairro em cada card
- Criar, editar e excluir agendamentos

### 👥 Clientes
- Cadastro completo de clientes (nome, telefone, endereço, bairro)
- Listagem e busca de clientes
- Visualizar pets e histórico de consultas por cliente

### 🐶 Pets
- Cadastro de pets vinculados a clientes (nome, espécie, raça, sexo, data de nascimento, peso)
- Histórico completo de prontuários por pet

### 📋 Prontuários
- Registro de consultas com: peso, queixas, exame físico, hipótese diagnóstica, medicamentos, vacinas aplicadas e data de retorno
- Linha do tempo de consultas por pet
- Anexar exames (PDF ou foto) diretamente ao prontuário
- Visualizar e abrir arquivos anexados

### 💊 Receituário
- Emissão de receitas vinculadas a prontuários
- Lista de medicamentos com dosagem e posologia
- Campo de observações gerais
- **Cálculo automático de dosagem** baseado no peso do pet (mínimo e máximo)
- **Busca de medicamentos** da base de dados integrada
- **Templates/protocolos** salvos para reutilização
- **Geração de PDF** no formato da receita física (cabeçalho, dados do paciente, medicamentos numerados, assinatura)
- Compartilhamento do PDF via WhatsApp, e-mail ou qualquer app

### 💉 Dosagens
- Consulta rápida de medicamentos veterinários
- Exibe dose mínima e máxima por kg
- Via de administração e observações clínicas

### ⚙️ Configurações
- Perfil do veterinário (nome, CRMV, MAPA, telefone, e-mail, endereço)
- Dados usados automaticamente no cabeçalho do receituário PDF

---

## 📖 Manual de Operação

### Primeiro Uso

1. **Configure seu perfil** — acesse a aba **Configurações** (ícone de engrenagem) e preencha seus dados profissionais. Esses dados aparecerão no cabeçalho de todos os receituários gerados.

---

### Gerenciando Clientes e Pets

**Cadastrar um novo cliente:**
1. Acesse a aba **Clientes**
2. Toque no botão **+** (canto inferior direito)
3. Preencha nome, telefone, endereço e bairro
4. Toque em **Salvar**

**Cadastrar um pet:**
1. Na tela do cliente, toque em **+ Adicionar Pet**
2. Preencha nome, espécie, raça, sexo, data de nascimento e peso
3. Toque em **Salvar**

---

### Gerenciando a Agenda

**Criar um agendamento:**
1. Acesse a aba **Agenda**
2. Toque no botão **+**
3. Selecione cliente, pet, data, hora e adicione observações
4. Toque em **Salvar**

**Navegar entre dias:**
- Deslize para a **esquerda** → próximo dia
- Deslize para a **direita** → dia anterior

---

### Criando Prontuários

**Registrar uma consulta:**
1. Acesse a aba **Clientes** → selecione o cliente → selecione o pet
2. Toque em **+ Novo Prontuário**
3. Preencha os campos clínicos (peso, queixas, exame físico, hipótese diagnóstica, etc.)
4. Para anexar exames, toque em **+ Adicionar Exame** e selecione o arquivo (PDF ou foto)
5. Toque em **Salvar**

**Visualizar histórico:**
- Na tela do pet, todos os prontuários aparecem em ordem cronológica
- Toque em um prontuário para ver os detalhes completos

---

### Emitindo Receituários

**Criar uma receita:**
1. Dentro de um prontuário, toque em **+ Receituário**
2. Adicione medicamentos:
   - Toque em **+ Medicamento**
   - Busque pelo nome ou escolha da lista
   - O app calcula automaticamente a dose baseado no peso do pet
   - Ajuste a dose conforme avaliação clínica
   - Informe posologia (ex: "1 comprimido a cada 12h por 7 dias")
3. Adicione observações gerais se necessário
4. Toque em **Salvar**

**Gerar e compartilhar o PDF:**
1. Na tela da receita, toque em **Compartilhar PDF**
2. O app gera o PDF com seu cabeçalho profissional
3. Escolha o app para compartilhar (WhatsApp, e-mail, etc.)

**Usar templates:**
- Ao criar uma receita, toque em **Carregar Template** para reutilizar protocolos salvos
- Para salvar um template, crie a receita e toque em **Salvar como Template**

---

### Consultando Dosagens

1. Acesse a aba **Dosagens**
2. Digite o nome do medicamento na busca
3. Visualize dose mínima/máxima, via de administração e observações

---

## 🛠️ Stack Técnica

| Tecnologia | Uso |
|---|---|
| Flutter | Framework mobile (iOS + Android) |
| Drift (SQLite) | Banco de dados local offline |
| Provider | Gerenciamento de estado |
| go_router | Navegação |
| pdf + printing | Geração e compartilhamento de PDF |
| file_picker | Seleção de arquivos para exames |
| shared_preferences | Persistência do perfil do veterinário |
| share_plus | Compartilhamento nativo |

**Arquitetura:** MVVM + Repository Pattern  
**Banco de dados:** SQLite local (offline-first), schema v3

---

## 🏗️ Desenvolvimento

```bash
# Instalar dependências
flutter pub get

# Gerar código Drift
dart run build_runner build --delete-conflicting-outputs

# Rodar em modo debug
flutter run

# Build Android (AAB para Play Store)
flutter build appbundle --release

# Build iOS (IPA para App Store)
flutter build ipa --release --obfuscate --split-debug-info=build/ios/debug-info
```

---

## 📦 Builds de Produção

| Plataforma | Arquivo | Localização |
|---|---|---|
| Android | `app-release.aab` | `build/app/outputs/bundle/release/` |
| iOS | `*.ipa` | `build/ios/ipa/` |

> ⚠️ O keystore Android (`vetvolante-release.jks`) e `key.properties` estão no `.gitignore` — faça backup separado desses arquivos.

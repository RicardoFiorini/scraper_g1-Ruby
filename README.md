# Web Scraper de Notícias (Ruby)

Este projeto é um **web scraper simples em Ruby** que coleta os **títulos das últimas notícias do portal G1** e os salva em um arquivo `.csv`.

---

## 🧠 Funcionalidades

- Acessa o site [G1 - globo.com](https://g1.globo.com/)
- Extrai os títulos das últimas notícias da página principal
- Salva os resultados em `ultimas_noticias.csv`
- Utiliza `open-uri` para requisições HTTP e `nokogiri` para parsing HTML

---

## 📦 Requisitos

Antes de executar o script, certifique-se de ter o Ruby instalado em sua máquina e instale a gem necessária:

```bash
gem install nokogiri
```

---

## ▶️ Como usar

1. Clone o repositório ou copie o arquivo `scraper_g1.rb`
2. Execute o script com:

```bash
ruby scraper_g1.rb
```

3. Um arquivo `ultimas_noticias.csv` será gerado com os títulos e links das notícias

---

## 🛠 Tecnologias e Bibliotecas

- **Ruby**: linguagem principal
- **open-uri**: para fazer requisições HTTP
- **nokogiri**: para parsing e extração dos dados HTML
- **CSV**: para exportar os dados

---

## 📁 Estrutura do Projeto

```
scraper_g1.rb        # Script principal
ultimas_noticias.csv # Arquivo gerado com as manchetes
README.md            # Documentação do projeto
```

---

## 📌 Observações

- O script está configurado para o site G1, mas pode ser facilmente adaptado para outros portais de notícias (ex: TechCrunch, CNN, etc).
- Caso deseje coletar notícias periodicamente, é possível implementar um `loop` com `sleep()`.

---

## 📄 Licença

Este projeto está sob a licença MIT. Sinta-se livre para usá-lo, modificá-lo e distribuí-lo.
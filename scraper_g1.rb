require 'open-uri'
require 'nokogiri'
require 'csv'

# URL do G1 para coletar manchetes
URL = 'https://g1.globo.com/'

# Nome do arquivo de saída
ARQUIVO_SAIDA = 'ultimas_noticias.csv'

def fetch_html(url)
  URI.open(url, 'User-Agent' => 'Ruby Scraper') do |response|
    response.read
  end
rescue OpenURI::HTTPError => e
  puts "Erro ao acessar a URL: #{e.message}"
  nil
end

def parse_noticias(html)
  document = Nokogiri::HTML(html)
  noticias = []

  # Coleta dos títulos principais
  document.css('.feed-post-link').each do |link|
    titulo = link.text.strip
    url_noticia = link['href']
    noticias << { titulo: titulo, url: url_noticia }
  end

  noticias
end

def salvar_csv(noticias)
  CSV.open(ARQUIVO_SAIDA, 'w', write_headers: true, headers: ['Título', 'URL']) do |csv|
    noticias.each do |noticia|
      csv << [noticia[:titulo], noticia[:url]]
    end
  end
  puts "✅ #{noticias.size} notícias salvas em #{ARQUIVO_SAIDA}"
end

def executar_scraper
  puts "🔍 Iniciando scraping do site G1..."
  html = fetch_html(URL)
  return unless html

  noticias = parse_noticias(html)
  if noticias.empty?
    puts "⚠️ Nenhuma notícia encontrada."
  else
    salvar_csv(noticias)
  end
end

# Execução principal
executar_scraper

require "open-uri"
require "nokogiri"
require "csv"

url = "https://jlptsensei.com/jlpt-n1-grammar-list/"

#puts "#{url.length} characters long"

html_file = URI.parse(url).read #open html website as string
html_doc = Nokogiri::HTML.parse(html_file) #parse html into Nokogiri object

#save each column of table on website into a hash
grammar_num = html_doc.css(".jl-td-num")
grammar_en = html_doc.css(".jl-td-gr")
grammar_jp = html_doc.css(".jl-td-gj")
grammar_gm = html_doc.css(".jl-td-gm")

#put each column of table into its own array
grammar_num_array = []
grammar_num.each do |element|
    text = element.text.strip
    grammar_num_array.append(text)
end

grammar_en_array = []
grammar_en.each do |element|
    text = element.text.strip
    grammar_en_array.append(text)
end

grammar_jp_array = []
grammar_jp.each do |element|
    text = element.text.strip
    grammar_jp_array.append(text)
end

grammar_gm_array = []
grammar_gm.each do |element|
    text = element.text.strip
    grammar_gm_array.append(text)
end

puts grammar_num_array
puts grammar_en_array
puts grammar_jp_array
puts grammar_gm_array

#puts grammar_jp.class
#puts grammar_jp

#put each object's contents into a list

#https://jlptsensei.com/jlpt-n1-grammar-list/page/#{pagenum}/

#put arrays into columns into a CSV file

File.open("grammar.csv", "w:UTF-8") do |file|
    file.write("\uFEFF") #header so UTF kanji symbols show properly

    csv = CSV.new(file, row_sep: "\r\n")
    csv << ["Number", "Japanese", "English", "Meaning"]
    grammar_num.zip(grammar_jp, grammar_en, grammar_gm).each do |row|
        csv << row
    end
end
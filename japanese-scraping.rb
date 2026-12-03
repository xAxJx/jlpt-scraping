require "open-uri"
require "nokogiri"
require "csv"

#puts "#{url.length} characters long"


def scrape(pages = (1..7).to_a)

    #prepare arrays to act as columns for the csv
    $grammar_num_array = []
    $grammar_en_array = []
    $grammar_jp_array = []
    $grammar_gm_array = []

    pages.each do |page|
        headers = {
            "User-Agent" => "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
            "Accept" => "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
            "Accept-Language" => "en-US,en;q=0.5"
        }

        puts page
        url = "https://jlptsensei.com/jlpt-n1-grammar-list/page/#{page}/"

        if page == 1    #adjust url of first page not properly redirecting for page == 1
            url = "https://jlptsensei.com/jlpt-n1-grammar-list/"
        end
        puts url

        html_file = URI.parse(url).read(headers) #open html website as string
        html_doc = Nokogiri::HTML.parse(html_file) #parse html into Nokogiri object

        #save each column of table on website into a hash, these are Nokogiri objects
        grammar_num = html_doc.css(".jl-td-num")
        grammar_en = html_doc.css(".jl-td-gr")
        grammar_jp = html_doc.css(".jl-td-gj")
        grammar_gm = html_doc.css(".jl-td-gm")

        #put each column of table into its own array, element by element

        grammar_num.each do |element|
            text = element.text.strip
            $grammar_num_array.append(text)
        end

        grammar_en.each do |element|
            text = element.text.strip
            $grammar_en_array.append(text)
        end

        grammar_jp.each do |element|
            text = element.text.strip
            $grammar_jp_array.append(text)
        end

        grammar_gm.each do |element|
            text = element.text.strip
            $grammar_gm_array.append(text)
        end

        sleep(rand(1..3))

    end
end

scrape()

puts $grammar_num_array
puts $grammar_en_array
puts $grammar_jp_array
puts $grammar_gm_array


#todo: scrape all pages

#https://jlptsensei.com/jlpt-n1-grammar-list/page/#{pagenum}/

#put arrays into columns into a CSV file

File.open("grammar.csv", "w:UTF-8") do |file|
    file.write("\uFEFF") #header so UTF kanji symbols show properly

    csv = CSV.new(file, row_sep: "\r\n") #header for UTF formatting
    csv << ["Number", "Japanese", "English", "Meaning"] #set column headers
    $grammar_num_array.zip($grammar_jp_array, $grammar_en_array, $grammar_gm_array).each do |row| #add element from each column as row into csv
        csv << row
    end
end
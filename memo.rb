require "csv"

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i

while memo_type != 1 && memo_type != 2
  puts "1か2を入力してください"
  puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
  memo_type = gets.to_i
end

if memo_type == 1
  puts "拡張子を除いたファイルを入力してください"
  file_name = gets.chomp

  puts "メモしたい内容を記入してください"
  puts "完了したらCtrl + Dをおします"

  input_content = readlines

  CSV.open("#{file_name}.csv", "w") do |csv|
    csv << input_content
  end

elsif memo_type == 2
  puts "編集したいファイルを入力してください"
  file_name = gets.chomp

  if File.exist?("#{file_name}.csv")
    puts "追記したい内容を記入してください"
    puts "完了したらCtrl + Dをおします"

    input_content = readlines

    CSV.open("#{file_name}.csv", "a") do |csv|
      csv << input_content
    end

  else
    puts "#{file_name}.csv は見つかりませんでした"
  end
end

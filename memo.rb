require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます
memo_type = nil

#正しい入力がされるまでループさせる処理開始
loop do
  puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
  memo_type = gets.to_i # ユーザーの入力値を数字へ変換
  break if memo_type == 1|| memo_type == 2 #正しい入力がされた場合、ループを抜ける
  puts "1か2を入力してください" #それ以外の値が入力された場合、再度入力を促す
end

# 「memo_type」の値（1 or 2）によって処理を分岐
if memo_type == 1
  file_name = ""

  loop do
	puts "新規でメモを作成します、拡張子を除いたファイル名を入力してください"
	file_name = gets.chomp.strip

	if file_name.empty?
		puts "ファイル名が入力されていません。再度入力してください。"
	elsif File.exist?(file_name + ".csv")
		puts "そのファイルは既に存在します。別の名前を入力してください。"
	else
		file_name += ".csv"
		break #正しい入力がされた場合、ループを抜ける
	end
  end

  puts "メモしたい内容を入力してください"
  puts "完了したらCtrl+Dを2回押してください"
  memo = STDIN.read #Ctrl+Dが押されるまで入力を受け付ける
  CSV.open(file_name, "w") {|csv| csv << [memo]}
  puts"メモを作成しました"

elsif memo_type == 2
  file_name = ""

  #ファイルが存在するまでループさせる処理開始
  loop do
	puts "編集するファイル名を拡張子を除いて入力してください"
	file_name = gets.chomp.strip

	if file_name.empty?
	  puts "ファイル名が入力されていません。再度入力してください。"
	  next
    end

	file_name += ".csv"

	if File.exist?(file_name)
	  break #ファイルが存在したらループを抜ける
    else
	  puts "そのファイルは存在しません。再度入力してください。"
	end
  end

  puts "追記する内容を入力してください"
  puts "完了したらCtrl+Dを2回押してください"
  memo = STDIN.read #Ctrl+Dが押されるまで入力を受け付ける
  CSV.open(file_name, "a") {|csv| csv << [memo]}
  puts "メモを編集しました"
end
class Jankenhoi
	#ジャンケンの手
	HAND_TYPE = ["グー","チョキ","パー"]
	#あっち向いてホイの方向
	DIRECTIONS = ["上","下","左","右"]
	
	#初期化,ゲーム開始メッセージ
	def initialize
	  puts"「あ！草むらから野生のジャンケン小僧が現れた！」"
	  puts"「おいそこのお前、俺とあっち向いてホイしようぜ！最初はグー！ジャンケン、、、！」"
	end

	#入力値をバリデーション付きで受け取る
	def get_valid_input(message, range)
		puts message
		input = gets.chomp.to_i
		until range.include?(input)
			puts "「入力が間違っているぞ! 0〜3を選んでね」"
			input = gets.chomp.to_i
		end
		input
	end

	#ジャンケンの手を選ぶメソッド
	def ask_hand
		get_valid_input("「グー」なら0,「チョキ」なら1,「パー」なら2,「逃げる」なら3を入力してね",0..3)
	end

	#あっち向いてホイの方向を選ぶメソッド
	def choose_direction(player)
		puts"#{player}の番です、方向を選んでください"
		DIRECTIONS.each_with_index do |direction, i|
		  puts"「#{direction}なら#{i}を入力してね」"
		end
		get_valid_input("0〜3を選んでね", 0..3)
	end

	#ジャンケンの勝敗を判定し、あっち向いてホイへ進む
	def judge
	  loop do
		my_hand = ask_hand
		com_hand = rand(0..2)
		
		#逃げるを選んだ場合、ゲーム終了
		if my_hand == 3
		  puts"「うまく逃げ切れた!」"
		  return
		end

		puts"「あなたは#{HAND_TYPE[my_hand]}を出しました」"
		puts"「ジャンケン小僧は#{HAND_TYPE[com_hand]}を出しました」"

		if my_hand == com_hand
		  puts"「あいこだ!もう一回!」"	
		elsif (my_hand == 0 && com_hand == 1) ||
			  (my_hand == 1 && com_hand == 2) ||
			  (my_hand == 2 && com_hand == 0)
		  puts"「あなたの勝ちだ!」"
		  acchi_muite_hoi("あなた") #勝った方が指して、負けた方が顔を向く
		  break
		else
		  puts"「ジャンケン小僧の勝ちだ!」"
		  acchi_muite_hoi("ジャンケン小僧")
		  break
	    end
	  end
	end





	#あっち向いてホイの勝敗を判定
  def acchi_muite_hoi(winner)
    puts "「あっち向いてホイ！」"

    if winner == "あなた"
      # あなたが指す方向、相手（ジャンケン小僧）が顔を向ける
      finger = choose_direction("あなた")
      face = rand(0..3)
      puts "「あなたは#{DIRECTIONS[finger]}を指した!」"
      puts "「ジャンケン小僧は#{DIRECTIONS[face]}を向いた!」"
    else
      # ジャンケン小僧が指す方向、あなたが顔を向ける
      finger = rand(0..3)
      face = choose_direction("あなた")
      puts "「ジャンケン小僧は#{DIRECTIONS[finger]}を指した!」"
      puts "「あなたは#{DIRECTIONS[face]}を向いた!」"
    end

  # 勝敗の判定
    if finger == face
      if winner == "あなた"
        puts "「あなたの勝ちだ!ゲーム終了!」"
      else
        puts "「ジャンケン小僧の勝ちだ!ゲーム終了!」"
      end
    else
      puts "「勝負はつかなかった!もう一回ジャンケンだ!」"
      judge
    end
  end
end

#ゲーム開始
janken = Jankenhoi.new()
janken.judge
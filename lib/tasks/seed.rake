desc "Insert seed data"
task seed: :environment do
  # 施設
  himawari = Group.find_or_create_by!(name: "ひまわり保育園") { |g| g.sheet_id = "sheet_abc123" }
  sakura   = Group.find_or_create_by!(name: "さくら保育園")   { |g| g.sheet_id = "sheet_def456" }

  # 園児（ひまわり保育園）
  himawari_children = [
    { name: "田中 ゆうと", class_name: "うさぎ組" },
    { name: "鈴木 あおい", class_name: "うさぎ組" },
    { name: "佐藤 はると", class_name: "うさぎ組" },
    { name: "高橋 ひまり", class_name: "ぱんだ組" },
    { name: "伊藤 そうた", class_name: "ぱんだ組" },
    { name: "渡辺 めい",   class_name: "ぱんだ組" },
    { name: "山本 りく",   class_name: "きりん組" },
    { name: "中村 さくら", class_name: "きりん組" }
  ].map { |attrs| himawari.children.find_or_create_by!(attrs) }

  # 園児（さくら保育園）
  sakura_children = [
    { name: "小林 みなと", class_name: "ひよこ組" },
    { name: "加藤 ゆい",   class_name: "ひよこ組" },
    { name: "吉田 れん",   class_name: "ひよこ組" },
    { name: "山田 あかり", class_name: "つき組" },
    { name: "松本 いつき", class_name: "つき組" },
    { name: "井上 ほのか", class_name: "つき組" }
  ].map { |attrs| sakura.children.find_or_create_by!(attrs) }

  all_children = himawari_children + sakura_children

  # 出席記録（2026-04-07〜04-11 の1週間分）
  # status: 0=出席, 1=欠席, 2=遅刻
  attendance_data = {
    "2026-04-07" => [
      [ 0, nil ], [ 0, nil ], [ 1, "発熱のため" ], [ 0, nil ], [ 0, nil ], [ 2, "通院後登園" ], [ 0, nil ], [ 0, nil ],
      [ 0, nil ], [ 0, nil ], [ 1, "家庭の事情" ], [ 0, nil ], [ 0, nil ], [ 0, nil ]
    ],
    "2026-04-08" => [
      [ 0, nil ], [ 2, "バス遅延" ], [ 1, "発熱のため" ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 1, "咳がひどい" ],
      [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 2, "寝坊" ], [ 0, nil ]
    ],
    "2026-04-09" => [
      [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 1, "胃腸炎" ], [ 0, nil ], [ 0, nil ], [ 0, nil ],
      [ 0, nil ], [ 1, "発熱のため" ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ]
    ],
    "2026-04-10" => [
      [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 2, "通院後登園" ], [ 1, "胃腸炎" ], [ 0, nil ], [ 0, nil ], [ 0, nil ],
      [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 2, "渋滞" ], [ 0, nil ], [ 1, "水疱瘡" ]
    ],
    "2026-04-11" => [
      [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 1, "インフルエンザ" ], [ 0, nil ],
      [ 2, "寝坊" ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 0, nil ], [ 1, "水疱瘡" ]
    ]
  }

  attendance_data.each do |date, records|
    records.each_with_index do |(status, note), i|
      Attendance.find_or_create_by!(child: all_children[i], date: date) do |a|
        a.status = status
        a.note = note
      end
    end
  end

  puts "Seed completed: #{Group.count} groups, #{Child.count} children, #{Attendance.count} attendances"
end

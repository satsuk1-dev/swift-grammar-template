// week05: 列挙型と switch
// このプログラムは、決まった選択肢から1つを選ぶ型（列挙型）と、それを switch で分ける書き方を練習します。
//
// 使い方
//   1. week05 のプロジェクト Swift_week05 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます

enum Grade{
    case good
    case pass
    case fail
}

let grade = Grade.pass
print (grade)
print (type(of: grade))

switch grade {
    case.good:print("よくできました")
    case.pass:print("合格です")
    case.fail:print("再テストです")
    
}


//練習1
enum Signal {
    case red
    case yellow
    case green
}
let signal = Signal.green
print(signal)
switch signal {
case.red:print("止まれ")
case.yellow:print("注意")
case.green:print("進め")
}

enum Weather {
    case sunny
    case cloudy
    case rainy
}
let today = Weather.rainy
print(today)
switch today {
case.sunny: print("晴れ")
case.cloudy: print("曇り")
case.rainy: print("雨")
}

//enum Grade {
//    case good
//    case pass
//    case fail
//}
//let grace = Grade.pass
//switch grade {
//case.good:print("よくできました")
//case.pass:print("合格です")
//case.fail:print("再テストです")
//}


//step1
let score = 72
print(score)
switch score {
case 80...100:print("よくできました")// ...開始値〜終了値
case 60..<80:print("合格です")     // ..開始値〜終了値の一つ手前まで
default:print("再テストです")
}

//練習1
let age = 8
print(age) //8
switch age {
case 0...5: print("無料")
case 6...12: print("子供料金")
default: print("大人料金")
}

//練習2
let battery = 35
print(battery) //35
switch battery{
case 50...100: print("十分です")
case 20..<49: print("少なくなっています")//
default: print("充電してください")
}

//step2 今日の着地点
func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default:return .fail
    }
}
print(judgeGrade(score:72))

//step3
let result = judgeGrade(score: 91) //resultはGrade型
print(result) //good
switch result {
case .good:print("よくできました")
case .pass:print("合格です")
case .fail:print("再テストです")
}

//練習3

enum Ticket{
    case free
    case child
    case adult
}

func judgeTicket(age:Int) -> Ticket { //列挙型のTicket
    switch age{
    case 0...5:return .free  //予約語だからfree,childはadultと違った色になる。
    case 6...12:return .child
    default:return .adult
    }
}
print(judgeTicket(age:30)) //adult

//練習4
enum Power {
    case high
    case middle
    case low
}
func judgePower(battery: Int) -> Power {
    switch battery{
    case 50...100:return .high //予約語
    case 20...49:return .middle
    default:return .low //予約語
    }
}
print(judgePower(battery: 50))

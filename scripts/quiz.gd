extends Control

var quest : Array = [
	"What does the acronym FBLA stand for?", 
	"What is the FBLA theme for 2024?",
	"Where is National's taking place this year?",
	"What month does the State conference take place this year?",
	"Which programming languages are commonly used in game development?",
	"What is one way FBLA prepares students for the business world?",
	"What type of events does FBLA offer to its members?",
	"What is a leader?",
	"What does “Amplify” mean?"
]
var ans : Array = [
	"Future Business Leaders of America", 
	"Amplify",
	"Orlando, FL",
	"March",
	"Python and C++",
	"Provides workshops on resume writing and interview skills",
	"Business plan presentations",
	"Someone who guides and motivates a team to common goal",
	"Increase, turn up"
]
var incStr : Array = [
	"Five Businesses Lead All", 
	"Electrical", 
	"Illuminate", 
	"Austin, Texas", 
	"San Francisco, CA",
	"Provides pottery classes",
	"June",
	"May",
	"April",
	"Five Business Leaders of America",
	"October",
	"July",
	"Amplitude",
	"Decrease,lower",
	"To leave, exit",
	"Someone who gives orders without listening to them",
	"Someone that controls the enrire project",
	"Cooking competitions",
	"Musical Performances"
]

signal fin
signal cor
signal inc

var randQuestion : int
var correctIndex : int
var correctAnswer : String
var wrongAnswers = Array()

func _ready():
	World.canMove = false
	self.visible = false
	set_up_new_question()
		
func set_up_new_question():
	if self.visible == true:
		set_as_top_level(true)
		World.canMove = false
		
	randQuestion = randi_range(0, quest.size() - 1)
	correctIndex = randi_range(0, 3)
	correctAnswer = ans[randQuestion]
	wrongAnswers = Array(incStr)
	shuffle_array(wrongAnswers)

	$NinePatchRect/Question.text = quest[randQuestion]

	if correctIndex == 0:
		$NinePatchRect/Ans1/Label.text = correctAnswer
	else:
		$NinePatchRect/Ans1/Label.text = wrongAnswers.pop_front()

	if correctIndex == 1:
		$NinePatchRect/Ans2/Label.text = correctAnswer
	else:
		$NinePatchRect/Ans2/Label.text = wrongAnswers.pop_front()

	if correctIndex == 2:
		$NinePatchRect/Ans3/Label.text = correctAnswer
	else:
		$NinePatchRect/Ans3/Label.text = wrongAnswers.pop_front()

	if correctIndex == 3:
		$NinePatchRect/Ans4/Label.text = correctAnswer
	else:
		$NinePatchRect/Ans4/Label.text = wrongAnswers.pop_front()


func shuffle_array(array: Array):
	var n = array.size()
	while n > 1:
		var k = randi() % n
		n -= 1
		var temp = array[n]
		array[n] = array[k]
		array[k] = temp

func check_answer(selectedAnswer: String):
	if selectedAnswer == correctAnswer:
		World.score += 100
		World.quesAns += 1
		World.corAns += 1
		emit_signal("cor")
	else:
		World.score -= 50
		World.quesAns += 1
		emit_signal("inc")
		
		
	# print("Score: " + str(World.score))
	emit_signal("fin")
	self.visible = false
	World.canMove = true
	set_up_new_question()
	

func _on_ans_1_pressed():
	check_answer($NinePatchRect/Ans1/Label.text)

func _on_ans_2_pressed():
	check_answer($NinePatchRect/Ans2/Label.text)

func _on_ans_3_pressed():
	check_answer($NinePatchRect/Ans3/Label.text)

func _on_ans_4_pressed():
	check_answer($NinePatchRect/Ans4/Label.text)

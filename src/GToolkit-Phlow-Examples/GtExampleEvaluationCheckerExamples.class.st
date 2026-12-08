Class {
	#name : #GtExampleEvaluationCheckerExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Examples Engine'
}

{ #category : #examples }
GtExampleEvaluationCheckerExamples >> availableCheckersView [
	<gtExample>
	| view |
	view := GtExampleEvaluationChecker gtAvailableCheckersFor: GtPhlowView empty.
	self assert: view title equals: 'Available checkers'.
	self assert: view questions isNotEmpty.
	self assert: GtExampleEvaluationChecker availableCheckers isNotEmpty.
	^ GtExampleEvaluationChecker
]

"
I check {{gtClass:TGtPhlowOptions}} as applied by {{gtClass:GtPhlowAction}} and {{gtClass:GtPhlowContext}}.
"
Class {
	#name : #GtPhlowOptionsExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Examples'
}

{ #category : #examples }
GtPhlowOptionsExamples >> actionWithOption [
	<gtExample>
	<return: #GtPhlowAction>
	| anAction |
	anAction := GtPhlowAction noAction.
	self assert: anAction hasOptions not.
	anAction optionAt: #key put: 42.
	self assert: (anAction optionAt: #key) equals: 42.
	^ anAction
]

{ #category : #examples }
GtPhlowOptionsExamples >> assertOptionDoesNotExist [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext |
	aContext := GtPhlowContext new.
	aContext assertOptionDoesNotExist: #key.
	aContext optionAt: #key put: 1.
	self
		assert: ([ aContext assertOptionDoesNotExist: #key.
			false ] on: AssertionFailure do: [ :anError | true ]).
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> clearOption [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext wasAbsent |
	aContext := self contextWithOption.
	aContext clearOption: #key.
	self assert: (aContext hasOptionAt: #key) not.
	wasAbsent := false.
	aContext clearOption: #key ifAbsent: [ wasAbsent := true ].
	self assert: wasAbsent.
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> contextWithOption [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext |
	aContext := self emptyContext.
	aContext optionAt: #key put: 42.
	self assert: aContext hasOptions.
	self assert: (aContext hasOptionAt: #key).
	self assert: (aContext optionAt: #key) equals: 42.
	self assert: (aContext optionAt: #key ifAbsent: [ #none ]) equals: 42.
	self
		assert: (aContext
				optionAt: #key
				ifPresent: [ :aValue | aValue + 1 ]
				ifAbsent: [ #none ])
		equals: 43.
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> emptyContext [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext |
	aContext := GtPhlowContext new.
	self assert: aContext hasOptions not.
	self assert: (aContext hasOptionAt: #key) not.
	self assert: (aContext optionAt: #key ifAbsent: [ #none ]) equals: #none.
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> missingOptionSignalsError [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext |
	aContext := self emptyContext.
	self
		assert: ([ aContext optionAt: #key.
			false ] on: KeyNotFound do: [ :anError | true ]).
	self
		assert: ([ aContext clearOption: #key.
			false ] on: KeyNotFound do: [ :anError | true ]).
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> optionIfAbsentPut [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext |
	aContext := self emptyContext.
	self assert: (aContext optionAt: #key ifAbsentPut: [ 1 ]) equals: 1.
	self assert: (aContext optionAt: #key ifAbsentPut: [ 2 ]) equals: 1.
	self
		assert: (aContext
				optionAt: #other
				ifPresent: [ :aValue | aValue ]
				ifAbsentPut: [ 3 ])
		equals: 3.
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> optionsDo [
	<gtExample>
	<return: #GtPhlowContext>
	| aContext someOptions |
	aContext := self emptyContext.
	aContext optionsDo: [ :aKey :aValue | self fail: 'No options expected' ].
	aContext optionAt: #one put: 1.
	aContext optionAt: #two put: 2.
	someOptions := Dictionary new.
	aContext optionsDo: [ :aKey :aValue | someOptions at: aKey put: aValue ].
	self
		assert: someOptions
		equals: {#one -> 1.
				#two -> 2} asDictionary.
	^ aContext
]

{ #category : #examples }
GtPhlowOptionsExamples >> usersDoNotDependOnUtilityBasic [
	<gtExample>
	<return: #Array>
	| someTraits |
	someTraits := {GtPhlowAction.
			GtPhlowContext}
			collect: [ :aClass | aClass traits includes: TGtPhlowOptions ].
	self
		assert: someTraits
		equals: {true.
				true}.
	self assert: (GtPhlowAction traits includes: TGtOptions) not.
	self assert: (GtPhlowContext traits includes: TGtOptions) not.
	^ someTraits
]

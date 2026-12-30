"
I show {{gtMethod:GtPhlowAbstractTool>>simpleToolsDo:}}, which iterates the simple tools of a simple, composite or explicit composite tool, e.g. to put the tools of an object into another composite tool.
"
Class {
	#name : #GtPhlowSimpleToolsDoExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Tool'
}

{ #category : #examples }
GtPhlowSimpleToolsDoExamples >> compositeTool [
	<gtExample>
	<return: #GtPhlowCompositeTool>
	| aFirstTool aSecondTool aCompositeTool |
	aFirstTool := self newToolNamed: 'First'.
	aSecondTool := self newToolNamed: 'Second'.
	aCompositeTool := GtPhlowCompositeTool new
			addTool: aFirstTool;
			addTool: aSecondTool;
			yourself.
	self assert: (self toolsOf: aCompositeTool) equals: {aFirstTool. aSecondTool}.
	^ aCompositeTool
]

{ #category : #examples }
GtPhlowSimpleToolsDoExamples >> defaultInspectorToolOfObject [
	"The default inspector tool of most objects is a simple tool, which has no tools of its own"
	<gtExample>
	<return: #GtInspectorTool>
	| aTool |
	aTool := 42 gtDefaultInspectorTool.
	self assert: aTool isCompositeTool not.
	self assert: (self toolsOf: aTool) equals: {aTool}.
	^ aTool
]

{ #category : #examples }
GtPhlowSimpleToolsDoExamples >> explicitCompositeTool [
	"The tools come from a composite tool created by the stencil; the explicit tool does not remember it, as it does for its element"
	<gtExample>
	<return: #GtPhlowExplicitCompositeTool>
	| aFirstTool aSecondTool anExplicitTool |
	aFirstTool := self newToolNamed: 'First'.
	aSecondTool := self newToolNamed: 'Second'.
	anExplicitTool := GtPhlowExplicitCompositeTool new
			toolStencil: [ GtPhlowCompositeTool new
					addTool: aFirstTool;
					addTool: aSecondTool;
					yourself ].
	self assert: anExplicitTool tools isEmpty.
	self assert: (self toolsOf: anExplicitTool) equals: {aFirstTool. aSecondTool}.
	self assert: anExplicitTool lastCompositeTool isNil.
	^ anExplicitTool
]

{ #category : #examples }
GtPhlowSimpleToolsDoExamples >> nestedCompositeTool [
	<gtExample>
	<return: #GtPhlowCompositeTool>
	| anInnerTool aLastTool aCompositeTool |
	anInnerTool := self compositeTool.
	aLastTool := self newToolNamed: 'Last'.
	aCompositeTool := GtPhlowCompositeTool new
			addTool: anInnerTool;
			addTool: aLastTool;
			yourself.
	self assert: (self toolsOf: aCompositeTool) equals: anInnerTool tools , {aLastTool}.
	^ aCompositeTool
]

{ #category : #private }
GtPhlowSimpleToolsDoExamples >> newToolNamed: aString [
	^ GtPhlowExplicitTool new
		name: aString;
		stencil: [ BlElement new ]
]

{ #category : #examples }
GtPhlowSimpleToolsDoExamples >> simpleTool [
	<gtExample>
	<return: #GtPhlowExplicitTool>
	| aTool |
	aTool := self newToolNamed: 'First'.
	self assert: (self toolsOf: aTool) equals: {aTool}.
	^ aTool
]

{ #category : #private }
GtPhlowSimpleToolsDoExamples >> toolsOf: aTool [
	| theTools |
	theTools := OrderedCollection new.
	aTool simpleToolsDo: [ :eachTool | theTools add: eachTool ].
	^ theTools asArray
]

"
I am the Execution tool of a {{gtClass:GtPhlowPromiseExecution}} that did not finish when its pane was built: a header with the label of the execution and its tool actions, such as {{gtMethod:GtPhlowPromiseExecution>>gtActionTerminateFor:}}, above its tool views, such as {{gtMethod:GtPhlowPromiseExecution>>gtStatusFor:}}.
My tab has a {{gtClass:GtPhlowPromiseExecutionToolUpdater}}, which builds the pane again once the execution finishes. The Execution tab of the new pane is an inspector, a tool of another class: a composite tool selects again only the tab of a tool with the same name and class ({{gtMethod:GtPhlowAbstractTool>>toolTabIdentifier}}), so the new pane selects its first tool.
"
Class {
	#name : #GtPhlowPromiseExecutionTool,
	#superclass : #GtPhlowTool,
	#instVars : [
		'execution'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #'instance creation' }
GtPhlowPromiseExecutionTool class >> execution: anExecution [
	^ self new execution: anExecution
]

{ #category : #converting }
GtPhlowPromiseExecutionTool >> asElementDo: aOneArgBlock [
	| aToolContentModel aContentElement |
	aToolContentModel := GtPhlowMultipleViewsToolContentElementModel forPhlowTool: self.
	aToolContentModel headerTitleComputation: [ execution label ].
	aContentElement := GtPhlowMultipleViewsContentElement new.
	aContentElement toolContentModel: aToolContentModel.
	^ aOneArgBlock cull: aContentElement cull: self
]

{ #category : #converting }
GtPhlowPromiseExecutionTool >> asTabDo: aBlock [
	^ super
		asTabDo: [ :aTab :aTool |
			aTab addEventHandler: (GtPhlowPromiseExecutionToolUpdater execution: execution).
			aBlock cull: aTab cull: aTool ]
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> execution [
	^ execution
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> execution: anExecution [
	execution := anExecution
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> icon [
	^ BrGlamorousVectorIcons asynchronous
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> name [
	^ 'Execution'
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> object [
	^ execution
]

{ #category : #accessing }
GtPhlowPromiseExecutionTool >> tabLook [
	^ BrGlamorousTabSwitcherWithLabelAndIconAptitude
]

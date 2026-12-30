Class {
	#name : #GtPhlowAbstractTool,
	#superclass : #Object,
	#traits : 'TBlDebug',
	#classTraits : 'TBlDebug classTrait',
	#category : #'GToolkit-Phlow-Tool - Core'
}

{ #category : #testing }
GtPhlowAbstractTool class >> isAbstract [
	^ self name = #GtPhlowAbstractTool 
]

{ #category : #selection }
GtPhlowAbstractTool >> applySelectionState: aSelectionState toElement: aToolElement [
	<return: #GtPhlowToolSelectionStateResponse>
	self supportsSelectionHandling ifFalse: [ 
		^ GtPhlowToolSelectionStateResponse notApplied ].

	(aSelectionState appliesToTool: self) ifFalse: [
		^ GtPhlowToolSelectionStateResponse notApplied].

	GtPhlowApplyToolSelectionSignal new
		toolElement: aToolElement;
		phlowView: self;
		selectionState: aSelectionState;
		emit.

	^ self basicApplySelectionState: aSelectionState toElement: aToolElement
]

{ #category : #'api - converting' }
GtPhlowAbstractTool >> asElementDo: aOneArgBlock [
	"Create a tool element and execute the block."
	self subclassResponsibility
]

{ #category : #'api - converting' }
GtPhlowAbstractTool >> asTabDo: aBlock [
	| toolTab |
	toolTab := BrTab new
			aptitude: self tabLook;
			label: self name;
			icon: self icon;
			stencil: [ [ | anElement | 
				anElement := self asTabElement.
				anElement dispatchEvent: GtPhlowToolDisableUpdatesWish new.
				anElement ] onErrorDo: [ :anError | anError asDebuggableElement ] ].

	toolTab phlow
		beToolLabel;
		entity: self.

	aBlock cull: toolTab cull: self
]

{ #category : #'private - converting' }
GtPhlowAbstractTool >> asTabElement [
	"Return a tool element that is going to be used as a part of ${class:GtPhlowCompositeTool}$"
	<return: #BlElement>
	^ self asToolElementDo: [ :anElement | 
		anElement ]
]

{ #category : #'api - converting' }
GtPhlowAbstractTool >> asToolElementDo: aOneArgBlock [
	"Create a properly initialized tool element"
	self subclassResponsibility
]

{ #category : #selection }
GtPhlowAbstractTool >> basicApplySelectionState: aSelectionState toElement: aToolElement [
	"Default way to apply the selection to a tool element."

	<return: #GtPhlowToolSelectionStateResponse>
	^ aSelectionState applySelectionStateToElement: aToolElement
]

{ #category : #selection }
GtPhlowAbstractTool >> basicExtractSelectionStateFromElement: aToolElement [
	"Subclasses should override this method to change how the current selection state is extracted from the given element. This should just be called if #supportsSelectionHandling returns true."
	
	self assert: [ self supportsSelectionHandling ].
	
	^ aToolElement extractToolSelectionState
]

{ #category : #configuring }
GtPhlowAbstractTool >> beToolContentElement: anElement [
	"Set up a given element to play a role of a tool element."

	"anElement phlow 
		beToolContent;
		entity: self."
]

{ #category : #'api - converting' }
GtPhlowAbstractTool >> canRecreateToolElement [
	"Users, e.g., tree pager, can ask whether phlow tool element can be recreated.
	Note: It should be a default property of every tool, to create new elements several times,
	and, as a consequence, allow users to replace a current tool element by a new one.
	There might be special cases, where it is not possible."

	<return: #Boolean>
	^ true
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> context: aPhlowContext [
	"Tools may use the given phlow context"

	
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> definingMethod [
	^ nil
]

{ #category : #selection }
GtPhlowAbstractTool >> extractSelectionStateFromElement: aToolElement [
	self supportsSelectionHandling ifFalse: [ 
		^ GtPhlowToolNullSelectionState uniqueInstance  ].
	
	^ (self basicExtractSelectionStateFromElement: aToolElement)
		targetToolIdentifier: self toolTabIdentifier;
		yourself
]

{ #category : #accessing }
GtPhlowAbstractTool >> gtDefaultInspectorTool [
	^ GtPhlowCompositeTool new
		addTool: self;
		addTool: super gtDefaultInspectorTool
]

{ #category : #'gt-extension' }
GtPhlowAbstractTool >> gtLiveFor: aView [
	<gtView>
	self class isAbstract ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Live';
		priority: 1;
		stencil: [ 
			| aContainer |
			aContainer := BrFrame new
				matchParent;
				padding: (BlInsets all: 20).
			self asElementDo: [ :anElement | 
				aContainer addChild: anElement ].
			aContainer ]
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> icon [
	"Return a tool icon"

	<return: #BlElement or: #BlStencil>
	^ BrGlamorousVectorIcons inspect
]

{ #category : #testing }
GtPhlowAbstractTool >> isCompositeTool [
	^ false
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> name [
	"Return a tool name"
	<return: #String or: #BlText>
	^ self class name
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> object [
	"compatibility method for ${GLMBlocObjectToSelect}$"
	^ self
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> object: anObject [
	"defaults tools must implement this message"
]

{ #category : #copying }
GtPhlowAbstractTool >> postSimilarToolCopy [
	self prepareForReusedNavigation
]

{ #category : #action }
GtPhlowAbstractTool >> prepareForReusedNavigation [
	"This tool is about to be reused in a navigation phlow.
	Give specific tools a chance to reset cached data, or 
	perform other clean-ups."
]

{ #category : #copying }
GtPhlowAbstractTool >> similarToolCopy [
	^ self shallowCopy postSimilarToolCopy
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> simpleToolsDo: aBlock [
	"Evaluate aBlock with each simple tool I am made of: myself, unless I am a composite tool"
	aBlock value: self
]

{ #category : #'testing ' }
GtPhlowAbstractTool >> supportsSelectionHandling [
	"Indicates whether or not this tool can extract and restore its selection"
	^ false
]

{ #category : #'private - accessing' }
GtPhlowAbstractTool >> tabLook [
	"Return a look to display tab tool"
	^ BrGlamorousTabSwitcherWithLabelAptitude
]

{ #category : #'api - accessing' }
GtPhlowAbstractTool >> title [
	"Return an object name"

	<return: #String>
	^ [ self object gtDisplayString ]
		onErrorDo: [ :anError | 
			[ | anotherTitle |
			anotherTitle := self object className.

			'{1}{2}''s error: {3}'
				format: {anotherTitle first isVowel ifTrue: [ 'an ' ] ifFalse: [ 'a ' ].
						anotherTitle.
						anError gtDisplayString} ]
				onErrorDo: [ :anotherError | anError messageText ] ]
]

{ #category : #accessing }
GtPhlowAbstractTool >> toolTabIdentifier [
	^ GtPhlowToolTabIdentifier forTool: self
]

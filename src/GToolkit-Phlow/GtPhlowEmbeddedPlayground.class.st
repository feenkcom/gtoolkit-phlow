"
I create and update the playground element that is embedded in a multiple views tool content element. By default I provide an empty, hidden element, so that {{gtPackage:GToolkit-Phlow}} does not depend on the inspector. Packages that offer a playground provide a {{gtClass:GtPhlowAvailableEmbeddedPlayground}} in a method annotated with `<gtPhlowEmbeddedPlayground>` on the class side of {{gtClass:GtPhlowEmbeddedPlayground}}. {{gtMethod:GtPhlowEmbeddedPlayground class>>#current}} picks the provider with the lowest priority on every call.
"
Class {
	#name : #GtPhlowEmbeddedPlayground,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Support'
}

{ #category : #private }
GtPhlowEmbeddedPlayground class >> availablePlaygrounds [
	| providers |
	providers := (Pragma allNamed: #gtPhlowEmbeddedPlayground in: self class)
			collect: [ :pragma | 
				[ pragma methodClass instanceSide perform: pragma methodSelector ]
					on: Error
					do: [ :exception | nil ] ].
	^ providers select: [ :each | each isNotNil ]
]

{ #category : #providers }
GtPhlowEmbeddedPlayground class >> basicPlayground [
	<gtPhlowEmbeddedPlayground>
	^ GtPhlowAvailableEmbeddedPlayground new
		priority: 100;
		creator: [ self new ]
]

{ #category : #accessing }
GtPhlowEmbeddedPlayground class >> current [
	^ self pickPlayground
]

{ #category : #views }
GtPhlowEmbeddedPlayground class >> gtAvailablePlaygroundsFor: aView [
	<gtView>
	<gtClassView>
	^ aView columnedList
		title: 'Available playgrounds';
		priority: 10;
		question: 'Which embedded playgrounds are available, and in what priority order?';
		items: [ self availablePlaygrounds sorted: [ :a :b | a priority < b priority ] ];
		actionUpdateButton;
		column: 'Priority' text: #priority;
		column: 'Playground'
			text: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
			weight: 4;
		contextItemLabel: 'Spawn available playground'
			action: [ :anElement :aProvider | anElement phlow spawnObject: aProvider ];
		contextItemLabel: 'Spawn playground'
			action: [ :anElement :aProvider | 
				anElement phlow
					spawnObject: ([ aProvider create ] on: Error do: [ :exception | exception ]) ];
		send: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
]

{ #category : #private }
GtPhlowEmbeddedPlayground class >> pickPlayground [
	^ self pickPlaygroundFrom: self availablePlaygrounds
]

{ #category : #private }
GtPhlowEmbeddedPlayground class >> pickPlaygroundFrom: providers [
	(providers sorted: [ :a :b | a priority < b priority ])
		do: [ :provider | 
			| playground |
			playground := [ provider create ] on: Error do: [ :exception | nil ].
			(playground isNotNil and: [ playground respondsTo: #createElement ])
				ifTrue: [ ^ playground ] ].
	^ self new
]

{ #category : #api }
GtPhlowEmbeddedPlayground >> createElement [
	^ BlElement new visibility: BlVisibility gone
]

{ #category : #api }
GtPhlowEmbeddedPlayground >> updateElement: aPlaygroundElement forObject: anObject [
	"Nothing to update, the default playground is an empty element"

	
]

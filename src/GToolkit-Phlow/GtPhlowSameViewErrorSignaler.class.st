Class {
	#name : #GtPhlowSameViewErrorSignaler,
	#superclass : #Object,
	#classInstVars : [
		'current'
	],
	#category : #'GToolkit-Phlow-Errors'
}

{ #category : #accessing }
GtPhlowSameViewErrorSignaler class >> availableSignalers [
	| providers |
	providers := (Pragma allNamed: #gtPhlowSameViewErrorSignaler in: self class)
			collect: [ :pragma | 
				[ pragma methodClass instanceSide perform: pragma methodSelector ]
					on: Error
					do: [ :exception | nil ] ].
	^ providers select: [ :each | each isNotNil ]
]

{ #category : #providers }
GtPhlowSameViewErrorSignaler class >> basicErrorSignaler [
	<gtPhlowSameViewErrorSignaler>
	^ GtPhlowAvailableSameViewErrorSignaler new
		priority: 100;
		creator: [ self new ]
]

{ #category : #cleanup }
GtPhlowSameViewErrorSignaler class >> cleanCurrent [
	current := nil
]

{ #category : #cleanup }
GtPhlowSameViewErrorSignaler class >> cleanUp: aggressive [
	aggressive ifTrue: [ self cleanCurrent ]
]

{ #category : #accessing }
GtPhlowSameViewErrorSignaler class >> current [
	^ current ifNil: [ current := self pickSignaler ]
]

{ #category : #'gt - extensions' }
GtPhlowSameViewErrorSignaler class >> gtAvailableSignalersFor: aView [
	<gtView>
	<gtClassView>
	^ aView columnedList
		title: 'Available signalers';
		priority: 10;
		question: 'Which same-view error signalers are available, and in what priority order?';
		items: [ self availableSignalers sorted: [ :a :b | a priority < b priority ] ];
		actionUpdateButton;
		column: 'Priority' text: #priority;
		column: 'Signaler'
			text: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
			weight: 4;
		send: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
]

{ #category : #accessing }
GtPhlowSameViewErrorSignaler class >> pickSignaler [
	^ self pickSignalerFrom: self availableSignalers
]

{ #category : #private }
GtPhlowSameViewErrorSignaler class >> pickSignalerFrom: providers [
	(providers sorted: [ :a :b | a priority < b priority ])
		do: [ :provider | 
			| signaler |
			signaler := [ provider create ] on: Error do: [ :exception | nil ].
			(signaler isNotNil
				and: [ signaler respondsTo: #signalForViewSelector:fromObject: ])
				ifTrue: [ ^ signaler ] ].
	^ self new
]

{ #category : #signaling }
GtPhlowSameViewErrorSignaler class >> signalForViewSelector: aSelector fromObject: anObject [
	<debuggerCompleteToSender>
	^ self current signalForViewSelector: aSelector fromObject: anObject
]

{ #category : #signaling }
GtPhlowSameViewErrorSignaler >> signalForViewSelector: aSelector fromObject: anObject [
	<debuggerCompleteToSender>
	^ Error
		signal: ('View definition {1} must not return the supplied view. Use aView empty instead.'
				format: {aSelector})
]

Class {
	#name : #GtPhlowSameViewErrorSignalerExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Examples'
}

{ #category : #examples }
GtPhlowSameViewErrorSignalerExamples >> availableSignalersView [
	<gtExample>
	| view |
	view := GtPhlowSameViewErrorSignaler gtAvailableSignalersFor: GtPhlowView empty.
	self assert: view title equals: 'Available signalers'.
	self assert: view questions isNotEmpty.
	self assert: GtPhlowSameViewErrorSignaler availableSignalers isNotEmpty.
	^ GtPhlowSameViewErrorSignaler
]

{ #category : #examples }
GtPhlowSameViewErrorSignalerExamples >> basicFallback [
	<gtExample>
	| signaler exception |
	signaler := GtPhlowSameViewErrorSignaler
			pickSignalerFrom: {GtPhlowSameViewErrorSignaler basicErrorSignaler}.
	self assert: signaler class equals: GtPhlowSameViewErrorSignaler.
	exception := [ signaler signalForViewSelector: #sameViewFor: fromObject: self.
		nil ] on: Error do: [ :error | error ].
	self assert: exception class equals: Error.
	self assert: (exception messageText includesSubstring: 'aView empty').
	^ exception
]

{ #category : #fixtures }
GtPhlowSameViewErrorSignalerExamples >> emptyViewFor: aView [
	^ aView empty
]

{ #category : #examples }
GtPhlowSameViewErrorSignalerExamples >> emptyViewIsAccepted [
	<gtExample>
	| view result |
	view := GtPhlowView empty.
	result := view
			basicOn: self
			perform: #emptyViewFor:
			withArguments: {view}.
	self assert: result isNotNil.
	self assert: result ~~ view.
	^ result
]

{ #category : #fixtures }
GtPhlowSameViewErrorSignalerExamples >> identityView: aView [
	^ aView
]

{ #category : #examples }
GtPhlowSameViewErrorSignalerExamples >> invalidProvidersFallBack [
	<gtExample>
	| signaler |
	signaler := GtPhlowSameViewErrorSignaler
			pickSignalerFrom: {GtPhlowAvailableSameViewErrorSignaler new
						priority: 1;
						creator: [ Error signal: 'Unavailable' ].
					GtPhlowAvailableSameViewErrorSignaler new
						priority: 2;
						creator: [ Object new ].
					GtPhlowSameViewErrorSignaler basicErrorSignaler}.
	self assert: signaler class equals: GtPhlowSameViewErrorSignaler.
	^ signaler
]

{ #category : #fixtures }
GtPhlowSameViewErrorSignalerExamples >> sameViewFor: aView [
	^ self identityView: aView
]

{ #category : #examples }
GtPhlowSameViewErrorSignalerExamples >> sameViewIsRejected [
	<gtExample>
	| view exception |
	view := GtPhlowView empty.
	exception := [ view
			basicOn: self
			perform: #sameViewFor:
			withArguments: {view}.
		nil ] on: Error do: [ :error | error ].
	self assert: exception isNotNil.
	^ exception
]

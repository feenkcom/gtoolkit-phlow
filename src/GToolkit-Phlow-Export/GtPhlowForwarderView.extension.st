Extension { #name : #GtPhlowForwarderView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowForwarderView >> exportedViewAsDeclaredWith: aBuilder [
	"A forwarder that declares nothing is exported as the view it forwards to declares; that view is computed once, since computing it runs the code of the object"
	^self
		propertyAt: #exportStrategy
		ifPresent: [:anExportStrategy | anExportStrategy exportedViewOf: self builder: aBuilder]
		ifAbsent: [self nextForwardedView exportedViewAsDeclaredWith: aBuilder]
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowForwarderView >> exportTarget [
	^self computeForwardedView exportTarget
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowForwarderView >> nextForwardedView [
	"As computeForwardedView, without following a chain of forwarders, so that each of them is asked for its declaration"
	| targetObject |
	targetObject := [self object value] on: Error
				do: [:anError | ^self phlowErrorViewWithException: anError].
	^self on: targetObject perform: self viewSymbol
]

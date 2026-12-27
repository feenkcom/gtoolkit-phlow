"
I am a view that is exported as a picture, with the reason why it is not exported as data; the exporter renders the view its own way.
"
Class {
	#name : #GtPhlowExportedPicture,
	#superclass : #GtPhlowExportedView,
	#instVars : [
		'view',
		'reason'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedPicture class >> view: aView reason: aString [
	^self new setView: aView reason: aString
]

{ #category : #visiting }
GtPhlowExportedPicture >> acceptVisitor: aVisitor [
	^aVisitor visitExportedPicture: self
]

{ #category : #accessing }
GtPhlowExportedPicture >> description [
	^'picture: ' , reason
]

{ #category : #views }
GtPhlowExportedPicture >> gtContentFor: aView [
	<gtView>
	^(aView explicit)
		title: 'Content';
		question: 'Which view is exported as a picture?';
		priority: 10;
		stencil: [view exportRenderingView asElementDo: [:anElement | anElement]]
]

{ #category : #testing }
GtPhlowExportedPicture >> isPicture [
	^true
]

{ #category : #accessing }
GtPhlowExportedPicture >> reason [
	^reason
]

{ #category : #initialization }
GtPhlowExportedPicture >> setView: aView reason: aString [
	view := aView.
	reason := aString
]

{ #category : #accessing }
GtPhlowExportedPicture >> view [
	^view
]

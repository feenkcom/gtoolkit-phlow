"
I am the exported text of a view, such as a text or text editor view or a web browser view that shows text, and the size of the whole text.
"
Class {
	#name : #GtPhlowExportedText,
	#superclass : #GtPhlowExportedView,
	#instVars : [
		'string',
		'totalSize'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedText class >> string: aString totalSize: anInteger [
	^self new setString: aString totalSize: anInteger
]

{ #category : #visiting }
GtPhlowExportedText >> acceptVisitor: aVisitor [
	^aVisitor visitExportedText: self
]

{ #category : #accessing }
GtPhlowExportedText >> description [
	^'text of ' , string size printString , ' of ' , totalSize printString
		, ' characters'
]

{ #category : #views }
GtPhlowExportedText >> gtContentFor: aView [
	<gtView>
	^(aView textEditor)
		title: 'Content';
		question: 'Which text of the view is exported?';
		priority: 10;
		text: [string asRopedText glamorousCodeFont]
]

{ #category : #testing }
GtPhlowExportedText >> isTruncated [
	^string size < totalSize
]

{ #category : #initialization }
GtPhlowExportedText >> setString: aString totalSize: anInteger [
	string := aString.
	totalSize := anInteger
]

{ #category : #accessing }
GtPhlowExportedText >> string [
	^string
]

{ #category : #accessing }
GtPhlowExportedText >> totalSize [
	"The size of the text of the view, of which the start is exported"
	^totalSize
]

"
I am a cell that shows text.
"
Class {
	#name : #GtPhlowExportedTextCell,
	#superclass : #GtPhlowExportedCell,
	#instVars : [
		'string'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedTextCell class >> string: aString [
	^self new setString: aString
]

{ #category : #visiting }
GtPhlowExportedTextCell >> acceptVisitor: aVisitor [
	^aVisitor visitExportedTextCell: self
]

{ #category : #printing }
GtPhlowExportedTextCell >> printOn: aStream [
	aStream nextPutAll: string
]

{ #category : #initialization }
GtPhlowExportedTextCell >> setString: aString [
	string := aString
]

{ #category : #accessing }
GtPhlowExportedTextCell >> string [
	^string
]

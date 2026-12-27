"
I am a cell whose computation raised an error, with the description of the error.
"
Class {
	#name : #GtPhlowExportedErrorCell,
	#superclass : #GtPhlowExportedCell,
	#instVars : [
		'string'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedErrorCell class >> string: aString [
	^self new setString: aString
]

{ #category : #visiting }
GtPhlowExportedErrorCell >> acceptVisitor: aVisitor [
	^aVisitor visitExportedErrorCell: self
]

{ #category : #printing }
GtPhlowExportedErrorCell >> printOn: aStream [
	aStream
		nextPutAll: 'error: ';
		nextPutAll: string
]

{ #category : #initialization }
GtPhlowExportedErrorCell >> setString: aString [
	string := aString
]

{ #category : #accessing }
GtPhlowExportedErrorCell >> string [
	"The description of the error raised while computing the cell"
	^string
]

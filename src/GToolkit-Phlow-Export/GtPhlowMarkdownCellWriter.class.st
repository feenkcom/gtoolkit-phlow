"
I write a cell as inline Markdown on one line, with the characters that Markdown reads as syntax escaped, for the lists, tables and trees of a GtPhlowMarkdownWriter.
"
Class {
	#name : #GtPhlowMarkdownCellWriter,
	#superclass : #GtPhlowExportedCellVisitor,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #escaping }
GtPhlowMarkdownCellWriter >> escaped: aString [
	"A cell stays on one line, and the characters Markdown reads as syntax are text"
	| text listMarkerIndex |
	text := aString trimBoth.
	listMarkerIndex := self listMarkerIndexOf: text.
	^String streamContents: 
			[:aStream |
			text doWithIndex: 
					[:each :index |
					((self syntaxCharacters includes: each) or: [index = listMarkerIndex])
						ifTrue: [aStream nextPut: $\].
					aStream
						nextPut: (each isSeparator ifTrue: [Character space] ifFalse: [each])]]
]

{ #category : #escaping }
GtPhlowMarkdownCellWriter >> isListMarkerAt: anIndex in: aString [
	| markers |
	markers := anIndex = 1 ifTrue: ['-+'] ifFalse: ['.)'].
	^(markers includes: (aString at: anIndex))
		and: [anIndex = aString size or: [(aString at: anIndex + 1) isSeparator]]
]

{ #category : #escaping }
GtPhlowMarkdownCellWriter >> listMarkerIndexOf: aString [
	"The index of a leading - or +, or of the . or ) after leading digits, that would start a list; 0 if there is none"
	| index |
	index := aString findFirst: [:each | each isDigit not].
	^(index > 0 and: [self isListMarkerAt: index in: aString])
		ifTrue: [index]
		ifFalse: [0]
]

{ #category : #escaping }
GtPhlowMarkdownCellWriter >> syntaxCharacters [
	^'\`*_[]<>|#&~'
]

{ #category : #visiting }
GtPhlowMarkdownCellWriter >> visitExportedErrorCell: anExportedErrorCell [
	^'*error: ' , (self escaped: anExportedErrorCell string) , '*'
]

{ #category : #visiting }
GtPhlowMarkdownCellWriter >> visitExportedPictureCell: anExportedPictureCell [
	"Plain Markdown has no picture without a file"
	^'*(picture)*'
]

{ #category : #visiting }
GtPhlowMarkdownCellWriter >> visitExportedTextCell: anExportedTextCell [
	^self escaped: anExportedTextCell string
]

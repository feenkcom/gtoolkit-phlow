"
I check that every class of GToolkit-Phlow-Export with views has a representative whose views open.
"
Class {
	#name : #GtPhlowExportViewsExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export-Examples'
}

{ #category : #accessing }
GtPhlowExportViewsExamples >> representatives [
	| examples |
	examples := GtPhlowExportExamples new.
	^
	{examples builder.
	examples table.
	examples row.
	examples list.
	examples tree.
	examples columnedTree.
	examples text.
	examples explicitViewAsPicture.
	examples pictureCell.
	examples limits}
]

{ #category : #accessing }
GtPhlowExportViewsExamples >> viewClasses [
	^('GToolkit-Phlow-Export' asPackage definedClasses
		select: [:each | each methods anySatisfy: [:method | method hasPragmaNamed: #gtView]])
			asArray
]

{ #category : #examples }
GtPhlowExportViewsExamples >> viewClassesCovered [
	"Every class with views has a representative whose views open"
	<gtExample>
	| representatives |
	representatives := self representatives.
	^self viewClasses asArray collect: 
			[:class |
			self assert: (representatives
						anySatisfy: [:each | each class includesBehavior: class])
				description: [class name , ' has no representative'].
			class
				-> (representatives detect: [:each | each class includesBehavior: class])]
]

{ #category : #examples }
GtPhlowExportViewsExamples >> viewsOpen [
	<gtExample>
	| representatives |
	representatives := self representatives.
	representatives do: [:each | self assertObjectPhlowViewsFor: each].
	^representatives
]

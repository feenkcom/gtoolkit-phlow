"
I decide how a Phlow view is exported outside GT, for example to a wiki: as a picture of the view, or as its data. My subclasses are the strategies an exporter or a view chooses from; a GtPhlowExportedViewBuilder applies me.
"
Class {
	#name : #GtPhlowExportStrategy,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #exporting }
GtPhlowExportStrategy >> exportedViewOf: aView builder: aBuilder [
	^self subclassResponsibility
]

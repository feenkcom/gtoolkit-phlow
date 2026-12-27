"
I export views as GtPhlowExportAsData does, except that the cells of a columned list that are elements become pictures instead of making the whole view a picture.
"
Class {
	#name : #GtPhlowExportAsDataWithPictures,
	#superclass : #GtPhlowExportAsData,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #exporting }
GtPhlowExportAsDataWithPictures >> exportedTableOf: aView builder: aBuilder [
	^aBuilder exportedTableWithPictureCellsOf: aView
]

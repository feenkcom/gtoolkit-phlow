Extension { #name : #GtPhlowView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportAsData [
	"Outside GT, this view is shown as a list, table, tree or text when it is one and its items are text, otherwise as a picture"
	self exportStrategy: GtPhlowExportAsData new
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportAsDataWithPictures [
	"Like exportAsData, but the cells of a columned list that are elements become pictures"
	self exportStrategy: GtPhlowExportAsDataWithPictures new
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportAsPicture [
	"Outside GT, for example in a wiki, this view is shown as a picture"
	self exportStrategy: GtPhlowExportAsPicture new
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedPictureOf: self
		reason: 'not a list, table, tree or text view'
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportedViewAsDeclaredWith: aBuilder [
	^self exportStrategy exportedViewOf: self builder: aBuilder
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportRenderingView [
	"The view that renders me when I am exported as a picture"
	^self
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportStrategy [
	^self propertyAt: #exportStrategy ifAbsent: [GtPhlowExportAsData new]
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportStrategy: anExportStrategy [
	self propertyAt: #exportStrategy put: anExportStrategy
]

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowView >> exportTarget [
	"The view whose content is exported"
	^self
]

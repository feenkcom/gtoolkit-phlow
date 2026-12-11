Class {
	#name : #GtPhlowNullTool,
	#superclass : #GtPhlowAbstractTool,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#category : #'GToolkit-Phlow-Tool - Core'
}

{ #category : #'api - converting' }
GtPhlowNullTool >> asElementDo: aOneArgBlock [
	"Do nothing"
]

{ #category : #'api - converting' }
GtPhlowNullTool >> asTabDo: aBlock [
	"do nothing"
]

{ #category : #'api - converting' }
GtPhlowNullTool >> asToolElementDo: aOneArgBlock [
	"Do nothing"
]

{ #category : #'api - accessing' }
GtPhlowNullTool >> object: anObject [
	"ignore it"
]

Class {
	#name : #GtFilterVirtualExceptionModel,
	#superclass : #GtFilterModel,
	#instVars : [
		'exception'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterVirtualExceptionModel >> exception [
	^ exception
]

{ #category : #accessing }
GtFilterVirtualExceptionModel >> exception: anException [
	| anExceptionCopy |
	anExceptionCopy := GtFilterExceptionFreezer freeze: anException.

	exception := anExceptionCopy
]

{ #category : #testing }
GtFilterVirtualExceptionModel >> isExceptionFilterModel [
	^ true
]

{ #category : #testing }
GtFilterVirtualExceptionModel >> isVirtualFilterModel [
	^ true
]

{ #category : #accessing }
GtFilterVirtualExceptionModel >> name [
	^ 'exception'
]

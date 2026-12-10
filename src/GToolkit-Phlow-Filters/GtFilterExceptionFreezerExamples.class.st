"
Examples of {{gtClass:GtFilterExceptionFreezer}}.
"
Class {
	#name : #GtFilterExceptionFreezerExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Filters-Examples'
}

{ #category : #examples }
GtFilterExceptionFreezerExamples >> freezeSignaledException [
	<gtExample>
	<return: #ZeroDivide>
	| anException aFrozenException |
	anException := self signaledException.
	aFrozenException := GtFilterExceptionFreezer freeze: anException.
	self assert: (aFrozenException == anException) not.
	self assert: aFrozenException class equals: ZeroDivide.
	self assert: aFrozenException signalContext isNotNil.
	^ aFrozenException
]

{ #category : #examples }
GtFilterExceptionFreezerExamples >> freezeUnsignaledException [
	<gtExample>
	<return: #ZeroDivide>
	| anException aFrozenException |
	anException := ZeroDivide new.
	aFrozenException := GtFilterExceptionFreezer freeze: anException.
	self assert: (aFrozenException == anException) not.
	self assert: aFrozenException signalContext isNil.
	^ aFrozenException
]

{ #category : #examples }
GtFilterExceptionFreezerExamples >> signaledException [
	<gtExample>
	<return: #ZeroDivide>
	^ [ 1 / 0 ] on: ZeroDivide do: [ :anException | anException ]
]

"
i am delivered when user scrolling the mouse wheel

scrollHorizontal and scrollVertical are whole units. Trackpads and the Apple Magic Mouse also report
fractions of a unit; backends that know them set preciseHorizontal and preciseVertical.
"
Class {
	#name : 'OSMouseWheelEvent',
	#superclass : 'OSMouseEvent',
	#instVars : [
		'scrollHorizontal',
		'scrollVertical',
		'preciseHorizontal',
		'preciseVertical'
	],
	#category : 'OSWindow-Core-Events',
	#package : 'OSWindow-Core',
	#tag : 'Events'
}

{ #category : 'visitor' }
OSMouseWheelEvent >> accept: aVisitor [
	^ aVisitor visitMouseWheelEvent: self
]

{ #category : 'accessing' }
OSMouseWheelEvent >> preciseHorizontal [
	"Answer the horizontal scroll with sub-unit precision, or scrollHorizontal when the backend reports whole units only."

	^ preciseHorizontal ifNil: [ scrollHorizontal ]
]

{ #category : 'accessing' }
OSMouseWheelEvent >> preciseHorizontal: aNumber [

	preciseHorizontal := aNumber
]

{ #category : 'accessing' }
OSMouseWheelEvent >> preciseVertical [
	"Answer the vertical scroll with sub-unit precision, or scrollVertical when the backend reports whole units only."

	^ preciseVertical ifNil: [ scrollVertical ]
]

{ #category : 'accessing' }
OSMouseWheelEvent >> preciseVertical: aNumber [

	preciseVertical := aNumber
]

{ #category : 'accessing' }
OSMouseWheelEvent >> scrollHorizontal [

	^ scrollHorizontal
]

{ #category : 'accessing' }
OSMouseWheelEvent >> scrollHorizontal: anObject [

	scrollHorizontal := anObject
]

{ #category : 'accessing' }
OSMouseWheelEvent >> scrollVertical [

	^ scrollVertical
]

{ #category : 'accessing' }
OSMouseWheelEvent >> scrollVertical: anObject [

	scrollVertical := anObject
]

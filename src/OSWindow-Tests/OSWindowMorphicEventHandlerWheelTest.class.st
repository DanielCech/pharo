"
I test how OSWindowMorphicEventHandler turns OSWindow wheel events into Morphic ones:
trackpads and the Magic Mouse get the exact distance to scroll, notched wheels keep discrete steps.
"
Class {
	#name : 'OSWindowMorphicEventHandlerWheelTest',
	#superclass : 'TestCase',
	#instVars : [
		'handler',
		'savedPreciseScrolling',
		'savedPixelsPerUnit'
	],
	#category : 'OSWindow-Tests-Tests',
	#package : 'OSWindow-Tests',
	#tag : 'Tests'
}

{ #category : 'helpers' }
OSWindowMorphicEventHandlerWheelTest >> morphicEventForX: x y: y [

	^ handler visitMouseWheelEvent: (OSMouseWheelEvent new
			   position: 0 @ 0;
			   scrollHorizontal: x rounded;
			   scrollVertical: y rounded;
			   preciseHorizontal: x;
			   preciseVertical: y;
			   yourself)
]

{ #category : 'running' }
OSWindowMorphicEventHandlerWheelTest >> setUp [

	super setUp.
	savedPreciseScrolling := OSWindowMorphicEventHandler preciseScrolling.
	savedPixelsPerUnit := OSWindowMorphicEventHandler scrollPixelsPerUnit.
	OSWindowMorphicEventHandler
		preciseScrolling: true;
		scrollPixelsPerUnit: 10.
	handler := OSWindowMorphicEventHandler for: self currentWorld
]

{ #category : 'running' }
OSWindowMorphicEventHandlerWheelTest >> tearDown [

	OSWindowMorphicEventHandler
		preciseScrolling: savedPreciseScrolling;
		scrollPixelsPerUnit: savedPixelsPerUnit.
	super tearDown
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testDisabledPreciseScrollingKeepsDiscreteSteps [

	| event |
	OSWindowMorphicEventHandler preciseScrolling: false.
	event := self morphicEventForX: 0.0 y: -1.3.
	self deny: event hasScrollDelta.
	self assert: event isDown
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testFractionalDeltaSwitchesBackToPrecise [

	4 timesRepeat: [ self morphicEventForX: 0.0 y: 1.0 ].
	self assert: (self morphicEventForX: 0.0 y: 0.4) scrollDelta equals: 0 @ 4.0
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testMovementBelowOneUnitDoesNotScrollSideways [
	"With whole units only, a movement smaller than one unit used to become a step to the right."

	OSWindowMorphicEventHandler preciseScrolling: false.
	self assert: (self morphicEventForX: 0.0 y: 0.3) isNil
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testOnlyDominantAxisScrolls [

	self assert: (self morphicEventForX: 0.3 y: -1.2) scrollDelta equals: 0 @ -12.0.
	self assert: (self morphicEventForX: 1.5 y: 0.2) scrollDelta equals: 15.0 @ 0
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testPreciseInputScrollsByPixels [

	| event |
	event := self morphicEventForX: 0.0 y: -0.7.
	self assert: event hasScrollDelta.
	self assert: event scrollDelta equals: 0 @ -7.0.
	self assert: event isDown
]

{ #category : 'tests' }
OSWindowMorphicEventHandlerWheelTest >> testRunOfWholeDeltasMeansNotchedWheel [

	| event |
	self morphicEventForX: 0.0 y: 0.5.
	3 timesRepeat: [ self assert: (self morphicEventForX: 0.0 y: 1.0) hasScrollDelta ].
	event := self morphicEventForX: 0.0 y: 1.0.
	self deny: event hasScrollDelta.
	self assert: event isUp
]

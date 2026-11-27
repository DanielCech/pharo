"
I test that scroll panes scroll by the exact distance of a MouseWheelEvent that has a scroll delta.
"
Class {
	#name : 'MouseWheelScrollingTest',
	#superclass : 'TestCase',
	#category : 'Morphic-Tests-Widgets',
	#package : 'Morphic-Tests',
	#tag : 'Widgets'
}

{ #category : 'helpers' }
MouseWheelScrollingTest >> wheelEvent: aPoint [

	^ MouseWheelEvent new
		  setType: #mouseWheel
		  position: 0 @ 0
		  direction: (aPoint y > 0
				   ifTrue: [ Character arrowUp ]
				   ifFalse: [ Character arrowDown ])
		  buttons: 0
		  hand: nil
		  stamp: 0;
		  scrollDelta: aPoint;
		  yourself
]

{ #category : 'tests' }
MouseWheelScrollingTest >> testGeneralScrollPaneScrollsByPixelsWithinRange [

	| pane |
	pane := GeneralScrollPaneMorph new.
	pane extent: 200 @ 100.
	pane scrollTarget: (Morph new extent: 150 @ 1000).
	pane mouseWheel: (self wheelEvent: 0 @ -25).
	self assert: pane scroller offset y equals: 25.
	pane mouseWheel: (self wheelEvent: 0 @ 40).
	self assert: pane scroller offset y equals: 0.
	pane mouseWheel: (self wheelEvent: 0 @ -5000).
	self assert: pane scroller offset y equals: 1000 - pane scrollBounds height
]

{ #category : 'tests' }
MouseWheelScrollingTest >> testScrollPaneScrollsByPixelsAndKeepsMargin [

	| pane marginX |
	pane := ScrollPane new.
	pane extent: 200 @ 100.
	pane scroller addMorph: (Morph new extent: 150 @ 1000).
	pane setScrollDeltas.
	marginX := pane scroller offset x.
	pane mouseWheel: (self wheelEvent: 0 @ -25).
	self assert: pane scroller offset equals: marginX @ 25.
	pane mouseWheel: (self wheelEvent: 0 @ 1000).
	self assert: pane scroller offset y equals: 0
]

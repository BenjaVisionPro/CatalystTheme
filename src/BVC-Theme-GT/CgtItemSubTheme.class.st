Class {
	#name : 'CgtItemSubTheme',
	#superclass : 'BrGlamorousItemTheme',
	#instVars : [
		'catalystTheme'
	],
	#category : 'BVC-Theme-GT',
	#package : 'BVC-Theme-GT'
}

{ #category : 'instance creation' }
CgtItemSubTheme class >> theme: aTheme [
	^ self new
		theme: aTheme;
		yourself
]

{ #category : 'private' }
CgtItemSubTheme >> contrastTintColor [
	| aBackground aLuminance |
	aBackground := catalystTheme default contentBackground
			blocResolveColorForTheme: catalystTheme.
	aLuminance := aBackground red * 0.2126 + (aBackground green * 0.7152)
			+ (aBackground blue * 0.0722).
	^ aLuminance < 0.5 ifTrue: [ Color white ] ifFalse: [ Color black ]
]

{ #category : 'accessing' }
CgtItemSubTheme >> defaultColor [
	^ Color transparent
]

{ #category : 'accessing' }
CgtItemSubTheme >> deselectedColor [
	^ Color transparent
]

{ #category : 'accessing' }
CgtItemSubTheme >> focusedBorderColor [
	^ catalystTheme appearanceState themeColour alpha: 0.3
]

{ #category : 'accessing' }
CgtItemSubTheme >> hoveredColor [
	^ self contrastTintColor alpha: 0.12
]

{ #category : 'accessing' }
CgtItemSubTheme >> pressedColor [
	^ self contrastTintColor alpha: 0.16
]

{ #category : 'accessing' }
CgtItemSubTheme >> selectedColor [
	^ catalystTheme appearanceState themeColour
]

{ #category : 'accessing' }
CgtItemSubTheme >> theme [
	^ catalystTheme
]

{ #category : 'accessing' }
CgtItemSubTheme >> theme: aTheme [
	catalystTheme := aTheme
]

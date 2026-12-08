"
I test AIBagOfWords: lowercasing, the words left out (short, stopwords, ignored), counting under stems, and the order of sortedCounts.
"
Class {
	#name : 'AIBagOfWordsTest',
	#superclass : 'TestCase',
	#instVars : [
		'bag'
	],
	#category : 'AI-NLP-Tests',
	#package : 'AI-NLP-Tests'
}

{ #category : 'running' }
AIBagOfWordsTest >> setUp [

	super setUp.
	bag := AIBagOfWords new
]

{ #category : 'tests' }
AIBagOfWordsTest >> testAddIdentifier [

	bag addIdentifier: 'MiEntityBrowser'.
	self assert: bag sortedCounts equals: {
			('browser' -> 1).
			('entity' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testAddIdentifiers [

	bag addIdentifiers: #( #MiEntityBrowser 'entitiesBrowser' #'MooseIDE-Core' ).
	self assert: bag sortedCounts equals: {
			('browser' -> 2).
			('entities' -> 2).
			('core' -> 1).
			('ide' -> 1).
			('moose' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testEmpty [

	self assertEmpty: bag sortedCounts.
	self assert: bag size equals: 0.
	self assert: (bag occurrencesOf: 'word') equals: 0
]

{ #category : 'tests' }
AIBagOfWordsTest >> testIgnoredWordsAreLeftOut [

	bag ignoreWords: #( 'Moose' ).
	bag addAll: #( 'moose' 'Moose' 'model' ).
	self assert: bag sortedCounts equals: { ('model' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testMinimumSize [

	bag minimumSize: 5.
	bag addAll: #( 'tag' 'model' ).
	self assert: bag sortedCounts equals: { ('model' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testOccurrencesOfCountsAllFormsOfTheStem [

	bag addAll: #( 'entity' 'entities' 'Entity' ).
	self assert: (bag occurrencesOf: 'entities') equals: 3.
	self assert: bag size equals: 3
]

{ #category : 'tests' }
AIBagOfWordsTest >> testShortWordsAreLeftOut [

	bag addAll: #( 'x' 'ui' 'tag' ).
	self assert: bag sortedCounts equals: { ('tag' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testSortedCountsMostFrequentFirstThenAlphabetical [

	bag addAll: #( 'model' 'browser' 'query' 'query' ).
	self assert: bag sortedCounts equals: {
			('query' -> 2).
			('browser' -> 1).
			('model' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testStemShownAsItsMostFrequentForm [

	bag addAll: #( 'entity' 'entities' 'entities' ).
	self assert: bag sortedCounts equals: { ('entities' -> 3) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testStemTieShownAsAlphabeticallyFirstForm [

	bag addAll: #( 'presenters' 'presenter' ).
	self assert: bag sortedCounts equals: { ('presenter' -> 2) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testStopwordsAreLeftOut [

	bag addAll: #( 'for' 'The' 'model' ).
	self assert: bag sortedCounts equals: { ('model' -> 1) }
]

{ #category : 'tests' }
AIBagOfWordsTest >> testStopwordsCanBeReplaced [

	bag stopwords: #( 'model' ).
	bag addAll: #( 'for' 'model' ).
	self assert: bag sortedCounts equals: { ('for' -> 1) }
]

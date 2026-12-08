"
I count the words of a text, merging the forms of a word (singular and plural, verb and noun) under their stem, and leaving out the words that carry little meaning.

## Collaborators & Context
- A stemmer (anything answering #stem:, AIPorterStemmer by default) gives the stem a word is counted under.
- Stopwords (a collection of lowercase words, AIStopwordsEngNLTK by default) are left out: grammatical words ('for', 'is', 'the').
- AIIdentifierTokenizer gives the words of program identifiers (#addIdentifier:, #addIdentifiers:).

## Assumptions & Invariants
- Words are lowercased before anything else.
- A word is left out when it is shorter than minimumSize (3 by default), a stopword, or one of ignoredWords (for instance the class prefixes of a project).
- forms maps each stem to a Bag of the lowercased words counted under it; the count of a stem is the size of its Bag.
- A stem is shown as its most frequent form, the alphabetically first one on a tie: 'entities' and 'entity' are counted together and shown as the more frequent of the two.

## Main API
- add: aWord, addAll: aCollection — count words.
- addIdentifier: aString, addIdentifiers: aCollection — count the words of program identifiers ('MooseIDE-Core', #MiEntityBrowser, #at:put:).
- ignoreWords: aCollection, minimumSize: anInteger, stopwords: aCollection, stemmer: aStemmer — configure, before adding words.
- occurrencesOf: aWord — the count of the stem of aWord.
- sortedCounts — form -> count associations, most frequent first.
- size — the number of words counted.

Example, the bag of words of a file of identifiers, one per line:
	| bag |
	bag := AIBagOfWords new
		ignoreWords: #( 'mi' );
		addIdentifiers: 'identifiers.txt' asFileReference contents lines;
		yourself.
	bag sortedCounts
"
Class {
	#name : 'AIBagOfWords',
	#superclass : 'Object',
	#instVars : [
		'forms',
		'stemmer',
		'stopwords',
		'ignoredWords',
		'minimumSize'
	],
	#category : 'AI-NLP-BagOfWords',
	#package : 'AI-NLP',
	#tag : 'BagOfWords'
}

{ #category : 'adding' }
AIBagOfWords >> add: aWord [
	"Count aWord under its stem, unless it is left out"

	| word |
	word := aWord asLowercase.
	(self isCounted: word) ifFalse: [ ^ self ].
	(forms at: (stemmer stem: word) ifAbsentPut: [ Bag new ]) add: word
]

{ #category : 'adding' }
AIBagOfWords >> addAll: aCollection [

	aCollection do: [ :each | self add: each ]
]

{ #category : 'adding' }
AIBagOfWords >> addIdentifier: aString [
	"Count the words of the program identifier aString (see AIIdentifierTokenizer)"

	self addAll: (AIIdentifierTokenizer new tokenize: aString)
]

{ #category : 'adding' }
AIBagOfWords >> addIdentifiers: aCollection [
	"Count the words of each program identifier of aCollection (see AIIdentifierTokenizer)"

	| tokenizer |
	tokenizer := AIIdentifierTokenizer new.
	aCollection do: [ :each | self addAll: (tokenizer tokenize: each) ]
]

{ #category : 'configuring' }
AIBagOfWords >> ignoreWords: aCollection [
	"Leave out the words of aCollection, compared in lowercase (for instance the class prefixes of a project)"

	ignoredWords addAll: (aCollection collect: [ :each | each asLowercase ])
]

{ #category : 'initialization' }
AIBagOfWords >> initialize [

	super initialize.
	forms := Dictionary new.
	stemmer := AIPorterStemmer for: ''.
	stopwords := AIStopwordsEngNLTK stopwordsList asSet.
	ignoredWords := Set new.
	minimumSize := 3
]

{ #category : 'testing' }
AIBagOfWords >> isCounted: aLowercaseWord [

	^ aLowercaseWord size >= minimumSize and: [
		  ((stopwords includes: aLowercaseWord) or: [ ignoredWords includes: aLowercaseWord ]) not ]
]

{ #category : 'configuring' }
AIBagOfWords >> minimumSize: anInteger [
	"Leave out the words shorter than anInteger"

	minimumSize := anInteger
]

{ #category : 'private' }
AIBagOfWords >> mostFrequentOf: aBag [
	"The most frequent word of aBag, the alphabetically first on a tie"

	^ (self sortByCount: aBag valuesAndCounts associations) first key
]

{ #category : 'accessing' }
AIBagOfWords >> occurrencesOf: aWord [
	"The number of words counted under the stem of aWord"

	^ (forms at: (stemmer stem: aWord asLowercase) ifAbsent: [ ^ 0 ]) size
]

{ #category : 'accessing' }
AIBagOfWords >> size [
	"The number of words counted"

	^ forms inject: 0 into: [ :sum :words | sum + words size ]
]

{ #category : 'private' }
AIBagOfWords >> sortByCount: wordToCountAssociations [
	"Most frequent first, then in alphabetical order"

	^ wordToCountAssociations asArray sort: [ :a :b | a value > b value or: [ a value = b value and: [ a key <= b key ] ] ]
]

{ #category : 'accessing' }
AIBagOfWords >> sortedCounts [
	"Form -> count associations, most frequent first, then in alphabetical order. A form is the most frequent word of its stem"

	^ self sortByCount: (forms values collect: [ :words | (self mostFrequentOf: words) -> words size ] as: Array)
]

{ #category : 'configuring' }
AIBagOfWords >> stemmer: aStemmer [
	"Count each word under the stem aStemmer answers for it (#stem:)"

	stemmer := aStemmer
]

{ #category : 'configuring' }
AIBagOfWords >> stopwords: aCollection [
	"Leave out the words of aCollection (lowercase), instead of the default English stopwords"

	stopwords := aCollection asSet
]

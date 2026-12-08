"
I test AIIdentifierTokenizer: the separators and camel case cuts of program identifiers.
"
Class {
	#name : 'AIIdentifierTokenizerTest',
	#superclass : 'TestCase',
	#category : 'AI-NLP-Tests',
	#package : 'AI-NLP-Tests'
}

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testAcronymStaysWhole [

	self assert: (AIIdentifierTokenizer new tokenize: 'MiExportToJSONCommand') equals: #( 'Mi' 'Export' 'To' 'JSON' 'Command' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testCamelCase [

	self assert: (AIIdentifierTokenizer new tokenize: 'actionButtons') equals: #( 'action' 'Buttons' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testDigitsAreWords [

	self assert: (AIIdentifierTokenizer new tokenize: 'Pharo13') equals: #( 'Pharo' '13' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testHyphen [

	self assert: (AIIdentifierTokenizer new tokenize: 'MooseIDE-Core') equals: #( 'Moose' 'IDE' 'Core' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testKeywordSelector [

	self assert: (AIIdentifierTokenizer new tokenize: 'at:put:') equals: #( 'at' 'put' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testLineEnds [

	self
		assert: (AIIdentifierTokenizer new tokenize: ('one{1}two{2}three' format: {
						  String cr.
						  String lf }))
		equals: #( 'one' 'two' 'three' )
]

{ #category : 'tests' }
AIIdentifierTokenizerTest >> testUnderscore [

	self assert: (AIIdentifierTokenizer new tokenize: 'snake_case') equals: #( 'snake' 'case' )
]

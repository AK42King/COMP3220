#
#  Class Lexer - Reads a TINY program and emits tokens
#
class Lexer
# Constructor - Is passed a file to scan and outputs a token
#               each time nextToken() is invoked.
#   @c        - A one character lookahead 
	def initialize(filename)
		# Need to modify this code so that the program
		# doesn't abend if it can't open the file but rather
		# displays an informative message
		@f = File.open(filename,'r:utf-8')
		
		# Go ahead and read in the first character in the source
		# code file (if there is one) so that you can begin
		# lexing the source code file 
		if (! @f.eof?)
			@c = @f.getc()
		else
			@c = "eof"
			@f.close()
		end
	end
	
	# Method nextCh() returns the next character in the file
	def nextCh()
		if (! @f.eof?)
			@c = @f.getc()
		else
			@c = "eof"
		end
		
		return @c
	end

	# Method nextToken() reads characters in the file and returns
	# the next token
	def nextToken() 
		if @c == "eof"
			return Token.new(Token::EOF,"eof")
				
		elsif (whitespace?(@c))
			str =""
		
			while whitespace?(@c)
				str += @c
				nextCh()
			end
		
			tok = Token.new(Token::WS,str)
			return tok
		# My code starts here

    elsif (letter?(@c))
        tokenID = ""
        while letter?(@c)
            tokenID += @c
            nextCh()
        end
        if (tokenID == "print")
            tok = Token.new(Token::PRINT, tokenID)
            return tok
        else
            tok = Token.new(Token::LETTER, tokenID)
            return tok
        end
        
    elsif (numeric?(@c))
        integer = ""
        
        while numeric?(@c)
            integer += @c
            nextCh()
        end
        
        tok = Token.new(Token::NUMERIC, integer)
        return tok
        
    elsif (@c == '(')
        nextCh()
        tok = Token.new(Token::LPAREN, "(")
        return tok
        
    elsif (@c == ')')
        nextCh()
        tok = Token.new(Token::RPAREN, ")")
        return tok
        
    elsif (@c == '+')
        nextCh()
        tok = Token.new(Token::ADD, "+")
        return tok
    
    elsif (@c == '-')
        nextCh()
        tok = Token.new(Token::SUB, "-")
        return tok
        
    elsif (@c == '/')
        nextCh()
        tok = Token.new(Token::DIV, "/")
        return tok
        
    elsif (@c == '*')
        nextCh()
        tok = Token.new(Token::MULT, "*")
        return tok
    
    elsif (@c == '=')
        nextCh()
        tok = Token.new(Token::EQUALS, "=")
        return tok
        
    else
        nextCh()
        tok = Token.new("unknown","unknown")
        end
    end
		
	
end
#
# Helper methods for Scanner
#
def letter?(lookAhead)
	lookAhead =~ /^[a-z]|[A-Z]$/
end

def numeric?(lookAhead)
	lookAhead =~ /^(\d)+$/
end

def whitespace?(lookAhead)
	lookAhead =~ /^(\s)+$/
end
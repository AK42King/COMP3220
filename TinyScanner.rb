#
#  Class Lexer - Reads a TINY program and emits tokens
#
class Scanner
# Constructor - Is passed a file to scan and outputs a token
#               each time nextToken() is invoked.
#   @c        - A one character lookahead 
	def initialize(filename)
		begin
			@f = File.open(filename, 'r:utf-8')
			@c = @f.getc() unless @f.eof?
		  rescue StandardError => e
			puts "Error opening file: #{e.message}"
			@c = "eof"
			@f&.close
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
		 elsif letter?(@c)
			
			str = ""
	  
			while letter?(@c) || numeric?(@c)
			  str += @c
			  nextCh()
			end
	  
			if str == "if"
			  return Token.new(Token::IF, "if")
			elsif str == "then"
			  return Token.new(Token::THEN, "then")
			else
			  return Token.new(Token::ID, str)
			end
		  elsif numeric?(@c)
			
			str = ""
	  
			while numeric?(@c)
			  str += @c
			  nextCh()
			end
	  
			return Token.new(Token::NUM, str)
		  else
			
			tok = Token.new(Token::UNKWN, @c)
			nextCh() 
			return tok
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
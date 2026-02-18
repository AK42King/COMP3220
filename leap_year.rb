        def leap_year?(year)
            if year % 400 == 0
                return true
            elsif year % 100 == 0
                return false
            elsif year % 4 == 0
                return true
            else
                return false
            end
        end
    # Description
        # This program is to check if the year is leap year or not



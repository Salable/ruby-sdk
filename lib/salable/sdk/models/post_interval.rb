module Salable
    module SDK
        module Models
            ## 
            # The billing interval for recurring charges (e.g., month, year). Required for subscription mode. Set to null for one-time payments.
            PostInterval = {
                Day: :Day,
                Week: :Week,
                Month: :Month,
                Year: :Year,
            }
        end
    end
end

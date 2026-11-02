module Salable
    module SDK
        module Models
            ## 
            # The billing interval for this cart item. One of `day`, `week`, `month`, `year`. If the cart already has an interval set, this value must match it.
            CreateCartItemRequestSchemaInterval = {
                Day: :Day,
                Week: :Week,
                Month: :Month,
                Year: :Year,
            }
        end
    end
end

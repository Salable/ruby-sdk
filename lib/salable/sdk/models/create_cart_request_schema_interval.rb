module Salable
    module SDK
        module Models
            ## 
            # The billing interval for the cart. If set to one of `day`, `week`, `month`, `year`. Must be set alongside `intervalCount`. If set to `null` the cart will be treated as a one off purchase.
            CreateCartRequestSchemaInterval = {
                Day: :Day,
                Week: :Week,
                Month: :Month,
                Year: :Year,
            }
        end
    end
end

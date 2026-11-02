module Salable
    module SDK
        module Models
            ## 
            # The billing interval for the subscription. One of `day`, `week`, `month`, `year`.
            ApiSubscriptionsPostInterval = {
                Day: :Day,
                Week: :Week,
                Month: :Month,
                Year: :Year,
            }
        end
    end
end

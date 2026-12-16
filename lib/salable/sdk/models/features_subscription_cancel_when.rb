module Salable
    module SDK
        module Models
            ## 
            # `now` cancels the subscription immediately. `end` schedules cancellation at the end of the current billing period.
            FeaturesSubscriptionCancelWhen = {
                Now: :Now,
                End_escaped: :End_escaped,
            }
        end
    end
end

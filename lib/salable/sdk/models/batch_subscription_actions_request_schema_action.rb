module Salable
    module SDK
        module Models
            ## 
            # The action to perform on all provided subscriptions. One of `cancel`, `enable-auto-renew`, `disable-auto-renew`, `delete`. The `delete` action is only available in test mode.
            BatchSubscriptionActionsRequestSchemaAction = {
                Cancel: :Cancel,
                EnableAutoRenew: :EnableAutoRenew,
                DisableAutoRenew: :DisableAutoRenew,
                Delete: :Delete,
            }
        end
    end
end

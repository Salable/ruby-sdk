module Salable
    module SDK
        module Api
            module Events
                GetTypesQueryParameterType = {
                    Subscription_created: :Subscription_created,
                    Subscription_updated: :Subscription_updated,
                    Subscription_cancelled: :Subscription_cancelled,
                    Usage_finalised: :Usage_finalised,
                    Usage_recorded: :Usage_recorded,
                    Receipt_created: :Receipt_created,
                    Owner_updated: :Owner_updated,
                    Ping: :Ping,
                }
            end
        end
    end
end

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
                    Tokens_accrued: :Tokens_accrued,
                    Tokens_consumed: :Tokens_consumed,
                    Tokens_overage: :Tokens_overage,
                    Tokens_expired: :Tokens_expired,
                    Ping: :Ping,
                }
            end
        end
    end
end

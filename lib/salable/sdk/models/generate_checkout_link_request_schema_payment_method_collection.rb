module Salable
    module SDK
        module Models
            ## 
            # Whether a card is required at checkout. Applies only when trial days are set on a plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on any of the plans. This is only required when the plans' parent product settings have differing trial card behaviour.
            GenerateCheckoutLinkRequestSchemaPaymentMethodCollection = {
                Always: :Always,
                If_required: :If_required,
            }
        end
    end
end

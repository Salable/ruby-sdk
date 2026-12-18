module Salable
    module SDK
        module Models
            ## 
            # Whether a card is required at checkout. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on the plan. Defaults to the plan's product settings trial card behaviour.
            GenerateQuickCheckoutLinkRequestSchemaPaymentMethodCollection = {
                Always: :Always,
                If_required: :If_required,
            }
        end
    end
end

module Salable
    module SDK
        module Models
            ## 
            # The default for whether a card is required at checkout for plans under this product. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless.
            UpdateProductRequestSchemaSettingsTrialCardBehaviour = {
                Always: :Always,
                If_required: :If_required,
            }
        end
    end
end

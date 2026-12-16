module Salable
    module SDK
        module Models
            ## 
            # Controls whether to prefill the customer's saved card details at checkout. One of `none`, `always`, `choice`.
            UpdateProductRequestSchemaSettingsCardPrefillPreference = {
                None: :None,
                Always: :Always,
                Choice: :Choice,
            }
        end
    end
end

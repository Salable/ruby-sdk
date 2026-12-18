module Salable
    module SDK
        module Models
            ## 
            # Controls how saved payment methods are handled. Options: "always" (always save), "choice" (customer chooses), "none" (never save). Defaults to product setting if not specified.
            GenerateQuickCheckoutLinkRequestSchemaCardPrefillPreference = {
                None: :None,
                Always: :Always,
                Choice: :Choice,
            }
        end
    end
end

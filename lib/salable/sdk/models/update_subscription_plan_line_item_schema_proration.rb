module Salable
    module SDK
        module Models
            ## 
            # Controls how Stripe handles proration when the quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
            UpdateSubscriptionPlanLineItemSchemaProration = {
                Always_invoice: :Always_invoice,
                Create_prorations: :Create_prorations,
                None: :None,
            }
        end
    end
end

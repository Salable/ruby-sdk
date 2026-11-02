module Salable
    module SDK
        module Models
            ## 
            # Controls how Stripe handles proration when items change mid-billing-period. Required for paid subscriptions; not applicable to Salable-only subscriptions. One of `always_invoice`, `create_prorations`, `none`.
            UpdateSubscriptionItemsRequestSchemaProration = {
                Always_invoice: :Always_invoice,
                Create_prorations: :Create_prorations,
                None: :None,
            }
        end
    end
end

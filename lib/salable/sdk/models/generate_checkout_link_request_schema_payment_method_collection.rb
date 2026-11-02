module Salable
    module SDK
        module Models
            ## 
            # Controls whether Stripe always collects a payment method for subscription Checkout or only collects one when payment is due. If any plans contain one-off line items, the payment method collection will fallback to `always`. Defaults to `always`.
            GenerateCheckoutLinkRequestSchemaPaymentMethodCollection = {
                Always: :Always,
                If_required: :If_required,
            }
        end
    end
end

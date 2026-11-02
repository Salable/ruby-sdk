require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # The portal features to enable for this session.
            class CreateOwnerPortalRequestSchemaFeatures
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Enables a customer to update their personal information.
                @customer_update
                ## 
                # Enables a customer to view their invoice history.
                @invoice_history
                ## 
                # Enables a customer to update their payment card details.
                @payment_method_update
                ## 
                # Enables a customer to cancel their subscription.
                @subscription_cancel
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_owner_portal_request_schema_features
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateOwnerPortalRequestSchemaFeatures.new
                end
                ## 
                ## Gets the customerUpdate property value. Enables a customer to update their personal information.
                ## @return a features_customer_update
                ## 
                def customer_update
                    return @customer_update
                end
                ## 
                ## Sets the customerUpdate property value. Enables a customer to update their personal information.
                ## @param value Value to set for the customerUpdate property.
                ## @return a void
                ## 
                def customer_update=(value)
                    @customer_update = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "customerUpdate" => lambda {|n| @customer_update = n.get_object_value(lambda {|pn| Salable::SDK::Models::FeaturesCustomerUpdate.create_from_discriminator_value(pn) }) },
                        "invoiceHistory" => lambda {|n| @invoice_history = n.get_object_value(lambda {|pn| Salable::SDK::Models::FeaturesInvoiceHistory.create_from_discriminator_value(pn) }) },
                        "paymentMethodUpdate" => lambda {|n| @payment_method_update = n.get_object_value(lambda {|pn| Salable::SDK::Models::FeaturesPaymentMethodUpdate.create_from_discriminator_value(pn) }) },
                        "subscriptionCancel" => lambda {|n| @subscription_cancel = n.get_object_value(lambda {|pn| Salable::SDK::Models::FeaturesSubscriptionCancel.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the invoiceHistory property value. Enables a customer to view their invoice history.
                ## @return a features_invoice_history
                ## 
                def invoice_history
                    return @invoice_history
                end
                ## 
                ## Sets the invoiceHistory property value. Enables a customer to view their invoice history.
                ## @param value Value to set for the invoiceHistory property.
                ## @return a void
                ## 
                def invoice_history=(value)
                    @invoice_history = value
                end
                ## 
                ## Gets the paymentMethodUpdate property value. Enables a customer to update their payment card details.
                ## @return a features_payment_method_update
                ## 
                def payment_method_update
                    return @payment_method_update
                end
                ## 
                ## Sets the paymentMethodUpdate property value. Enables a customer to update their payment card details.
                ## @param value Value to set for the paymentMethodUpdate property.
                ## @return a void
                ## 
                def payment_method_update=(value)
                    @payment_method_update = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("customerUpdate", @customer_update)
                    writer.write_object_value("invoiceHistory", @invoice_history)
                    writer.write_object_value("paymentMethodUpdate", @payment_method_update)
                    writer.write_object_value("subscriptionCancel", @subscription_cancel)
                end
                ## 
                ## Gets the subscriptionCancel property value. Enables a customer to cancel their subscription.
                ## @return a features_subscription_cancel
                ## 
                def subscription_cancel
                    return @subscription_cancel
                end
                ## 
                ## Sets the subscriptionCancel property value. Enables a customer to cancel their subscription.
                ## @param value Value to set for the subscriptionCancel property.
                ## @return a void
                ## 
                def subscription_cancel=(value)
                    @subscription_cancel = value
                end
            end
        end
    end
end

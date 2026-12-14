require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetOwnerDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The carts property
                @carts
                ## 
                # The createdAt property
                @created_at
                ## 
                # The emailAddress property
                @email_address
                ## 
                # The groups property
                @groups
                ## 
                # The id property
                @id
                ## 
                # The name property
                @name
                ## 
                # The organisation property
                @organisation
                ## 
                # The receipts property
                @receipts
                ## 
                # The stripeCustomerId property
                @stripe_customer_id
                ## 
                # The subscriptions property
                @subscriptions
                ## 
                # The updatedAt property
                @updated_at
                ## 
                # The value property
                @value
                ## 
                ## Gets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @return a i_dictionary
                ## 
                def additional_data
                    return @additional_data
                end
                ## 
                ## Sets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @param value Value to set for the AdditionalData property.
                ## @return a void
                ## 
                def additional_data=(value)
                    @additional_data = value
                end
                ## 
                ## Gets the carts property value. The carts property
                ## @return a carts_list
                ## 
                def carts
                    return @carts
                end
                ## 
                ## Sets the carts property value. The carts property
                ## @param value Value to set for the carts property.
                ## @return a void
                ## 
                def carts=(value)
                    @carts = value
                end
                ## 
                ## Instantiates a new GetOwnerDetailSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Gets the createdAt property value. The createdAt property
                ## @return a string
                ## 
                def created_at
                    return @created_at
                end
                ## 
                ## Sets the createdAt property value. The createdAt property
                ## @param value Value to set for the createdAt property.
                ## @return a void
                ## 
                def created_at=(value)
                    @created_at = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_owner_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetOwnerDetailSchemaData.new
                end
                ## 
                ## Gets the emailAddress property value. The emailAddress property
                ## @return a string
                ## 
                def email_address
                    return @email_address
                end
                ## 
                ## Sets the emailAddress property value. The emailAddress property
                ## @param value Value to set for the emailAddress property.
                ## @return a void
                ## 
                def email_address=(value)
                    @email_address = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "carts" => lambda {|n| @carts = n.get_object_value(lambda {|pn| Salable::SDK::Models::CartsList.create_from_discriminator_value(pn) }) },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "emailAddress" => lambda {|n| @email_address = n.get_string_value() },
                        "groups" => lambda {|n| @groups = n.get_object_value(lambda {|pn| Salable::SDK::Models::GroupsList.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "receipts" => lambda {|n| @receipts = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetOwnerDetailSchemaDataReceiptsList.create_from_discriminator_value(pn) }) },
                        "stripeCustomerId" => lambda {|n| @stripe_customer_id = n.get_string_value() },
                        "subscriptions" => lambda {|n| @subscriptions = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetOwnerDetailSchemaDataSubscriptionsList.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                        "value" => lambda {|n| @value = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the groups property value. The groups property
                ## @return a groups_list
                ## 
                def groups
                    return @groups
                end
                ## 
                ## Sets the groups property value. The groups property
                ## @param value Value to set for the groups property.
                ## @return a void
                ## 
                def groups=(value)
                    @groups = value
                end
                ## 
                ## Gets the id property value. The id property
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The id property
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
                end
                ## 
                ## Gets the organisation property value. The organisation property
                ## @return a string
                ## 
                def organisation
                    return @organisation
                end
                ## 
                ## Sets the organisation property value. The organisation property
                ## @param value Value to set for the organisation property.
                ## @return a void
                ## 
                def organisation=(value)
                    @organisation = value
                end
                ## 
                ## Gets the receipts property value. The receipts property
                ## @return a get_owner_detail_schema_data_receipts_list
                ## 
                def receipts
                    return @receipts
                end
                ## 
                ## Sets the receipts property value. The receipts property
                ## @param value Value to set for the receipts property.
                ## @return a void
                ## 
                def receipts=(value)
                    @receipts = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("carts", @carts)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("emailAddress", @email_address)
                    writer.write_object_value("groups", @groups)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("receipts", @receipts)
                    writer.write_string_value("stripeCustomerId", @stripe_customer_id)
                    writer.write_object_value("subscriptions", @subscriptions)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_string_value("value", @value)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the stripeCustomerId property value. The stripeCustomerId property
                ## @return a string
                ## 
                def stripe_customer_id
                    return @stripe_customer_id
                end
                ## 
                ## Sets the stripeCustomerId property value. The stripeCustomerId property
                ## @param value Value to set for the stripeCustomerId property.
                ## @return a void
                ## 
                def stripe_customer_id=(value)
                    @stripe_customer_id = value
                end
                ## 
                ## Gets the subscriptions property value. The subscriptions property
                ## @return a get_owner_detail_schema_data_subscriptions_list
                ## 
                def subscriptions
                    return @subscriptions
                end
                ## 
                ## Sets the subscriptions property value. The subscriptions property
                ## @param value Value to set for the subscriptions property.
                ## @return a void
                ## 
                def subscriptions=(value)
                    @subscriptions = value
                end
                ## 
                ## Gets the updatedAt property value. The updatedAt property
                ## @return a string
                ## 
                def updated_at
                    return @updated_at
                end
                ## 
                ## Sets the updatedAt property value. The updatedAt property
                ## @param value Value to set for the updatedAt property.
                ## @return a void
                ## 
                def updated_at=(value)
                    @updated_at = value
                end
                ## 
                ## Gets the value property value. The value property
                ## @return a string
                ## 
                def value
                    return @value
                end
                ## 
                ## Sets the value property value. The value property
                ## @param value Value to set for the value property.
                ## @return a void
                ## 
                def value=(value)
                    @value = value
                end
            end
        end
    end
end

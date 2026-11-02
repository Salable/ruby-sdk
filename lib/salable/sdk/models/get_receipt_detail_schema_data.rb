require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetReceiptDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The owner property
                @owner
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The receiptItems property
                @receipt_items
                ## 
                # The subscriptionId property
                @subscription_id
                ## 
                # The updatedAt property
                @updated_at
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
                ## Instantiates a new GetReceiptDetailSchemaData and sets the default values.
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
                ## @return a get_receipt_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetReceiptDetailSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetReceiptDetailSchemaDataOwner.create_from_discriminator_value(pn) }) },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "receiptItems" => lambda {|n| @receipt_items = n.get_object_value(lambda {|pn| Salable::SDK::Models::ReceiptItemsList.create_from_discriminator_value(pn) }) },
                        "subscriptionId" => lambda {|n| @subscription_id = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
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
                ## Gets the owner property value. The owner property
                ## @return a get_receipt_detail_schema_data_owner
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. The owner property
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Gets the ownerId property value. The ownerId property
                ## @return a string
                ## 
                def owner_id
                    return @owner_id
                end
                ## 
                ## Sets the ownerId property value. The ownerId property
                ## @param value Value to set for the ownerId property.
                ## @return a void
                ## 
                def owner_id=(value)
                    @owner_id = value
                end
                ## 
                ## Gets the receiptItems property value. The receiptItems property
                ## @return a receipt_items_list
                ## 
                def receipt_items
                    return @receipt_items
                end
                ## 
                ## Sets the receiptItems property value. The receiptItems property
                ## @param value Value to set for the receiptItems property.
                ## @return a void
                ## 
                def receipt_items=(value)
                    @receipt_items = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("owner", @owner)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_object_value("receiptItems", @receipt_items)
                    writer.write_string_value("subscriptionId", @subscription_id)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscriptionId property value. The subscriptionId property
                ## @return a string
                ## 
                def subscription_id
                    return @subscription_id
                end
                ## 
                ## Sets the subscriptionId property value. The subscriptionId property
                ## @param value Value to set for the subscriptionId property.
                ## @return a void
                ## 
                def subscription_id=(value)
                    @subscription_id = value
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
            end
        end
    end
end

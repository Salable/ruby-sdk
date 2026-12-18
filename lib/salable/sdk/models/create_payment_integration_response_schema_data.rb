require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreatePaymentIntegrationResponseSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The accountId property
                @account_id
                ## 
                # The accountType property
                @account_type
                ## 
                # The country property
                @country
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
                # The status property
                @status
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the accountId property value. The accountId property
                ## @return a string
                ## 
                def account_id
                    return @account_id
                end
                ## 
                ## Sets the accountId property value. The accountId property
                ## @param value Value to set for the accountId property.
                ## @return a void
                ## 
                def account_id=(value)
                    @account_id = value
                end
                ## 
                ## Gets the accountType property value. The accountType property
                ## @return a create_payment_integration_response_schema_data_account_type
                ## 
                def account_type
                    return @account_type
                end
                ## 
                ## Sets the accountType property value. The accountType property
                ## @param value Value to set for the accountType property.
                ## @return a void
                ## 
                def account_type=(value)
                    @account_type = value
                end
                ## 
                ## Gets the country property value. The country property
                ## @return a string
                ## 
                def country
                    return @country
                end
                ## 
                ## Sets the country property value. The country property
                ## @param value Value to set for the country property.
                ## @return a void
                ## 
                def country=(value)
                    @country = value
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
                ## @return a create_payment_integration_response_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreatePaymentIntegrationResponseSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "accountId" => lambda {|n| @account_id = n.get_string_value() },
                        "accountType" => lambda {|n| @account_type = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreatePaymentIntegrationResponseSchemaDataAccountType.create_from_discriminator_value(pn) }) },
                        "country" => lambda {|n| @country = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "status" => lambda {|n| @status = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreatePaymentIntegrationResponseSchemaDataStatus.create_from_discriminator_value(pn) }) },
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("accountId", @account_id)
                    writer.write_object_value("accountType", @account_type)
                    writer.write_string_value("country", @country)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("status", @status)
                    writer.write_string_value("updatedAt", @updated_at)
                end
                ## 
                ## Gets the status property value. The status property
                ## @return a create_payment_integration_response_schema_data_status
                ## 
                def status
                    return @status
                end
                ## 
                ## Sets the status property value. The status property
                ## @param value Value to set for the status property.
                ## @return a void
                ## 
                def status=(value)
                    @status = value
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

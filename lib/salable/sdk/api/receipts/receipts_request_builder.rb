require 'microsoft_kiota_abstractions'
require_relative '../../models/error_response_body'
require_relative '../../models/get_receipt_list_schema'
require_relative '../api'
require_relative './batch/batch_request_builder'
require_relative './item/receipts_item_request_builder'
require_relative './receipts'

module Salable
    module SDK
        module Api
            module Receipts
                ## 
                # Builds and executes requests for operations under #api#receipts
                class ReceiptsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The batch property
                    def batch()
                        return Salable::SDK::Api::Receipts::Batch::BatchRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Gets an item from the Salable::SDK.api.receipts.item collection
                    ## @param id Resource ID
                    ## @return a receipts_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::Receipts::Item::ReceiptsItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new ReceiptsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/receipts{?after*,before*,expand,limit*,lineItems,owner,search*,sort*,subscription*,subscriptionId*}")
                    end
                    ## 
                    ## List Receipts
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_receipt_list_schema
                    ## 
                    def get(request_configuration=nil)
                        request_info = self.to_get_request_information(
                            request_configuration
                        )
                        error_mapping = Hash.new
                        error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetReceiptListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## List Receipts
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a request_information
                    ## 
                    def to_get_request_information(request_configuration=nil)
                        request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                        unless request_configuration.nil?
                            request_info.add_headers_from_raw_object(request_configuration.headers)
                            request_info.set_query_string_parameters_from_raw_object(request_configuration.query_parameters)
                            request_info.add_request_options(request_configuration.options)
                        end
                        request_info.url_template = @url_template
                        request_info.path_parameters = @path_parameters
                        request_info.http_method = :GET
                        request_info.headers.try_add('Accept', 'application/json')
                        return request_info
                    end
                    ## 
                    ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                    ## @param raw_url The raw URL to use for the request builder.
                    ## @return a receipts_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return ReceiptsRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # List Receipts
                    class ReceiptsRequestBuilderGetQueryParameters
                        attr_accessor :after
                        attr_accessor :before
                        attr_accessor :expand
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Filter by line item ID. Accepts a comma-separated list of line item IDs.
                        attr_accessor :line_items
                        ## 
                        # Filter by owner ID. Accepts a comma-separated list of owner IDs.
                        attr_accessor :owner
                        ## 
                        # Search by receipt ID, owner ID or value, receipt item ID, or line item ID or name.
                        attr_accessor :search
                        ## 
                        # Sort results by a field and direction. Supported values: id:asc, id:desc, owner:asc, owner:desc, createdAt:asc, createdAt:desc.
                        attr_accessor :sort
                        ## 
                        # Returns only receipts linked to this subscription ID.
                        attr_accessor :subscription
                        ## 
                        # Deprecated: use `subscription` instead.
                        attr_accessor :subscription_id

                        ## 
                        ## Maps the query parameters names to their encoded names for the URI template parsing.
                        ## @param original_name The original query parameter name in the class.
                        ## @return a string
                        ## 
                        def get_query_parameter(original_name)
                            raise StandardError, 'original_name cannot be null' if original_name.nil?
                            case original_name
                            when "line_items"
                                return "lineItems"
                            when "subscription_id"
                                return "subscriptionId"
                            else
                                return original_name
                            end
                        end
                    end
                end
            end
        end
    end
end

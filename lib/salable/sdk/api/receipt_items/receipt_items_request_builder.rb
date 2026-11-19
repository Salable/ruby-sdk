require 'microsoft_kiota_abstractions'
require_relative '../../models/error_response_body'
require_relative '../../models/get_receipt_item_list_schema'
require_relative '../api'
require_relative './receipt_items'

module Salable
    module SDK
        module Api
            module ReceiptItems
                ## 
                # Builds and executes requests for operations under #api#receipt-items
                class ReceiptItemsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    ## Instantiates a new ReceiptItemsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/receipt-items{?after*,before*,limit*,receipt*}")
                    end
                    ## 
                    ## Returns a list of your receipt items. They are sorted by `createdAt`, with the most recently created appearing first.
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_receipt_item_list_schema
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
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetReceiptItemListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Returns a list of your receipt items. They are sorted by `createdAt`, with the most recently created appearing first.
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
                    ## @return a receipt_items_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return ReceiptItemsRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # Returns a list of your receipt items. They are sorted by `createdAt`, with the most recently created appearing first.
                    class ReceiptItemsRequestBuilderGetQueryParameters
                        ## 
                        # Return records after this cursor for forward pagination. Use the `nextCursor` from a previous response.
                        attr_accessor :after
                        ## 
                        # Return records before this cursor for backwards pagination. Use the `previousCursor` from a previous response.
                        attr_accessor :before
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Returns only receipt items linked to this receipt ID.
                        attr_accessor :receipt
                    end
                end
            end
        end
    end
end

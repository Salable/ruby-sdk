require 'microsoft_kiota_abstractions'
require_relative '../../../models/error_response_body'
require_relative '../../../models/get_webhook_detail_schema'
require_relative '../../../models/update_webhook_request_schema'
require_relative '../../api'
require_relative '../webhooks'
require_relative './item'
require_relative './ping/ping_request_builder'

module Salable
    module SDK
        module Api
            module Webhooks
                module Item
                    ## 
                    # Builds and executes requests for operations under #api#webhooks#{id}
                    class WebhooksItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        # The ping property
                        def ping()
                            return Salable::SDK::Api::Webhooks::Item::Ping::PingRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        ## Instantiates a new WebhooksItemRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/webhooks/{id}{?expand}")
                        end
                        ## 
                        ## Delete Webhook Destination
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of void
                        ## 
                        def delete(request_configuration=nil)
                            request_info = self.to_delete_request_information(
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
                            return @request_adapter.send_no_response_content_async(request_info, error_mapping)
                        end
                        ## 
                        ## Response is sorted by createdAt in descending order. The pagination is cursor based.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of get_webhook_detail_schema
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
                            return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetWebhookDetailSchema.create_from_discriminator_value(pn) }, error_mapping)
                        end
                        ## 
                        ## Update Webhook Destination
                        ## @param body The request body
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of void
                        ## 
                        def patch(body, request_configuration=nil)
                            raise StandardError, 'body cannot be null' if body.nil?
                            request_info = self.to_patch_request_information(
                                body, request_configuration
                            )
                            error_mapping = Hash.new
                            error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            return @request_adapter.send_no_response_content_async(request_info, error_mapping)
                        end
                        ## 
                        ## Delete Webhook Destination
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a request_information
                        ## 
                        def to_delete_request_information(request_configuration=nil)
                            request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                            unless request_configuration.nil?
                                request_info.add_headers_from_raw_object(request_configuration.headers)
                                request_info.add_request_options(request_configuration.options)
                            end
                            request_info.url_template = @url_template
                            request_info.path_parameters = @path_parameters
                            request_info.http_method = :DELETE
                            request_info.headers.try_add('Accept', 'application/json')
                            return request_info
                        end
                        ## 
                        ## Response is sorted by createdAt in descending order. The pagination is cursor based.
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
                        ## Update Webhook Destination
                        ## @param body The request body
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a request_information
                        ## 
                        def to_patch_request_information(body, request_configuration=nil)
                            raise StandardError, 'body cannot be null' if body.nil?
                            request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                            unless request_configuration.nil?
                                request_info.add_headers_from_raw_object(request_configuration.headers)
                                request_info.add_request_options(request_configuration.options)
                            end
                            request_info.set_content_from_parsable(@request_adapter, 'application/json', body)
                            request_info.url_template = @url_template
                            request_info.path_parameters = @path_parameters
                            request_info.http_method = :PATCH
                            request_info.headers.try_add('Accept', 'application/json')
                            return request_info
                        end
                        ## 
                        ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                        ## @param raw_url The raw URL to use for the request builder.
                        ## @return a webhooks_item_request_builder
                        ## 
                        def with_url(raw_url)
                            raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                            return WebhooksItemRequestBuilder.new(raw_url, @request_adapter)
                        end

                        ## 
                        # Response is sorted by createdAt in descending order. The pagination is cursor based.
                        class WebhooksItemRequestBuilderGetQueryParameters
                            attr_accessor :expand
                        end
                    end
                end
            end
        end
    end
end

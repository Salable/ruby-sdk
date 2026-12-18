require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetSubscriptionInvoicesSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # The account_country property
                @account_country
                ## 
                # The account_name property
                @account_name
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The amount_due property
                @amount_due
                ## 
                # The amount_overpaid property
                @amount_overpaid
                ## 
                # The amount_paid property
                @amount_paid
                ## 
                # The amount_remaining property
                @amount_remaining
                ## 
                # The amount_shipping property
                @amount_shipping
                ## 
                # The application property
                @application
                ## 
                # The attempt_count property
                @attempt_count
                ## 
                # The attempted property
                @attempted
                ## 
                # The auto_advance property
                @auto_advance
                ## 
                # The automatic_tax property
                @automatic_tax
                ## 
                # The billing_reason property
                @billing_reason
                ## 
                # The collection_method property
                @collection_method
                ## 
                # The created property
                @created
                ## 
                # The currency property
                @currency
                ## 
                # The customer property
                @customer
                ## 
                # The customer_address property
                @customer_address
                ## 
                # The customer_email property
                @customer_email
                ## 
                # The customer_name property
                @customer_name
                ## 
                # The customer_tax_exempt property
                @customer_tax_exempt
                ## 
                # The effective_at property
                @effective_at
                ## 
                # The ending_balance property
                @ending_balance
                ## 
                # The hosted_invoice_url property
                @hosted_invoice_url
                ## 
                # The id property
                @id
                ## 
                # The invoice_pdf property
                @invoice_pdf
                ## 
                # The issuer property
                @issuer
                ## 
                # The lines property
                @lines
                ## 
                # The livemode property
                @livemode
                ## 
                # The metadata property
                @metadata
                ## 
                # The number property
                @number
                ## 
                # The object property
                @object
                ## 
                # The paid property
                @paid
                ## 
                # The paid_out_of_band property
                @paid_out_of_band
                ## 
                # The parent property
                @parent
                ## 
                # The payment_settings property
                @payment_settings
                ## 
                # The period_end property
                @period_end
                ## 
                # The period_start property
                @period_start
                ## 
                # The post_payment_credit_notes_amount property
                @post_payment_credit_notes_amount
                ## 
                # The pre_payment_credit_notes_amount property
                @pre_payment_credit_notes_amount
                ## 
                # The starting_balance property
                @starting_balance
                ## 
                # The status property
                @status
                ## 
                # The status_transitions property
                @status_transitions
                ## 
                # The subscription property
                @subscription
                ## 
                # The subscription_details property
                @subscription_details
                ## 
                # The subtotal property
                @subtotal
                ## 
                # The subtotal_excluding_tax property
                @subtotal_excluding_tax
                ## 
                # The total property
                @total
                ## 
                # The total_excluding_tax property
                @total_excluding_tax
                ## 
                # The webhooks_delivered_at property
                @webhooks_delivered_at
                ## 
                ## Gets the account_country property value. The account_country property
                ## @return a string
                ## 
                def account_country
                    return @account_country
                end
                ## 
                ## Sets the account_country property value. The account_country property
                ## @param value Value to set for the account_country property.
                ## @return a void
                ## 
                def account_country=(value)
                    @account_country = value
                end
                ## 
                ## Gets the account_name property value. The account_name property
                ## @return a string
                ## 
                def account_name
                    return @account_name
                end
                ## 
                ## Sets the account_name property value. The account_name property
                ## @param value Value to set for the account_name property.
                ## @return a void
                ## 
                def account_name=(value)
                    @account_name = value
                end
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
                ## Gets the amount_due property value. The amount_due property
                ## @return a integer
                ## 
                def amount_due
                    return @amount_due
                end
                ## 
                ## Sets the amount_due property value. The amount_due property
                ## @param value Value to set for the amount_due property.
                ## @return a void
                ## 
                def amount_due=(value)
                    @amount_due = value
                end
                ## 
                ## Gets the amount_overpaid property value. The amount_overpaid property
                ## @return a integer
                ## 
                def amount_overpaid
                    return @amount_overpaid
                end
                ## 
                ## Sets the amount_overpaid property value. The amount_overpaid property
                ## @param value Value to set for the amount_overpaid property.
                ## @return a void
                ## 
                def amount_overpaid=(value)
                    @amount_overpaid = value
                end
                ## 
                ## Gets the amount_paid property value. The amount_paid property
                ## @return a integer
                ## 
                def amount_paid
                    return @amount_paid
                end
                ## 
                ## Sets the amount_paid property value. The amount_paid property
                ## @param value Value to set for the amount_paid property.
                ## @return a void
                ## 
                def amount_paid=(value)
                    @amount_paid = value
                end
                ## 
                ## Gets the amount_remaining property value. The amount_remaining property
                ## @return a integer
                ## 
                def amount_remaining
                    return @amount_remaining
                end
                ## 
                ## Sets the amount_remaining property value. The amount_remaining property
                ## @param value Value to set for the amount_remaining property.
                ## @return a void
                ## 
                def amount_remaining=(value)
                    @amount_remaining = value
                end
                ## 
                ## Gets the amount_shipping property value. The amount_shipping property
                ## @return a integer
                ## 
                def amount_shipping
                    return @amount_shipping
                end
                ## 
                ## Sets the amount_shipping property value. The amount_shipping property
                ## @param value Value to set for the amount_shipping property.
                ## @return a void
                ## 
                def amount_shipping=(value)
                    @amount_shipping = value
                end
                ## 
                ## Gets the application property value. The application property
                ## @return a string
                ## 
                def application
                    return @application
                end
                ## 
                ## Sets the application property value. The application property
                ## @param value Value to set for the application property.
                ## @return a void
                ## 
                def application=(value)
                    @application = value
                end
                ## 
                ## Gets the attempt_count property value. The attempt_count property
                ## @return a integer
                ## 
                def attempt_count
                    return @attempt_count
                end
                ## 
                ## Sets the attempt_count property value. The attempt_count property
                ## @param value Value to set for the attempt_count property.
                ## @return a void
                ## 
                def attempt_count=(value)
                    @attempt_count = value
                end
                ## 
                ## Gets the attempted property value. The attempted property
                ## @return a boolean
                ## 
                def attempted
                    return @attempted
                end
                ## 
                ## Sets the attempted property value. The attempted property
                ## @param value Value to set for the attempted property.
                ## @return a void
                ## 
                def attempted=(value)
                    @attempted = value
                end
                ## 
                ## Gets the auto_advance property value. The auto_advance property
                ## @return a boolean
                ## 
                def auto_advance
                    return @auto_advance
                end
                ## 
                ## Sets the auto_advance property value. The auto_advance property
                ## @param value Value to set for the auto_advance property.
                ## @return a void
                ## 
                def auto_advance=(value)
                    @auto_advance = value
                end
                ## 
                ## Gets the automatic_tax property value. The automatic_tax property
                ## @return a automatic_tax
                ## 
                def automatic_tax
                    return @automatic_tax
                end
                ## 
                ## Sets the automatic_tax property value. The automatic_tax property
                ## @param value Value to set for the automatic_tax property.
                ## @return a void
                ## 
                def automatic_tax=(value)
                    @automatic_tax = value
                end
                ## 
                ## Gets the billing_reason property value. The billing_reason property
                ## @return a string
                ## 
                def billing_reason
                    return @billing_reason
                end
                ## 
                ## Sets the billing_reason property value. The billing_reason property
                ## @param value Value to set for the billing_reason property.
                ## @return a void
                ## 
                def billing_reason=(value)
                    @billing_reason = value
                end
                ## 
                ## Gets the collection_method property value. The collection_method property
                ## @return a string
                ## 
                def collection_method
                    return @collection_method
                end
                ## 
                ## Sets the collection_method property value. The collection_method property
                ## @param value Value to set for the collection_method property.
                ## @return a void
                ## 
                def collection_method=(value)
                    @collection_method = value
                end
                ## 
                ## Instantiates a new GetSubscriptionInvoicesSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Gets the created property value. The created property
                ## @return a integer
                ## 
                def created
                    return @created
                end
                ## 
                ## Sets the created property value. The created property
                ## @param value Value to set for the created property.
                ## @return a void
                ## 
                def created=(value)
                    @created = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_subscription_invoices_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetSubscriptionInvoicesSchemaData.new
                end
                ## 
                ## Gets the currency property value. The currency property
                ## @return a string
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The currency property
                ## @param value Value to set for the currency property.
                ## @return a void
                ## 
                def currency=(value)
                    @currency = value
                end
                ## 
                ## Gets the customer property value. The customer property
                ## @return a string
                ## 
                def customer
                    return @customer
                end
                ## 
                ## Sets the customer property value. The customer property
                ## @param value Value to set for the customer property.
                ## @return a void
                ## 
                def customer=(value)
                    @customer = value
                end
                ## 
                ## Gets the customer_address property value. The customer_address property
                ## @return a customer_address
                ## 
                def customer_address
                    return @customer_address
                end
                ## 
                ## Sets the customer_address property value. The customer_address property
                ## @param value Value to set for the customer_address property.
                ## @return a void
                ## 
                def customer_address=(value)
                    @customer_address = value
                end
                ## 
                ## Gets the customer_email property value. The customer_email property
                ## @return a string
                ## 
                def customer_email
                    return @customer_email
                end
                ## 
                ## Sets the customer_email property value. The customer_email property
                ## @param value Value to set for the customer_email property.
                ## @return a void
                ## 
                def customer_email=(value)
                    @customer_email = value
                end
                ## 
                ## Gets the customer_name property value. The customer_name property
                ## @return a string
                ## 
                def customer_name
                    return @customer_name
                end
                ## 
                ## Sets the customer_name property value. The customer_name property
                ## @param value Value to set for the customer_name property.
                ## @return a void
                ## 
                def customer_name=(value)
                    @customer_name = value
                end
                ## 
                ## Gets the customer_tax_exempt property value. The customer_tax_exempt property
                ## @return a string
                ## 
                def customer_tax_exempt
                    return @customer_tax_exempt
                end
                ## 
                ## Sets the customer_tax_exempt property value. The customer_tax_exempt property
                ## @param value Value to set for the customer_tax_exempt property.
                ## @return a void
                ## 
                def customer_tax_exempt=(value)
                    @customer_tax_exempt = value
                end
                ## 
                ## Gets the effective_at property value. The effective_at property
                ## @return a integer
                ## 
                def effective_at
                    return @effective_at
                end
                ## 
                ## Sets the effective_at property value. The effective_at property
                ## @param value Value to set for the effective_at property.
                ## @return a void
                ## 
                def effective_at=(value)
                    @effective_at = value
                end
                ## 
                ## Gets the ending_balance property value. The ending_balance property
                ## @return a integer
                ## 
                def ending_balance
                    return @ending_balance
                end
                ## 
                ## Sets the ending_balance property value. The ending_balance property
                ## @param value Value to set for the ending_balance property.
                ## @return a void
                ## 
                def ending_balance=(value)
                    @ending_balance = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "account_country" => lambda {|n| @account_country = n.get_string_value() },
                        "account_name" => lambda {|n| @account_name = n.get_string_value() },
                        "amount_due" => lambda {|n| @amount_due = n.get_number_value() },
                        "amount_overpaid" => lambda {|n| @amount_overpaid = n.get_number_value() },
                        "amount_paid" => lambda {|n| @amount_paid = n.get_number_value() },
                        "amount_remaining" => lambda {|n| @amount_remaining = n.get_number_value() },
                        "amount_shipping" => lambda {|n| @amount_shipping = n.get_number_value() },
                        "application" => lambda {|n| @application = n.get_string_value() },
                        "attempt_count" => lambda {|n| @attempt_count = n.get_number_value() },
                        "attempted" => lambda {|n| @attempted = n.get_boolean_value() },
                        "auto_advance" => lambda {|n| @auto_advance = n.get_boolean_value() },
                        "automatic_tax" => lambda {|n| @automatic_tax = n.get_object_value(lambda {|pn| Salable::SDK::Models::AutomaticTax.create_from_discriminator_value(pn) }) },
                        "billing_reason" => lambda {|n| @billing_reason = n.get_string_value() },
                        "collection_method" => lambda {|n| @collection_method = n.get_string_value() },
                        "created" => lambda {|n| @created = n.get_number_value() },
                        "currency" => lambda {|n| @currency = n.get_string_value() },
                        "customer" => lambda {|n| @customer = n.get_string_value() },
                        "customer_address" => lambda {|n| @customer_address = n.get_object_value(lambda {|pn| Salable::SDK::Models::CustomerAddress.create_from_discriminator_value(pn) }) },
                        "customer_email" => lambda {|n| @customer_email = n.get_string_value() },
                        "customer_name" => lambda {|n| @customer_name = n.get_string_value() },
                        "customer_tax_exempt" => lambda {|n| @customer_tax_exempt = n.get_string_value() },
                        "effective_at" => lambda {|n| @effective_at = n.get_number_value() },
                        "ending_balance" => lambda {|n| @ending_balance = n.get_number_value() },
                        "hosted_invoice_url" => lambda {|n| @hosted_invoice_url = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "invoice_pdf" => lambda {|n| @invoice_pdf = n.get_string_value() },
                        "issuer" => lambda {|n| @issuer = n.get_object_value(lambda {|pn| Salable::SDK::Models::Issuer.create_from_discriminator_value(pn) }) },
                        "lines" => lambda {|n| @lines = n.get_object_value(lambda {|pn| Salable::SDK::Models::Lines.create_from_discriminator_value(pn) }) },
                        "livemode" => lambda {|n| @livemode = n.get_boolean_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionInvoicesSchemaDataMetadata.create_from_discriminator_value(pn) }) },
                        "number" => lambda {|n| @number = n.get_string_value() },
                        "object" => lambda {|n| @object = n.get_string_value() },
                        "paid" => lambda {|n| @paid = n.get_boolean_value() },
                        "paid_out_of_band" => lambda {|n| @paid_out_of_band = n.get_boolean_value() },
                        "parent" => lambda {|n| @parent = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataParent.create_from_discriminator_value(pn) }) },
                        "payment_settings" => lambda {|n| @payment_settings = n.get_object_value(lambda {|pn| Salable::SDK::Models::PaymentSettings.create_from_discriminator_value(pn) }) },
                        "period_end" => lambda {|n| @period_end = n.get_number_value() },
                        "period_start" => lambda {|n| @period_start = n.get_number_value() },
                        "post_payment_credit_notes_amount" => lambda {|n| @post_payment_credit_notes_amount = n.get_number_value() },
                        "pre_payment_credit_notes_amount" => lambda {|n| @pre_payment_credit_notes_amount = n.get_number_value() },
                        "starting_balance" => lambda {|n| @starting_balance = n.get_number_value() },
                        "status" => lambda {|n| @status = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionInvoicesSchemaDataStatus.create_from_discriminator_value(pn) }) },
                        "status_transitions" => lambda {|n| @status_transitions = n.get_object_value(lambda {|pn| Salable::SDK::Models::StatusTransitions.create_from_discriminator_value(pn) }) },
                        "subscription" => lambda {|n| @subscription = n.get_string_value() },
                        "subscription_details" => lambda {|n| @subscription_details = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataSubscriptionDetails.create_from_discriminator_value(pn) }) },
                        "subtotal" => lambda {|n| @subtotal = n.get_number_value() },
                        "subtotal_excluding_tax" => lambda {|n| @subtotal_excluding_tax = n.get_number_value() },
                        "total" => lambda {|n| @total = n.get_number_value() },
                        "total_excluding_tax" => lambda {|n| @total_excluding_tax = n.get_number_value() },
                        "webhooks_delivered_at" => lambda {|n| @webhooks_delivered_at = n.get_number_value() },
                    }
                end
                ## 
                ## Gets the hosted_invoice_url property value. The hosted_invoice_url property
                ## @return a string
                ## 
                def hosted_invoice_url
                    return @hosted_invoice_url
                end
                ## 
                ## Sets the hosted_invoice_url property value. The hosted_invoice_url property
                ## @param value Value to set for the hosted_invoice_url property.
                ## @return a void
                ## 
                def hosted_invoice_url=(value)
                    @hosted_invoice_url = value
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
                ## Gets the invoice_pdf property value. The invoice_pdf property
                ## @return a string
                ## 
                def invoice_pdf
                    return @invoice_pdf
                end
                ## 
                ## Sets the invoice_pdf property value. The invoice_pdf property
                ## @param value Value to set for the invoice_pdf property.
                ## @return a void
                ## 
                def invoice_pdf=(value)
                    @invoice_pdf = value
                end
                ## 
                ## Gets the issuer property value. The issuer property
                ## @return a issuer
                ## 
                def issuer
                    return @issuer
                end
                ## 
                ## Sets the issuer property value. The issuer property
                ## @param value Value to set for the issuer property.
                ## @return a void
                ## 
                def issuer=(value)
                    @issuer = value
                end
                ## 
                ## Gets the lines property value. The lines property
                ## @return a lines
                ## 
                def lines
                    return @lines
                end
                ## 
                ## Sets the lines property value. The lines property
                ## @param value Value to set for the lines property.
                ## @return a void
                ## 
                def lines=(value)
                    @lines = value
                end
                ## 
                ## Gets the livemode property value. The livemode property
                ## @return a boolean
                ## 
                def livemode
                    return @livemode
                end
                ## 
                ## Sets the livemode property value. The livemode property
                ## @param value Value to set for the livemode property.
                ## @return a void
                ## 
                def livemode=(value)
                    @livemode = value
                end
                ## 
                ## Gets the metadata property value. The metadata property
                ## @return a get_subscription_invoices_schema_data_metadata
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. The metadata property
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the number property value. The number property
                ## @return a string
                ## 
                def number
                    return @number
                end
                ## 
                ## Sets the number property value. The number property
                ## @param value Value to set for the number property.
                ## @return a void
                ## 
                def number=(value)
                    @number = value
                end
                ## 
                ## Gets the object property value. The object property
                ## @return a string
                ## 
                def object
                    return @object
                end
                ## 
                ## Sets the object property value. The object property
                ## @param value Value to set for the object property.
                ## @return a void
                ## 
                def object=(value)
                    @object = value
                end
                ## 
                ## Gets the paid property value. The paid property
                ## @return a boolean
                ## 
                def paid
                    return @paid
                end
                ## 
                ## Sets the paid property value. The paid property
                ## @param value Value to set for the paid property.
                ## @return a void
                ## 
                def paid=(value)
                    @paid = value
                end
                ## 
                ## Gets the paid_out_of_band property value. The paid_out_of_band property
                ## @return a boolean
                ## 
                def paid_out_of_band
                    return @paid_out_of_band
                end
                ## 
                ## Sets the paid_out_of_band property value. The paid_out_of_band property
                ## @param value Value to set for the paid_out_of_band property.
                ## @return a void
                ## 
                def paid_out_of_band=(value)
                    @paid_out_of_band = value
                end
                ## 
                ## Gets the parent property value. The parent property
                ## @return a data_parent
                ## 
                def parent
                    return @parent
                end
                ## 
                ## Sets the parent property value. The parent property
                ## @param value Value to set for the parent property.
                ## @return a void
                ## 
                def parent=(value)
                    @parent = value
                end
                ## 
                ## Gets the payment_settings property value. The payment_settings property
                ## @return a payment_settings
                ## 
                def payment_settings
                    return @payment_settings
                end
                ## 
                ## Sets the payment_settings property value. The payment_settings property
                ## @param value Value to set for the payment_settings property.
                ## @return a void
                ## 
                def payment_settings=(value)
                    @payment_settings = value
                end
                ## 
                ## Gets the period_end property value. The period_end property
                ## @return a integer
                ## 
                def period_end
                    return @period_end
                end
                ## 
                ## Sets the period_end property value. The period_end property
                ## @param value Value to set for the period_end property.
                ## @return a void
                ## 
                def period_end=(value)
                    @period_end = value
                end
                ## 
                ## Gets the period_start property value. The period_start property
                ## @return a integer
                ## 
                def period_start
                    return @period_start
                end
                ## 
                ## Sets the period_start property value. The period_start property
                ## @param value Value to set for the period_start property.
                ## @return a void
                ## 
                def period_start=(value)
                    @period_start = value
                end
                ## 
                ## Gets the post_payment_credit_notes_amount property value. The post_payment_credit_notes_amount property
                ## @return a integer
                ## 
                def post_payment_credit_notes_amount
                    return @post_payment_credit_notes_amount
                end
                ## 
                ## Sets the post_payment_credit_notes_amount property value. The post_payment_credit_notes_amount property
                ## @param value Value to set for the post_payment_credit_notes_amount property.
                ## @return a void
                ## 
                def post_payment_credit_notes_amount=(value)
                    @post_payment_credit_notes_amount = value
                end
                ## 
                ## Gets the pre_payment_credit_notes_amount property value. The pre_payment_credit_notes_amount property
                ## @return a integer
                ## 
                def pre_payment_credit_notes_amount
                    return @pre_payment_credit_notes_amount
                end
                ## 
                ## Sets the pre_payment_credit_notes_amount property value. The pre_payment_credit_notes_amount property
                ## @param value Value to set for the pre_payment_credit_notes_amount property.
                ## @return a void
                ## 
                def pre_payment_credit_notes_amount=(value)
                    @pre_payment_credit_notes_amount = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("account_country", @account_country)
                    writer.write_string_value("account_name", @account_name)
                    writer.write_number_value("amount_due", @amount_due)
                    writer.write_number_value("amount_overpaid", @amount_overpaid)
                    writer.write_number_value("amount_paid", @amount_paid)
                    writer.write_number_value("amount_remaining", @amount_remaining)
                    writer.write_number_value("amount_shipping", @amount_shipping)
                    writer.write_string_value("application", @application)
                    writer.write_number_value("attempt_count", @attempt_count)
                    writer.write_boolean_value("attempted", @attempted)
                    writer.write_boolean_value("auto_advance", @auto_advance)
                    writer.write_object_value("automatic_tax", @automatic_tax)
                    writer.write_string_value("billing_reason", @billing_reason)
                    writer.write_string_value("collection_method", @collection_method)
                    writer.write_number_value("created", @created)
                    writer.write_string_value("currency", @currency)
                    writer.write_string_value("customer", @customer)
                    writer.write_object_value("customer_address", @customer_address)
                    writer.write_string_value("customer_email", @customer_email)
                    writer.write_string_value("customer_name", @customer_name)
                    writer.write_string_value("customer_tax_exempt", @customer_tax_exempt)
                    writer.write_number_value("effective_at", @effective_at)
                    writer.write_number_value("ending_balance", @ending_balance)
                    writer.write_string_value("hosted_invoice_url", @hosted_invoice_url)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("invoice_pdf", @invoice_pdf)
                    writer.write_object_value("issuer", @issuer)
                    writer.write_object_value("lines", @lines)
                    writer.write_boolean_value("livemode", @livemode)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("number", @number)
                    writer.write_string_value("object", @object)
                    writer.write_boolean_value("paid", @paid)
                    writer.write_boolean_value("paid_out_of_band", @paid_out_of_band)
                    writer.write_object_value("parent", @parent)
                    writer.write_object_value("payment_settings", @payment_settings)
                    writer.write_number_value("period_end", @period_end)
                    writer.write_number_value("period_start", @period_start)
                    writer.write_number_value("post_payment_credit_notes_amount", @post_payment_credit_notes_amount)
                    writer.write_number_value("pre_payment_credit_notes_amount", @pre_payment_credit_notes_amount)
                    writer.write_number_value("starting_balance", @starting_balance)
                    writer.write_object_value("status", @status)
                    writer.write_object_value("status_transitions", @status_transitions)
                    writer.write_string_value("subscription", @subscription)
                    writer.write_object_value("subscription_details", @subscription_details)
                    writer.write_number_value("subtotal", @subtotal)
                    writer.write_number_value("subtotal_excluding_tax", @subtotal_excluding_tax)
                    writer.write_number_value("total", @total)
                    writer.write_number_value("total_excluding_tax", @total_excluding_tax)
                    writer.write_number_value("webhooks_delivered_at", @webhooks_delivered_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the starting_balance property value. The starting_balance property
                ## @return a integer
                ## 
                def starting_balance
                    return @starting_balance
                end
                ## 
                ## Sets the starting_balance property value. The starting_balance property
                ## @param value Value to set for the starting_balance property.
                ## @return a void
                ## 
                def starting_balance=(value)
                    @starting_balance = value
                end
                ## 
                ## Gets the status property value. The status property
                ## @return a get_subscription_invoices_schema_data_status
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
                ## Gets the status_transitions property value. The status_transitions property
                ## @return a status_transitions
                ## 
                def status_transitions
                    return @status_transitions
                end
                ## 
                ## Sets the status_transitions property value. The status_transitions property
                ## @param value Value to set for the status_transitions property.
                ## @return a void
                ## 
                def status_transitions=(value)
                    @status_transitions = value
                end
                ## 
                ## Gets the subscription property value. The subscription property
                ## @return a string
                ## 
                def subscription
                    return @subscription
                end
                ## 
                ## Sets the subscription property value. The subscription property
                ## @param value Value to set for the subscription property.
                ## @return a void
                ## 
                def subscription=(value)
                    @subscription = value
                end
                ## 
                ## Gets the subscription_details property value. The subscription_details property
                ## @return a data_subscription_details
                ## 
                def subscription_details
                    return @subscription_details
                end
                ## 
                ## Sets the subscription_details property value. The subscription_details property
                ## @param value Value to set for the subscription_details property.
                ## @return a void
                ## 
                def subscription_details=(value)
                    @subscription_details = value
                end
                ## 
                ## Gets the subtotal property value. The subtotal property
                ## @return a integer
                ## 
                def subtotal
                    return @subtotal
                end
                ## 
                ## Sets the subtotal property value. The subtotal property
                ## @param value Value to set for the subtotal property.
                ## @return a void
                ## 
                def subtotal=(value)
                    @subtotal = value
                end
                ## 
                ## Gets the subtotal_excluding_tax property value. The subtotal_excluding_tax property
                ## @return a integer
                ## 
                def subtotal_excluding_tax
                    return @subtotal_excluding_tax
                end
                ## 
                ## Sets the subtotal_excluding_tax property value. The subtotal_excluding_tax property
                ## @param value Value to set for the subtotal_excluding_tax property.
                ## @return a void
                ## 
                def subtotal_excluding_tax=(value)
                    @subtotal_excluding_tax = value
                end
                ## 
                ## Gets the total property value. The total property
                ## @return a integer
                ## 
                def total
                    return @total
                end
                ## 
                ## Sets the total property value. The total property
                ## @param value Value to set for the total property.
                ## @return a void
                ## 
                def total=(value)
                    @total = value
                end
                ## 
                ## Gets the total_excluding_tax property value. The total_excluding_tax property
                ## @return a integer
                ## 
                def total_excluding_tax
                    return @total_excluding_tax
                end
                ## 
                ## Sets the total_excluding_tax property value. The total_excluding_tax property
                ## @param value Value to set for the total_excluding_tax property.
                ## @return a void
                ## 
                def total_excluding_tax=(value)
                    @total_excluding_tax = value
                end
                ## 
                ## Gets the webhooks_delivered_at property value. The webhooks_delivered_at property
                ## @return a integer
                ## 
                def webhooks_delivered_at
                    return @webhooks_delivered_at
                end
                ## 
                ## Sets the webhooks_delivered_at property value. The webhooks_delivered_at property
                ## @param value Value to set for the webhooks_delivered_at property.
                ## @return a void
                ## 
                def webhooks_delivered_at=(value)
                    @webhooks_delivered_at = value
                end
            end
        end
    end
end

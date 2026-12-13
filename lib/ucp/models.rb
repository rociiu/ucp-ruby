# frozen_string_literal: true

# Generated from schemas/openapi.json (UCP 2026-08-25). Do not edit.
module UCP
  module Models
    # #/components/schemas/A2aMessage
    class A2aMessage < UCP::Value
    end
    # #/components/schemas/A2aMessageMessage
    class A2aMessageMessage < UCP::Model
      def context_id
        read("contextId", nil, false)
      end
      def kind
        read("kind", nil, false)
      end
      def message_id
        read("messageId", nil, false)
      end
      def parts
        read("parts", Part, true)
      end
      def role
        read("role", nil, false)
      end
      FIELDS = {"context_id" => "contextId", "kind" => "kind", "message_id" => "messageId", "parts" => "parts", "role" => "role"}.freeze
    end
    # #/components/schemas/A2aMessageRequest
    class A2aMessageRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def field_method
        read("method", nil, false)
      end
      def params
        read("params", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "field_method" => "method", "params" => "params"}.freeze
    end
    # #/components/schemas/A2aMessageResponse
    class A2aMessageResponse < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def result
        read("result", A2aMessageMessage, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "result" => "result"}.freeze
    end
    # #/components/schemas/Actions
    class Actions < UCP::Model
      def dev_ucp_common_payment_device_data_collection
        read("dev.ucp.common.payment.device_data_collection", nil, true)
      end
      def dev_ucp_common_payment_three_ds_challenge
        read("dev.ucp.common.payment.three_ds_challenge", nil, true)
      end
      FIELDS = {"dev_ucp_common_payment_device_data_collection" => "dev.ucp.common.payment.device_data_collection", "dev_ucp_common_payment_three_ds_challenge" => "dev.ucp.common.payment.three_ds_challenge"}.freeze
    end
    # #/components/schemas/Adjustment
    class Adjustment < UCP::Model
      def description
        read("description", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def line_items
        read("line_items", nil, true)
      end
      def occurred_at
        read("occurred_at", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def totals
        read("totals", Total, true)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"description" => "description", "id" => "id", "line_items" => "line_items", "occurred_at" => "occurred_at", "status" => "status", "totals" => "totals", "type" => "type"}.freeze
    end
    # #/components/schemas/AgentCard
    class AgentCard < UCP::Model
      def extensions
        read("extensions", Extension, true)
      end
      FIELDS = {"extensions" => "extensions"}.freeze
    end
    # #/components/schemas/Allocation
    class Allocation < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def path
        read("path", nil, false)
      end
      FIELDS = {"amount" => "amount", "path" => "path"}.freeze
    end
    # #/components/schemas/Amenity
    class Amenity < UCP::Model
      def description
        read("description", nil, false)
      end
      FIELDS = {"description" => "description"}.freeze
    end
    # #/components/schemas/AmenityType
    class AmenityType < UCP::Value
    end
    # #/components/schemas/Amount
    class Amount < UCP::Value
    end
    # #/components/schemas/Ap2WithCheckoutMandate
    class Ap2WithCheckoutMandate < UCP::Model
      def checkout_mandate
        read("checkout_mandate", nil, false)
      end
      FIELDS = {"checkout_mandate" => "checkout_mandate"}.freeze
    end
    # #/components/schemas/Ap2WithCheckoutMandateCompleteRequest
    class Ap2WithCheckoutMandateCompleteRequest < UCP::Model
      def checkout_mandate
        read("checkout_mandate", nil, false)
      end
      FIELDS = {"checkout_mandate" => "checkout_mandate"}.freeze
    end
    # #/components/schemas/Ap2WithMerchantAuthorization
    class Ap2WithMerchantAuthorization < UCP::Model
      def merchant_authorization
        read("merchant_authorization", nil, false)
      end
      FIELDS = {"merchant_authorization" => "merchant_authorization"}.freeze
    end
    # #/components/schemas/AppliedDiscount
    class AppliedDiscount < UCP::Model
      def allocations
        read("allocations", Allocation, true)
      end
      def amount
        read("amount", nil, false)
      end
      def automatic
        read("automatic", nil, false)
      end
      def code
        read("code", nil, false)
      end
      def eligibility
        read("eligibility", nil, false)
      end
      def field_method
        read("method", nil, false)
      end
      def priority
        read("priority", nil, false)
      end
      def provisional
        read("provisional", nil, false)
      end
      def title
        read("title", nil, false)
      end
      FIELDS = {"allocations" => "allocations", "amount" => "amount", "automatic" => "automatic", "code" => "code", "eligibility" => "eligibility", "field_method" => "method", "priority" => "priority", "provisional" => "provisional", "title" => "title"}.freeze
    end
    # #/components/schemas/Arguments
    class Arguments < UCP::Model
      def meta
        read("meta", Meta, false)
      end
      FIELDS = {"meta" => "meta"}.freeze
    end
    # #/components/schemas/AskRequest
    class AskRequest < UCP::Model
      def context
        read("context", Context, false)
      end
      def conversation
        read("conversation", Conversation, false)
      end
      def ids
        read("ids", nil, true)
      end
      def query
        read("query", nil, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"context" => "context", "conversation" => "conversation", "ids" => "ids", "query" => "query", "signals" => "signals"}.freeze
    end
    # #/components/schemas/AskResponse
    class AskResponse < UCP::Model
      def answer
        read("answer", nil, false)
      end
      def conversation
        read("conversation", Conversation, false)
      end
      def links
        read("links", Link, true)
      end
      def messages
        read("messages", Message, true)
      end
      def ucp
        read("ucp", ResponseAskSchema, false)
      end
      FIELDS = {"answer" => "answer", "conversation" => "conversation", "links" => "links", "messages" => "messages", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/Attribution
    class Attribution < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/Availability
    class Availability < UCP::Model
      def available
        read("available", nil, false)
      end
      def status
        read("status", nil, false)
      end
      FIELDS = {"available" => "available", "status" => "status"}.freeze
    end
    # #/components/schemas/AvailablePaymentInstrument
    class AvailablePaymentInstrument < UCP::Model
      def constraints
        read("constraints", ConstraintExpression, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"constraints" => "constraints", "type" => "type"}.freeze
    end
    # #/components/schemas/Binding
    class Binding < UCP::Model
      def id
        read("id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"id" => "id", "type" => "type"}.freeze
    end
    # #/components/schemas/BusinessFulfillmentConfig
    class BusinessFulfillmentConfig < UCP::Model
      def method_combinations
        read("method_combinations", nil, true)
      end
      def multi_destination
        read("multi_destination", nil, true)
      end
      FIELDS = {"method_combinations" => "method_combinations", "multi_destination" => "multi_destination"}.freeze
    end
    # #/components/schemas/BusinessSplitPaymentsConfig
    class BusinessSplitPaymentsConfig < UCP::Model
      def allowed_combinations
        read("allowed_combinations", nil, true)
      end
      FIELDS = {"allowed_combinations" => "allowed_combinations"}.freeze
    end
    # #/components/schemas/Buyer
    class Buyer < UCP::Model
      def consent
        read("consent", Consent, false)
      end
      def email
        read("email", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      FIELDS = {"consent" => "consent", "email" => "email", "first_name" => "first_name", "last_name" => "last_name", "phone_number" => "phone_number"}.freeze
    end
    # #/components/schemas/BuyerCompleteRequest
    class BuyerCompleteRequest < UCP::Model
      def consent
        read("consent", ConsentCompleteRequest, false)
      end
      def email
        read("email", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      FIELDS = {"consent" => "consent", "email" => "email", "first_name" => "first_name", "last_name" => "last_name", "phone_number" => "phone_number"}.freeze
    end
    # #/components/schemas/BuyerCreateRequest
    class BuyerCreateRequest < UCP::Model
      def consent
        read("consent", ConsentCreateRequest, false)
      end
      def email
        read("email", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      FIELDS = {"consent" => "consent", "email" => "email", "first_name" => "first_name", "last_name" => "last_name", "phone_number" => "phone_number"}.freeze
    end
    # #/components/schemas/BuyerUpdateRequest
    class BuyerUpdateRequest < UCP::Model
      def consent
        read("consent", ConsentUpdateRequest, false)
      end
      def email
        read("email", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      FIELDS = {"consent" => "consent", "email" => "email", "first_name" => "first_name", "last_name" => "last_name", "phone_number" => "phone_number"}.freeze
    end
    # #/components/schemas/CapabilityBase
    class CapabilityBase < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/CapabilityBusinessSchema
    class CapabilityBusinessSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/CapabilityPlatformSchema
    class CapabilityPlatformSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/CapabilityResponseSchema
    class CapabilityResponseSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/CardCredential
    class CardCredential < UCP::Model
      def card_number_type
        read("card_number_type", nil, false)
      end
      def cryptogram
        read("cryptogram", nil, false)
      end
      def cvc
        read("cvc", nil, false)
      end
      def eci_value
        read("eci_value", nil, false)
      end
      def expiry_month
        read("expiry_month", nil, false)
      end
      def expiry_year
        read("expiry_year", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def number
        read("number", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"card_number_type" => "card_number_type", "cryptogram" => "cryptogram", "cvc" => "cvc", "eci_value" => "eci_value", "expiry_month" => "expiry_month", "expiry_year" => "expiry_year", "name" => "name", "number" => "number", "type" => "type"}.freeze
    end
    # #/components/schemas/CardPaymentInstrument
    class CardPaymentInstrument < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def billing_address
        read("billing_address", PostalAddress, false)
      end
      def credential
        read("credential", PaymentCredential, false)
      end
      def field_display
        read("display", nil, false)
      end
      def handler_id
        read("handler_id", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def network
        read("network", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"amount" => "amount", "billing_address" => "billing_address", "credential" => "credential", "field_display" => "display", "handler_id" => "handler_id", "id" => "id", "network" => "network", "type" => "type"}.freeze
    end
    # #/components/schemas/Cart
    class Cart < UCP::Model
      def actions
        read("actions", Actions, false)
      end
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", Buyer, false)
      end
      def context
        read("context", Context, false)
      end
      def continue_url
        read("continue_url", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      def discounts
        read("discounts", DiscountsObject, false)
      end
      def expires_at
        read("expires_at", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def line_items
        read("line_items", LineItem, true)
      end
      def links
        read("links", Link, true)
      end
      def loyalty
        read("loyalty", Loyalty, false)
      end
      def messages
        read("messages", Message, true)
      end
      def policies
        read("policies", Policy, true)
      end
      def signals
        read("signals", Signals, false)
      end
      def totals
        read("totals", nil, false)
      end
      def ucp
        read("ucp", ResponseCartSchema, false)
      end
      FIELDS = {"actions" => "actions", "attribution" => "attribution", "buyer" => "buyer", "context" => "context", "continue_url" => "continue_url", "currency" => "currency", "discounts" => "discounts", "expires_at" => "expires_at", "id" => "id", "line_items" => "line_items", "links" => "links", "loyalty" => "loyalty", "messages" => "messages", "policies" => "policies", "signals" => "signals", "totals" => "totals", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/CartCreateRequest
    class CartCreateRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", BuyerCreateRequest, false)
      end
      def context
        read("context", Context, false)
      end
      def discounts
        read("discounts", DiscountsObjectCreateRequest, false)
      end
      def line_items
        read("line_items", LineItemCreateRequest, true)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "buyer" => "buyer", "context" => "context", "discounts" => "discounts", "line_items" => "line_items", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CartUpdateRequest
    class CartUpdateRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", BuyerUpdateRequest, false)
      end
      def context
        read("context", Context, false)
      end
      def discounts
        read("discounts", DiscountsObjectUpdateRequest, false)
      end
      def line_items
        read("line_items", LineItemUpdateRequest, true)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "buyer" => "buyer", "context" => "context", "discounts" => "discounts", "line_items" => "line_items", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CatalogFulfillment
    class CatalogFulfillment < UCP::Model
      def field_methods
        read("methods", CatalogFulfillmentMethod, true)
      end
      FIELDS = {"field_methods" => "methods"}.freeze
    end
    # #/components/schemas/CatalogFulfillmentMethod
    class CatalogFulfillmentMethod < UCP::Model
      def availability
        read("availability", Availability, false)
      end
      def description
        read("description", Description, false)
      end
      def location
        read("location", nil, false)
      end
      def options
        read("options", FulfillmentOptionBase, true)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"availability" => "availability", "description" => "description", "location" => "location", "options" => "options", "type" => "type"}.freeze
    end
    # #/components/schemas/CatalogGetProductRequest
    class CatalogGetProductRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def context
        read("context", Context, false)
      end
      def filters
        read("filters", FulfillmentSearchFilters, false)
      end
      def id
        read("id", nil, false)
      end
      def preferences
        read("preferences", nil, true)
      end
      def selected
        read("selected", SelectedOption, true)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "context" => "context", "filters" => "filters", "id" => "id", "preferences" => "preferences", "selected" => "selected", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CatalogGetProductResponse
    class CatalogGetProductResponse < UCP::Model
      def actions
        read("actions", Actions, false)
      end
      def loyalty
        read("loyalty", Loyalty, false)
      end
      def messages
        read("messages", Message, true)
      end
      def policies
        read("policies", Policy, true)
      end
      def product
        read("product", FulfillmentDetailProduct, false)
      end
      def ucp
        read("ucp", ResponseCatalogSchema, false)
      end
      FIELDS = {"actions" => "actions", "loyalty" => "loyalty", "messages" => "messages", "policies" => "policies", "product" => "product", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/CatalogLookupRequest
    class CatalogLookupRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def context
        read("context", Context, false)
      end
      def filters
        read("filters", FulfillmentSearchFilters, false)
      end
      def ids
        read("ids", nil, true)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "context" => "context", "filters" => "filters", "ids" => "ids", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CatalogLookupResponse
    class CatalogLookupResponse < UCP::Model
      def actions
        read("actions", Actions, false)
      end
      def loyalty
        read("loyalty", Loyalty, false)
      end
      def messages
        read("messages", Message, true)
      end
      def policies
        read("policies", Policy, true)
      end
      def products
        read("products", FulfillmentLookupProduct, true)
      end
      def ucp
        read("ucp", ResponseCatalogSchema, false)
      end
      FIELDS = {"actions" => "actions", "loyalty" => "loyalty", "messages" => "messages", "policies" => "policies", "products" => "products", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/CatalogSearchRequest
    class CatalogSearchRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def context
        read("context", Context, false)
      end
      def filters
        read("filters", FulfillmentSearchFilters, false)
      end
      def pagination
        read("pagination", PaginationRequest, false)
      end
      def query
        read("query", nil, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "context" => "context", "filters" => "filters", "pagination" => "pagination", "query" => "query", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CatalogSearchResponse
    class CatalogSearchResponse < UCP::Model
      def actions
        read("actions", Actions, false)
      end
      def loyalty
        read("loyalty", Loyalty, false)
      end
      def messages
        read("messages", Message, true)
      end
      def pagination
        read("pagination", PaginationResponse, false)
      end
      def policies
        read("policies", Policy, true)
      end
      def products
        read("products", FulfillmentProduct, true)
      end
      def ucp
        read("ucp", ResponseCatalogSchema, false)
      end
      FIELDS = {"actions" => "actions", "loyalty" => "loyalty", "messages" => "messages", "pagination" => "pagination", "policies" => "policies", "products" => "products", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/Category
    class Category < UCP::Model
      def taxonomy
        read("taxonomy", nil, false)
      end
      def field_value
        read("value", nil, false)
      end
      FIELDS = {"taxonomy" => "taxonomy", "field_value" => "value"}.freeze
    end
    # #/components/schemas/Checkout
    class Checkout < UCP::Model
      def actions
        read("actions", Actions, false)
      end
      def ap2
        read("ap2", nil, false)
      end
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", Buyer, false)
      end
      def cart_id
        read("cart_id", nil, false)
      end
      def context
        read("context", Context, false)
      end
      def continue_url
        read("continue_url", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      def discounts
        read("discounts", DiscountsObject, false)
      end
      def expires_at
        read("expires_at", nil, false)
      end
      def fulfillment
        read("fulfillment", Fulfillment, false)
      end
      def id
        read("id", nil, false)
      end
      def line_items
        read("line_items", LineItem, true)
      end
      def links
        read("links", Link, true)
      end
      def loyalty
        read("loyalty", Loyalty, false)
      end
      def messages
        read("messages", Message, true)
      end
      def order
        read("order", OrderConfirmation, false)
      end
      def payment
        read("payment", Payment, false)
      end
      def policies
        read("policies", Policy, true)
      end
      def signals
        read("signals", Signals, false)
      end
      def status
        read("status", nil, false)
      end
      def totals
        read("totals", nil, false)
      end
      def ucp
        read("ucp", ResponseCheckoutSchema, false)
      end
      FIELDS = {"actions" => "actions", "ap2" => "ap2", "attribution" => "attribution", "buyer" => "buyer", "cart_id" => "cart_id", "context" => "context", "continue_url" => "continue_url", "currency" => "currency", "discounts" => "discounts", "expires_at" => "expires_at", "fulfillment" => "fulfillment", "id" => "id", "line_items" => "line_items", "links" => "links", "loyalty" => "loyalty", "messages" => "messages", "order" => "order", "payment" => "payment", "policies" => "policies", "signals" => "signals", "status" => "status", "totals" => "totals", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/CheckoutCompleteRequest
    class CheckoutCompleteRequest < UCP::Model
      def ap2
        read("ap2", nil, false)
      end
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", BuyerCompleteRequest, false)
      end
      def cart_id
        read("cart_id", nil, false)
      end
      def payment
        read("payment", PaymentCompleteRequest, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"ap2" => "ap2", "attribution" => "attribution", "buyer" => "buyer", "cart_id" => "cart_id", "payment" => "payment", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CheckoutCreateRequest
    class CheckoutCreateRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", BuyerCreateRequest, false)
      end
      def cart_id
        read("cart_id", nil, false)
      end
      def context
        read("context", Context, false)
      end
      def discounts
        read("discounts", DiscountsObjectCreateRequest, false)
      end
      def fulfillment
        read("fulfillment", FulfillmentCreateRequest, false)
      end
      def line_items
        read("line_items", LineItemCreateRequest, true)
      end
      def payment
        read("payment", PaymentCreateRequest, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "buyer" => "buyer", "cart_id" => "cart_id", "context" => "context", "discounts" => "discounts", "fulfillment" => "fulfillment", "line_items" => "line_items", "payment" => "payment", "signals" => "signals"}.freeze
    end
    # #/components/schemas/CheckoutMandate
    class CheckoutMandate < UCP::Value
    end
    # #/components/schemas/CheckoutUpdateRequest
    class CheckoutUpdateRequest < UCP::Model
      def attribution
        read("attribution", Attribution, false)
      end
      def buyer
        read("buyer", BuyerUpdateRequest, false)
      end
      def context
        read("context", Context, false)
      end
      def discounts
        read("discounts", DiscountsObjectUpdateRequest, false)
      end
      def fulfillment
        read("fulfillment", FulfillmentUpdateRequest, false)
      end
      def line_items
        read("line_items", LineItemUpdateRequest, true)
      end
      def payment
        read("payment", PaymentUpdateRequest, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"attribution" => "attribution", "buyer" => "buyer", "context" => "context", "discounts" => "discounts", "fulfillment" => "fulfillment", "line_items" => "line_items", "payment" => "payment", "signals" => "signals"}.freeze
    end
    # #/components/schemas/Consent
    class Consent < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/ConsentCompleteRequest
    class ConsentCompleteRequest < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/ConsentCreateRequest
    class ConsentCreateRequest < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/ConsentPurpose
    class ConsentPurpose < UCP::Model
      def description
        read("description", nil, false)
      end
      def granted
        read("granted", nil, false)
      end
      def links
        read("links", Link, true)
      end
      def segments
        read("segments", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"description" => "description", "granted" => "granted", "links" => "links", "segments" => "segments", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentPurposeCompleteRequest
    class ConsentPurposeCompleteRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def segments
        read("segments", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "segments" => "segments", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentPurposeCreateRequest
    class ConsentPurposeCreateRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def segments
        read("segments", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "segments" => "segments", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentPurposeUpdateRequest
    class ConsentPurposeUpdateRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def segments
        read("segments", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "segments" => "segments", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentSegment
    class ConsentSegment < UCP::Model
      def description
        read("description", nil, false)
      end
      def granted
        read("granted", nil, false)
      end
      def links
        read("links", Link, true)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"description" => "description", "granted" => "granted", "links" => "links", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentSegmentCompleteRequest
    class ConsentSegmentCompleteRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentSegmentCreateRequest
    class ConsentSegmentCreateRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentSegmentUpdateRequest
    class ConsentSegmentUpdateRequest < UCP::Model
      def granted
        read("granted", nil, false)
      end
      def source
        read("source", nil, false)
      end
      FIELDS = {"granted" => "granted", "source" => "source"}.freeze
    end
    # #/components/schemas/ConsentUpdateRequest
    class ConsentUpdateRequest < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/ConstraintExpression
    class ConstraintExpression < UCP::Model
      def any_of
        read("anyOf", ConstraintExpression, true)
      end
      def properties
        read("properties", nil, false)
      end
      def required
        read("required", nil, true)
      end
      FIELDS = {"any_of" => "anyOf", "properties" => "properties", "required" => "required"}.freeze
    end
    # #/components/schemas/ConstraintTarget
    class ConstraintTarget < UCP::Model
      def brand
        read("brand", nil, false)
      end
      FIELDS = {"brand" => "brand"}.freeze
    end
    # #/components/schemas/ContentPart
    class ContentPart < UCP::Model
      def text
        read("text", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"text" => "text", "type" => "type"}.freeze
    end
    # #/components/schemas/Context
    class Context < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      def eligibility
        read("eligibility", nil, true)
      end
      def intent
        read("intent", nil, false)
      end
      def language
        read("language", nil, false)
      end
      def location
        read("location", nil, false)
      end
      def payment
        read("payment", nil, true)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_region" => "address_region", "currency" => "currency", "eligibility" => "eligibility", "intent" => "intent", "language" => "language", "location" => "location", "payment" => "payment", "postal_code" => "postal_code"}.freeze
    end
    # #/components/schemas/Conversation
    class Conversation < UCP::Model
      def expires_at
        read("expires_at", nil, false)
      end
      def id
        read("id", nil, false)
      end
      FIELDS = {"expires_at" => "expires_at", "id" => "id"}.freeze
    end
    # #/components/schemas/DailyHour
    class DailyHour < UCP::Model
      def closes
        read("closes", nil, false)
      end
      def day
        read("day", nil, false)
      end
      def opens
        read("opens", nil, false)
      end
      FIELDS = {"closes" => "closes", "day" => "day", "opens" => "opens"}.freeze
    end
    # #/components/schemas/Description
    class Description < UCP::Model
      def html
        read("html", nil, false)
      end
      def markdown
        read("markdown", nil, false)
      end
      def plain
        read("plain", nil, false)
      end
      FIELDS = {"html" => "html", "markdown" => "markdown", "plain" => "plain"}.freeze
    end
    # #/components/schemas/DetailOptionValue
    class DetailOptionValue < UCP::Model
      def available
        read("available", nil, false)
      end
      def exists
        read("exists", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def label
        read("label", nil, false)
      end
      FIELDS = {"available" => "available", "exists" => "exists", "id" => "id", "label" => "label"}.freeze
    end
    # #/components/schemas/DetailProduct
    class DetailProduct < UCP::Model
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price_range
        read("list_price_range", PriceRange, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", nil, true)
      end
      def price_range
        read("price_range", PriceRange, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def selected
        read("selected", SelectedOption, true)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def variants
        read("variants", Variant, true)
      end
      FIELDS = {"categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price_range" => "list_price_range", "media" => "media", "metadata" => "metadata", "options" => "options", "price_range" => "price_range", "rating" => "rating", "selected" => "selected", "tags" => "tags", "title" => "title", "url" => "url", "variants" => "variants"}.freeze
    end
    # #/components/schemas/DiscountsObject
    class DiscountsObject < UCP::Model
      def applied
        read("applied", AppliedDiscount, true)
      end
      def codes
        read("codes", nil, true)
      end
      FIELDS = {"applied" => "applied", "codes" => "codes"}.freeze
    end
    # #/components/schemas/DiscountsObjectCreateRequest
    class DiscountsObjectCreateRequest < UCP::Model
      def codes
        read("codes", nil, true)
      end
      FIELDS = {"codes" => "codes"}.freeze
    end
    # #/components/schemas/DiscountsObjectUpdateRequest
    class DiscountsObjectUpdateRequest < UCP::Model
      def codes
        read("codes", nil, true)
      end
      FIELDS = {"codes" => "codes"}.freeze
    end
    # #/components/schemas/EarningBreakdown
    class EarningBreakdown < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def benefit_id
        read("benefit_id", nil, false)
      end
      def description
        read("description", nil, false)
      end
      def id
        read("id", nil, false)
      end
      FIELDS = {"amount" => "amount", "benefit_id" => "benefit_id", "description" => "description", "id" => "id"}.freeze
    end
    # #/components/schemas/EarningForecast
    class EarningForecast < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def breakdown
        read("breakdown", EarningBreakdown, true)
      end
      FIELDS = {"amount" => "amount", "breakdown" => "breakdown"}.freeze
    end
    # #/components/schemas/EmbeddedConfig
    class EmbeddedConfig < UCP::Model
      def color_scheme
        read("color_scheme", nil, true)
      end
      def delegate
        read("delegate", nil, true)
      end
      FIELDS = {"color_scheme" => "color_scheme", "delegate" => "delegate"}.freeze
    end
    # #/components/schemas/EmbeddedErrorResponse
    class EmbeddedErrorResponse < UCP::Value
    end
    # #/components/schemas/EmbeddedMessage
    class EmbeddedMessage < UCP::Value
    end
    # #/components/schemas/EmbeddedMessageRequest
    class EmbeddedMessageRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def field_method
        read("method", nil, false)
      end
      def params
        read("params", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "field_method" => "method", "params" => "params"}.freeze
    end
    # #/components/schemas/EmbeddedMessageResponse
    class EmbeddedMessageResponse < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def result
        read("result", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "result" => "result"}.freeze
    end
    # #/components/schemas/ErrorCode
    class ErrorCode < UCP::Value
    end
    # #/components/schemas/ErrorResponse
    class ErrorResponse < UCP::Model
      def continue_url
        read("continue_url", nil, false)
      end
      def messages
        read("messages", Message, true)
      end
      def ucp
        read("ucp", UcpError, false)
      end
      FIELDS = {"continue_url" => "continue_url", "messages" => "messages", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/ExceptionHour
    class ExceptionHour < UCP::Model
      def closes
        read("closes", nil, false)
      end
      def opens
        read("opens", nil, false)
      end
      def title
        read("title", nil, false)
      end
      def valid_from
        read("valid_from", nil, false)
      end
      def valid_through
        read("valid_through", nil, false)
      end
      FIELDS = {"closes" => "closes", "opens" => "opens", "title" => "title", "valid_from" => "valid_from", "valid_through" => "valid_through"}.freeze
    end
    # #/components/schemas/Expectation
    class Expectation < UCP::Model
      def description
        read("description", nil, false)
      end
      def destination
        read("destination", PostalAddress, false)
      end
      def fulfillable_on
        read("fulfillable_on", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def line_items
        read("line_items", nil, true)
      end
      def method_type
        read("method_type", nil, false)
      end
      FIELDS = {"description" => "description", "destination" => "destination", "fulfillable_on" => "fulfillable_on", "id" => "id", "line_items" => "line_items", "method_type" => "method_type"}.freeze
    end
    # #/components/schemas/Extension
    class Extension < UCP::Model
      def description
        read("description", nil, false)
      end
      def params
        read("params", nil, false)
      end
      def uri
        read("uri", nil, false)
      end
      FIELDS = {"description" => "description", "params" => "params", "uri" => "uri"}.freeze
    end
    # #/components/schemas/Fulfillment
    class Fulfillment < UCP::Model
      def available_methods
        read("available_methods", FulfillmentAvailableMethod, true)
      end
      def field_methods
        read("methods", FulfillmentMethod, true)
      end
      FIELDS = {"available_methods" => "available_methods", "field_methods" => "methods"}.freeze
    end
    # #/components/schemas/FulfillmentAvailableMethod
    class FulfillmentAvailableMethod < UCP::Model
      def description
        read("description", nil, false)
      end
      def fulfillable_on
        read("fulfillable_on", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"description" => "description", "fulfillable_on" => "fulfillable_on", "line_item_ids" => "line_item_ids", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentBusinessSchema
    class FulfillmentBusinessSchema < UCP::Model
      def config
        read("config", BusinessFulfillmentConfig, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/FulfillmentCreateRequest
    class FulfillmentCreateRequest < UCP::Model
      def field_methods
        read("methods", FulfillmentMethodCreateRequest, true)
      end
      FIELDS = {"field_methods" => "methods"}.freeze
    end
    # #/components/schemas/FulfillmentDestination
    class FulfillmentDestination < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "business_location" then LocationDestination.from_h(data)
        when "shipping_address" then ShippingDestination.from_h(data)
        when ::String then FulfillmentDestinationBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/FulfillmentDestinationBase
    class FulfillmentDestinationBase < UCP::Model
      def id
        read("id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"id" => "id", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentDestinationFilter
    class FulfillmentDestinationFilter < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def location
        read("location", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_region" => "address_region", "location" => "location", "postal_code" => "postal_code"}.freeze
    end
    # #/components/schemas/FulfillmentDetailProduct
    class FulfillmentDetailProduct < UCP::Model
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price_range
        read("list_price_range", PriceRange, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", nil, true)
      end
      def price_range
        read("price_range", PriceRange, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def selected
        read("selected", SelectedOption, true)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def variants
        read("variants", FulfillmentVariant, true)
      end
      FIELDS = {"categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price_range" => "list_price_range", "media" => "media", "metadata" => "metadata", "options" => "options", "price_range" => "price_range", "rating" => "rating", "selected" => "selected", "tags" => "tags", "title" => "title", "url" => "url", "variants" => "variants"}.freeze
    end
    # #/components/schemas/FulfillmentEvent
    class FulfillmentEvent < UCP::Model
      def carrier
        read("carrier", nil, false)
      end
      def description
        read("description", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def line_items
        read("line_items", nil, true)
      end
      def occurred_at
        read("occurred_at", nil, false)
      end
      def tracking_number
        read("tracking_number", nil, false)
      end
      def tracking_url
        read("tracking_url", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"carrier" => "carrier", "description" => "description", "id" => "id", "line_items" => "line_items", "occurred_at" => "occurred_at", "tracking_number" => "tracking_number", "tracking_url" => "tracking_url", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentGroup
    class FulfillmentGroup < UCP::Model
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def options
        read("options", FulfillmentOption, true)
      end
      def selected_option_id
        read("selected_option_id", nil, false)
      end
      FIELDS = {"id" => "id", "line_item_ids" => "line_item_ids", "options" => "options", "selected_option_id" => "selected_option_id"}.freeze
    end
    # #/components/schemas/FulfillmentGroupCreateRequest
    class FulfillmentGroupCreateRequest < UCP::Model
      def selected_option_id
        read("selected_option_id", nil, false)
      end
      FIELDS = {"selected_option_id" => "selected_option_id"}.freeze
    end
    # #/components/schemas/FulfillmentGroupUpdateRequest
    class FulfillmentGroupUpdateRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def selected_option_id
        read("selected_option_id", nil, false)
      end
      FIELDS = {"id" => "id", "selected_option_id" => "selected_option_id"}.freeze
    end
    # #/components/schemas/FulfillmentLookupProduct
    class FulfillmentLookupProduct < UCP::Model
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price_range
        read("list_price_range", PriceRange, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", ProductOption, true)
      end
      def price_range
        read("price_range", PriceRange, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def variants
        read("variants", FulfillmentLookupVariant, true)
      end
      FIELDS = {"categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price_range" => "list_price_range", "media" => "media", "metadata" => "metadata", "options" => "options", "price_range" => "price_range", "rating" => "rating", "tags" => "tags", "title" => "title", "url" => "url", "variants" => "variants"}.freeze
    end
    # #/components/schemas/FulfillmentLookupVariant
    class FulfillmentLookupVariant < UCP::Model
      def availability
        read("availability", Availability, false)
      end
      def barcodes
        read("barcodes", nil, true)
      end
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def fulfillment
        read("fulfillment", CatalogFulfillment, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def inputs
        read("inputs", InputCorrelation, true)
      end
      def list_price
        read("list_price", Price, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", SelectedOption, true)
      end
      def price
        read("price", Price, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def seller
        read("seller", nil, false)
      end
      def sku
        read("sku", nil, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def unit_price
        read("unit_price", UnitPrice, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"availability" => "availability", "barcodes" => "barcodes", "categories" => "categories", "description" => "description", "fulfillment" => "fulfillment", "handle" => "handle", "id" => "id", "inputs" => "inputs", "list_price" => "list_price", "media" => "media", "metadata" => "metadata", "options" => "options", "price" => "price", "quantity_unit" => "quantity_unit", "rating" => "rating", "seller" => "seller", "sku" => "sku", "tags" => "tags", "title" => "title", "unit_price" => "unit_price", "url" => "url"}.freeze
    end
    # #/components/schemas/FulfillmentMethod
    class FulfillmentMethod < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "pickup" then PickupMethod.from_h(data)
        when "shipping" then ShippingMethod.from_h(data)
        when ::String then FulfillmentMethodBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/FulfillmentMethodBase
    class FulfillmentMethodBase < UCP::Model
      def destinations
        read("destinations", FulfillmentDestination, true)
      end
      def groups
        read("groups", FulfillmentGroup, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"destinations" => "destinations", "groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentMethodCreateRequest
    class FulfillmentMethodCreateRequest < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "pickup" then PickupMethodCreateRequest.from_h(data)
        when "shipping" then ShippingMethodCreateRequest.from_h(data)
        when ::String then FulfillmentMethodCreateRequestBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/FulfillmentMethodCreateRequestBase
    class FulfillmentMethodCreateRequestBase < UCP::Model
      def groups
        read("groups", FulfillmentGroupCreateRequest, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"groups" => "groups", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentMethodUpdateRequest
    class FulfillmentMethodUpdateRequest < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "pickup" then PickupMethodUpdateRequest.from_h(data)
        when "shipping" then ShippingMethodUpdateRequest.from_h(data)
        when ::String then FulfillmentMethodUpdateRequestBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/FulfillmentMethodUpdateRequestBase
    class FulfillmentMethodUpdateRequestBase < UCP::Model
      def groups
        read("groups", FulfillmentGroupUpdateRequest, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/FulfillmentOption
    class FulfillmentOption < UCP::Model
      def carrier
        read("carrier", nil, false)
      end
      def description
        read("description", Description, false)
      end
      def earliest_fulfillment_time
        read("earliest_fulfillment_time", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def latest_fulfillment_time
        read("latest_fulfillment_time", nil, false)
      end
      def title
        read("title", nil, false)
      end
      def totals
        read("totals", Total, true)
      end
      FIELDS = {"carrier" => "carrier", "description" => "description", "earliest_fulfillment_time" => "earliest_fulfillment_time", "id" => "id", "latest_fulfillment_time" => "latest_fulfillment_time", "title" => "title", "totals" => "totals"}.freeze
    end
    # #/components/schemas/FulfillmentOptionBase
    class FulfillmentOptionBase < UCP::Model
      def description
        read("description", Description, false)
      end
      def id
        read("id", nil, false)
      end
      def title
        read("title", nil, false)
      end
      FIELDS = {"description" => "description", "id" => "id", "title" => "title"}.freeze
    end
    # #/components/schemas/FulfillmentPlatformSchema
    class FulfillmentPlatformSchema < UCP::Model
      def config
        read("config", PlatformFulfillmentConfig, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/FulfillmentProduct
    class FulfillmentProduct < UCP::Model
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price_range
        read("list_price_range", PriceRange, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", ProductOption, true)
      end
      def price_range
        read("price_range", PriceRange, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def variants
        read("variants", FulfillmentVariant, true)
      end
      FIELDS = {"categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price_range" => "list_price_range", "media" => "media", "metadata" => "metadata", "options" => "options", "price_range" => "price_range", "rating" => "rating", "tags" => "tags", "title" => "title", "url" => "url", "variants" => "variants"}.freeze
    end
    # #/components/schemas/FulfillmentSearchFilters
    class FulfillmentSearchFilters < UCP::Model
      def categories
        read("categories", nil, true)
      end
      def fulfills_to
        read("fulfills_to", FulfillmentDestinationFilter, false)
      end
      def field_methods
        read("methods", nil, true)
      end
      def price
        read("price", PriceFilter, false)
      end
      FIELDS = {"categories" => "categories", "fulfills_to" => "fulfills_to", "field_methods" => "methods", "price" => "price"}.freeze
    end
    # #/components/schemas/FulfillmentUpdateRequest
    class FulfillmentUpdateRequest < UCP::Model
      def field_methods
        read("methods", FulfillmentMethodUpdateRequest, true)
      end
      FIELDS = {"field_methods" => "methods"}.freeze
    end
    # #/components/schemas/FulfillmentVariant
    class FulfillmentVariant < UCP::Model
      def availability
        read("availability", Availability, false)
      end
      def barcodes
        read("barcodes", nil, true)
      end
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def fulfillment
        read("fulfillment", CatalogFulfillment, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price
        read("list_price", Price, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", SelectedOption, true)
      end
      def price
        read("price", Price, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def seller
        read("seller", nil, false)
      end
      def sku
        read("sku", nil, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def unit_price
        read("unit_price", UnitPrice, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"availability" => "availability", "barcodes" => "barcodes", "categories" => "categories", "description" => "description", "fulfillment" => "fulfillment", "handle" => "handle", "id" => "id", "list_price" => "list_price", "media" => "media", "metadata" => "metadata", "options" => "options", "price" => "price", "quantity_unit" => "quantity_unit", "rating" => "rating", "seller" => "seller", "sku" => "sku", "tags" => "tags", "title" => "title", "unit_price" => "unit_price", "url" => "url"}.freeze
    end
    # #/components/schemas/Geo
    class Geo < UCP::Model
      def latitude
        read("latitude", nil, false)
      end
      def longitude
        read("longitude", nil, false)
      end
      FIELDS = {"latitude" => "latitude", "longitude" => "longitude"}.freeze
    end
    # #/components/schemas/Id
    class Id < UCP::Value
    end
    # #/components/schemas/IdentityLinkingBusinessSchema
    class IdentityLinkingBusinessSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/IdentityLinkingPlatformSchema
    class IdentityLinkingPlatformSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/InfoCode
    class InfoCode < UCP::Value
    end
    # #/components/schemas/InputCorrelation
    class InputCorrelation < UCP::Model
      def id
        read("id", nil, false)
      end
      def match
        read("match", nil, false)
      end
      FIELDS = {"id" => "id", "match" => "match"}.freeze
    end
    # #/components/schemas/Instance
    class Instance < UCP::Model
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      FIELDS = {"config" => "config", "id" => "id"}.freeze
    end
    # #/components/schemas/InstrumentGroup
    class InstrumentGroup < UCP::Model
      def max
        read("max", nil, false)
      end
      def min
        read("min", nil, false)
      end
      def types
        read("types", nil, true)
      end
      FIELDS = {"max" => "max", "min" => "min", "types" => "types"}.freeze
    end
    # #/components/schemas/Item
    class Item < UCP::Model
      def id
        read("id", nil, false)
      end
      def image_url
        read("image_url", nil, false)
      end
      def price
        read("price", nil, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      def title
        read("title", nil, false)
      end
      def unit_price
        read("unit_price", UnitPrice, false)
      end
      FIELDS = {"id" => "id", "image_url" => "image_url", "price" => "price", "quantity_unit" => "quantity_unit", "title" => "title", "unit_price" => "unit_price"}.freeze
    end
    # #/components/schemas/ItemCreateRequest
    class ItemCreateRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      FIELDS = {"id" => "id", "quantity_unit" => "quantity_unit"}.freeze
    end
    # #/components/schemas/ItemUpdateRequest
    class ItemUpdateRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      FIELDS = {"id" => "id", "quantity_unit" => "quantity_unit"}.freeze
    end
    # #/components/schemas/Jsonrpc
    class Jsonrpc < UCP::Value
    end
    # #/components/schemas/JsonrpcError
    class JsonrpcError < UCP::Model
      def code
        read("code", nil, false)
      end
      def data
        read("data", nil, false)
      end
      def message
        read("message", nil, false)
      end
      FIELDS = {"code" => "code", "data" => "data", "message" => "message"}.freeze
    end
    # #/components/schemas/JsonrpcErrorResponse
    class JsonrpcErrorResponse < UCP::Model
      def error
        read("error", JsonrpcError, false)
      end
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      FIELDS = {"error" => "error", "id" => "id", "jsonrpc" => "jsonrpc"}.freeze
    end
    # #/components/schemas/JsonrpcRequest
    class JsonrpcRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def field_method
        read("method", nil, false)
      end
      def params
        read("params", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "field_method" => "method", "params" => "params"}.freeze
    end
    # #/components/schemas/JsonrpcSuccessResponse
    class JsonrpcSuccessResponse < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def result
        read("result", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "result" => "result"}.freeze
    end
    # #/components/schemas/JwkPublicKey
    class JwkPublicKey < UCP::Model
      def alg
        read("alg", nil, false)
      end
      def crv
        read("crv", nil, false)
      end
      def kid
        read("kid", nil, false)
      end
      def kty
        read("kty", nil, false)
      end
      def use
        read("use", nil, false)
      end
      def x
        read("x", nil, false)
      end
      def y
        read("y", nil, false)
      end
      FIELDS = {"alg" => "alg", "crv" => "crv", "kid" => "kid", "kty" => "kty", "use" => "use", "x" => "x", "y" => "y"}.freeze
    end
    # #/components/schemas/LineItem
    class LineItem < UCP::Model
      def id
        read("id", nil, false)
      end
      def item
        read("item", Item, false)
      end
      def parent_id
        read("parent_id", nil, false)
      end
      def quantity
        read("quantity", nil, false)
      end
      def totals
        read("totals", Total, true)
      end
      FIELDS = {"id" => "id", "item" => "item", "parent_id" => "parent_id", "quantity" => "quantity", "totals" => "totals"}.freeze
    end
    # #/components/schemas/LineItemCreateRequest
    class LineItemCreateRequest < UCP::Model
      def item
        read("item", ItemCreateRequest, false)
      end
      def quantity
        read("quantity", nil, false)
      end
      FIELDS = {"item" => "item", "quantity" => "quantity"}.freeze
    end
    # #/components/schemas/LineItemUpdateRequest
    class LineItemUpdateRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def item
        read("item", ItemUpdateRequest, false)
      end
      def parent_id
        read("parent_id", nil, false)
      end
      def quantity
        read("quantity", nil, false)
      end
      FIELDS = {"id" => "id", "item" => "item", "parent_id" => "parent_id", "quantity" => "quantity"}.freeze
    end
    # #/components/schemas/Link
    class Link < UCP::Model
      def id
        read("id", nil, false)
      end
      def title
        read("title", nil, false)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"id" => "id", "title" => "title", "type" => "type", "url" => "url"}.freeze
    end
    # #/components/schemas/Locality
    class Locality < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_region" => "address_region", "postal_code" => "postal_code"}.freeze
    end
    # #/components/schemas/Location
    class Location < UCP::Model
      def address
        read("address", PostalAddress, false)
      end
      def amenities
        read("amenities", nil, false)
      end
      def exception_hours
        read("exception_hours", ExceptionHour, true)
      end
      def geo
        read("geo", Geo, false)
      end
      def hours
        read("hours", DailyHour, true)
      end
      def id
        read("id", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def timezone
        read("timezone", nil, false)
      end
      FIELDS = {"address" => "address", "amenities" => "amenities", "exception_hours" => "exception_hours", "geo" => "geo", "hours" => "hours", "id" => "id", "name" => "name", "timezone" => "timezone"}.freeze
    end
    # #/components/schemas/LocationDestination
    class LocationDestination < UCP::Model
      def address
        read("address", PostalAddress, false)
      end
      def id
        read("id", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"address" => "address", "id" => "id", "name" => "name", "type" => "type"}.freeze
    end
    # #/components/schemas/LocationDistance
    class LocationDistance < UCP::Model
      def center
        read("center", Geo, false)
      end
      def max
        read("max", nil, false)
      end
      FIELDS = {"center" => "center", "max" => "max"}.freeze
    end
    # #/components/schemas/LocationFilter
    class LocationFilter < UCP::Model
      def amenities
        read("amenities", nil, true)
      end
      def hours
        read("hours", nil, false)
      end
      def items
        read("items", nil, true)
      end
      FIELDS = {"amenities" => "amenities", "hours" => "hours", "items" => "items"}.freeze
    end
    # #/components/schemas/LocationLookupRequest
    class LocationLookupRequest < UCP::Model
      def context
        read("context", Context, false)
      end
      def distance
        read("distance", LocationDistance, false)
      end
      def filters
        read("filters", LocationFilter, false)
      end
      def ids
        read("ids", nil, true)
      end
      def serves
        read("serves", LocationServes, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"context" => "context", "distance" => "distance", "filters" => "filters", "ids" => "ids", "serves" => "serves", "signals" => "signals"}.freeze
    end
    # #/components/schemas/LocationLookupResponse
    class LocationLookupResponse < UCP::Model
      def locations
        read("locations", LookupLocation, true)
      end
      def messages
        read("messages", Message, true)
      end
      def ucp
        read("ucp", ResponseLocationSchema, false)
      end
      FIELDS = {"locations" => "locations", "messages" => "messages", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/LocationSearchRequest
    class LocationSearchRequest < UCP::Model
      def context
        read("context", Context, false)
      end
      def distance
        read("distance", LocationDistance, false)
      end
      def filters
        read("filters", LocationFilter, false)
      end
      def pagination
        read("pagination", PaginationRequest, false)
      end
      def query
        read("query", nil, false)
      end
      def serves
        read("serves", LocationServes, false)
      end
      def signals
        read("signals", Signals, false)
      end
      FIELDS = {"context" => "context", "distance" => "distance", "filters" => "filters", "pagination" => "pagination", "query" => "query", "serves" => "serves", "signals" => "signals"}.freeze
    end
    # #/components/schemas/LocationSearchResponse
    class LocationSearchResponse < UCP::Model
      def locations
        read("locations", Location, true)
      end
      def messages
        read("messages", Message, true)
      end
      def pagination
        read("pagination", PaginationResponse, false)
      end
      def ucp
        read("ucp", ResponseLocationSchema, false)
      end
      FIELDS = {"locations" => "locations", "messages" => "messages", "pagination" => "pagination", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/LocationServes
    class LocationServes < UCP::Model
      def address
        read("address", nil, false)
      end
      def point
        read("point", Geo, false)
      end
      FIELDS = {"address" => "address", "point" => "point"}.freeze
    end
    # #/components/schemas/LocationSummary
    class LocationSummary < UCP::Model
      def address
        read("address", PostalAddress, false)
      end
      def id
        read("id", nil, false)
      end
      def name
        read("name", nil, false)
      end
      FIELDS = {"address" => "address", "id" => "id", "name" => "name"}.freeze
    end
    # #/components/schemas/LookupLocation
    class LookupLocation < UCP::Model
      def address
        read("address", PostalAddress, false)
      end
      def amenities
        read("amenities", nil, false)
      end
      def exception_hours
        read("exception_hours", ExceptionHour, true)
      end
      def geo
        read("geo", Geo, false)
      end
      def hours
        read("hours", DailyHour, true)
      end
      def id
        read("id", nil, false)
      end
      def inputs
        read("inputs", nil, true)
      end
      def name
        read("name", nil, false)
      end
      def timezone
        read("timezone", nil, false)
      end
      FIELDS = {"address" => "address", "amenities" => "amenities", "exception_hours" => "exception_hours", "geo" => "geo", "hours" => "hours", "id" => "id", "inputs" => "inputs", "name" => "name", "timezone" => "timezone"}.freeze
    end
    # #/components/schemas/LookupVariant
    class LookupVariant < UCP::Model
      def availability
        read("availability", Availability, false)
      end
      def barcodes
        read("barcodes", nil, true)
      end
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def inputs
        read("inputs", InputCorrelation, true)
      end
      def list_price
        read("list_price", Price, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", SelectedOption, true)
      end
      def price
        read("price", Price, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def seller
        read("seller", nil, false)
      end
      def sku
        read("sku", nil, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def unit_price
        read("unit_price", UnitPrice, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"availability" => "availability", "barcodes" => "barcodes", "categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "inputs" => "inputs", "list_price" => "list_price", "media" => "media", "metadata" => "metadata", "options" => "options", "price" => "price", "quantity_unit" => "quantity_unit", "rating" => "rating", "seller" => "seller", "sku" => "sku", "tags" => "tags", "title" => "title", "unit_price" => "unit_price", "url" => "url"}.freeze
    end
    # #/components/schemas/Loyalty
    class Loyalty < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/LoyaltyMembership
    class LoyaltyMembership < UCP::Model
      def display_id
        read("display_id", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def provisional
        read("provisional", nil, false)
      end
      def rewards
        read("rewards", MembershipReward, true)
      end
      def tiers
        read("tiers", MembershipTier, true)
      end
      FIELDS = {"display_id" => "display_id", "id" => "id", "name" => "name", "provisional" => "provisional", "rewards" => "rewards", "tiers" => "tiers"}.freeze
    end
    # #/components/schemas/MapOrder
    class MapOrder < UCP::Model
      FIELDS = {}.freeze
    end
    # #/components/schemas/McpToolCall
    class McpToolCall < UCP::Value
    end
    # #/components/schemas/McpToolCallRequest
    class McpToolCallRequest < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def field_method
        read("method", nil, false)
      end
      def params
        read("params", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "field_method" => "method", "params" => "params"}.freeze
    end
    # #/components/schemas/McpToolCallResponse
    class McpToolCallResponse < UCP::Model
      def id
        read("id", nil, false)
      end
      def jsonrpc
        read("jsonrpc", nil, false)
      end
      def result
        read("result", nil, false)
      end
      FIELDS = {"id" => "id", "jsonrpc" => "jsonrpc", "result" => "result"}.freeze
    end
    # #/components/schemas/Measure
    class Measure < UCP::Model
      def display_text
        read("display_text", nil, false)
      end
      def scale
        read("scale", nil, false)
      end
      def unit
        read("unit", nil, false)
      end
      def field_value
        read("value", nil, false)
      end
      FIELDS = {"display_text" => "display_text", "scale" => "scale", "unit" => "unit", "field_value" => "value"}.freeze
    end
    # #/components/schemas/Media
    class Media < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "external_video" then MediaExternalVideo.from_h(data)
        when "image" then MediaImage.from_h(data)
        when "model_3d" then MediaModel3d.from_h(data)
        when "video" then MediaVideo.from_h(data)
        when ::String then MediaBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/MediaBase
    class MediaBase < UCP::Model
      def alt_text
        read("alt_text", nil, false)
      end
      def duration
        read("duration", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def preview
        read("preview", nil, false)
      end
      def sources
        read("sources", MediaSource, true)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"alt_text" => "alt_text", "duration" => "duration", "height" => "height", "name" => "name", "preview" => "preview", "sources" => "sources", "type" => "type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/MediaExternalVideo
    class MediaExternalVideo < UCP::Model
      def alt_text
        read("alt_text", nil, false)
      end
      def duration
        read("duration", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def preview
        read("preview", nil, false)
      end
      def sources
        read("sources", MediaSource, true)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"alt_text" => "alt_text", "duration" => "duration", "height" => "height", "name" => "name", "preview" => "preview", "sources" => "sources", "type" => "type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/MediaImage
    class MediaImage < UCP::Model
      def alt_text
        read("alt_text", nil, false)
      end
      def duration
        read("duration", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def preview
        read("preview", nil, false)
      end
      def sources
        read("sources", MediaSource, true)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"alt_text" => "alt_text", "duration" => "duration", "height" => "height", "name" => "name", "preview" => "preview", "sources" => "sources", "type" => "type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/MediaModel3d
    class MediaModel3d < UCP::Model
      def alt_text
        read("alt_text", nil, false)
      end
      def duration
        read("duration", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def preview
        read("preview", nil, false)
      end
      def sources
        read("sources", MediaSource, true)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"alt_text" => "alt_text", "duration" => "duration", "height" => "height", "name" => "name", "preview" => "preview", "sources" => "sources", "type" => "type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/MediaSource
    class MediaSource < UCP::Model
      def filesize
        read("filesize", nil, false)
      end
      def field_format
        read("format", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def mime_type
        read("mime_type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"filesize" => "filesize", "field_format" => "format", "height" => "height", "mime_type" => "mime_type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/MediaVideo
    class MediaVideo < UCP::Model
      def alt_text
        read("alt_text", nil, false)
      end
      def duration
        read("duration", nil, false)
      end
      def height
        read("height", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def preview
        read("preview", nil, false)
      end
      def sources
        read("sources", MediaSource, true)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def width
        read("width", nil, false)
      end
      FIELDS = {"alt_text" => "alt_text", "duration" => "duration", "height" => "height", "name" => "name", "preview" => "preview", "sources" => "sources", "type" => "type", "url" => "url", "width" => "width"}.freeze
    end
    # #/components/schemas/Members
    class Members < UCP::Model
      def map_order
        read("map_order", MapOrder, false)
      end
      def request_constraints
        read("request_constraints", RequestConstraints, false)
      end
      FIELDS = {"map_order" => "map_order", "request_constraints" => "request_constraints"}.freeze
    end
    # #/components/schemas/MembershipReward
    class MembershipReward < UCP::Model
      def currency
        read("currency", RewardCurrency, false)
      end
      def earning_forecast
        read("earning_forecast", EarningForecast, false)
      end
      FIELDS = {"currency" => "currency", "earning_forecast" => "earning_forecast"}.freeze
    end
    # #/components/schemas/MembershipTier
    class MembershipTier < UCP::Model
      def benefits
        read("benefits", MembershipTierBenefit, true)
      end
      def id
        read("id", nil, false)
      end
      def name
        read("name", nil, false)
      end
      FIELDS = {"benefits" => "benefits", "id" => "id", "name" => "name"}.freeze
    end
    # #/components/schemas/MembershipTierBenefit
    class MembershipTierBenefit < UCP::Model
      def description
        read("description", nil, false)
      end
      def id
        read("id", nil, false)
      end
      FIELDS = {"description" => "description", "id" => "id"}.freeze
    end
    # #/components/schemas/MerchantAuthorization
    class MerchantAuthorization < UCP::Value
    end
    # #/components/schemas/Message
    class Message < UCP::Model
      FIELDS = {}.freeze
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "error" then MessageError.from_h(data)
        when "warning" then MessageWarning.from_h(data)
        when "info" then MessageInfo.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/MessageError
    class MessageError < UCP::Model
      def code
        read("code", nil, false)
      end
      def content
        read("content", nil, false)
      end
      def content_type
        read("content_type", nil, false)
      end
      def path
        read("path", nil, false)
      end
      def severity
        read("severity", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"code" => "code", "content" => "content", "content_type" => "content_type", "path" => "path", "severity" => "severity", "type" => "type"}.freeze
    end
    # #/components/schemas/MessageInfo
    class MessageInfo < UCP::Model
      def code
        read("code", nil, false)
      end
      def content
        read("content", nil, false)
      end
      def content_type
        read("content_type", nil, false)
      end
      def path
        read("path", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"code" => "code", "content" => "content", "content_type" => "content_type", "path" => "path", "type" => "type"}.freeze
    end
    # #/components/schemas/MessageWarning
    class MessageWarning < UCP::Model
      def code
        read("code", nil, false)
      end
      def content
        read("content", nil, false)
      end
      def content_type
        read("content_type", nil, false)
      end
      def image_url
        read("image_url", nil, false)
      end
      def path
        read("path", nil, false)
      end
      def presentation
        read("presentation", nil, false)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"code" => "code", "content" => "content", "content_type" => "content_type", "image_url" => "image_url", "path" => "path", "presentation" => "presentation", "type" => "type", "url" => "url"}.freeze
    end
    # #/components/schemas/Meta
    class Meta < UCP::Model
      def idempotency_key
        read("idempotency-key", nil, false)
      end
      def ucp_agent
        read("ucp-agent", UcpAgent, false)
      end
      FIELDS = {"idempotency_key" => "idempotency-key", "ucp_agent" => "ucp-agent"}.freeze
    end
    # #/components/schemas/Method
    class Method < UCP::Value
    end
    # #/components/schemas/NetworkTokenCredential
    class NetworkTokenCredential < UCP::Model
      def cryptogram
        read("cryptogram", nil, false)
      end
      def eci_value
        read("eci_value", nil, false)
      end
      def expiry_month
        read("expiry_month", nil, false)
      end
      def expiry_year
        read("expiry_year", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def number
        read("number", nil, false)
      end
      def token_requestor_id
        read("token_requestor_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"cryptogram" => "cryptogram", "eci_value" => "eci_value", "expiry_month" => "expiry_month", "expiry_year" => "expiry_year", "name" => "name", "number" => "number", "token_requestor_id" => "token_requestor_id", "type" => "type"}.freeze
    end
    # #/components/schemas/Oauth2Provider
    class Oauth2Provider < UCP::Model
      def auth_url
        read("auth_url", nil, false)
      end
      def required_claims
        read("required_claims", nil, true)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"auth_url" => "auth_url", "required_claims" => "required_claims", "type" => "type"}.freeze
    end
    # #/components/schemas/OptionValue
    class OptionValue < UCP::Model
      def id
        read("id", nil, false)
      end
      def label
        read("label", nil, false)
      end
      FIELDS = {"id" => "id", "label" => "label"}.freeze
    end
    # #/components/schemas/Order
    class Order < UCP::Model
      def adjustments
        read("adjustments", Adjustment, true)
      end
      def attribution
        read("attribution", Attribution, false)
      end
      def checkout_id
        read("checkout_id", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      def fulfillment
        read("fulfillment", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def label
        read("label", nil, false)
      end
      def line_items
        read("line_items", OrderLineItem, true)
      end
      def messages
        read("messages", Message, true)
      end
      def payment
        read("payment", OrderPayment, false)
      end
      def permalink_url
        read("permalink_url", nil, false)
      end
      def policies
        read("policies", Policy, true)
      end
      def totals
        read("totals", nil, false)
      end
      def ucp
        read("ucp", ResponseOrderSchema, false)
      end
      FIELDS = {"adjustments" => "adjustments", "attribution" => "attribution", "checkout_id" => "checkout_id", "currency" => "currency", "fulfillment" => "fulfillment", "id" => "id", "label" => "label", "line_items" => "line_items", "messages" => "messages", "payment" => "payment", "permalink_url" => "permalink_url", "policies" => "policies", "totals" => "totals", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/OrderConfirmation
    class OrderConfirmation < UCP::Model
      def id
        read("id", nil, false)
      end
      def label
        read("label", nil, false)
      end
      def permalink_url
        read("permalink_url", nil, false)
      end
      FIELDS = {"id" => "id", "label" => "label", "permalink_url" => "permalink_url"}.freeze
    end
    # #/components/schemas/OrderLineItem
    class OrderLineItem < UCP::Model
      def id
        read("id", nil, false)
      end
      def item
        read("item", Item, false)
      end
      def parent_id
        read("parent_id", nil, false)
      end
      def quantity
        read("quantity", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def totals
        read("totals", Total, true)
      end
      FIELDS = {"id" => "id", "item" => "item", "parent_id" => "parent_id", "quantity" => "quantity", "status" => "status", "totals" => "totals"}.freeze
    end
    # #/components/schemas/OrderPayment
    class OrderPayment < UCP::Model
      def accepted_term
        read("accepted_term", PaymentTerm, false)
      end
      FIELDS = {"accepted_term" => "accepted_term"}.freeze
    end
    # #/components/schemas/OrderPlatformSchema
    class OrderPlatformSchema < UCP::Model
      def webhook_url
        read("webhook_url", nil, false)
      end
      FIELDS = {"webhook_url" => "webhook_url"}.freeze
    end
    # #/components/schemas/PaginationRequest
    class PaginationRequest < UCP::Model
      def cursor
        read("cursor", nil, false)
      end
      def limit
        read("limit", nil, false)
      end
      FIELDS = {"cursor" => "cursor", "limit" => "limit"}.freeze
    end
    # #/components/schemas/PaginationResponse
    class PaginationResponse < UCP::Model
      def cursor
        read("cursor", nil, false)
      end
      def has_next_page
        read("has_next_page", nil, false)
      end
      def total_count
        read("total_count", nil, false)
      end
      FIELDS = {"cursor" => "cursor", "has_next_page" => "has_next_page", "total_count" => "total_count"}.freeze
    end
    # #/components/schemas/PanCredential
    class PanCredential < UCP::Model
      def cvc
        read("cvc", nil, false)
      end
      def expiry_month
        read("expiry_month", nil, false)
      end
      def expiry_year
        read("expiry_year", nil, false)
      end
      def name
        read("name", nil, false)
      end
      def number
        read("number", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"cvc" => "cvc", "expiry_month" => "expiry_month", "expiry_year" => "expiry_year", "name" => "name", "number" => "number", "type" => "type"}.freeze
    end
    # #/components/schemas/Part
    class Part < UCP::Model
      def data
        read("data", nil, false)
      end
      def kind
        read("kind", nil, false)
      end
      def text
        read("text", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"data" => "data", "kind" => "kind", "text" => "text", "type" => "type"}.freeze
    end
    # #/components/schemas/Payment
    class Payment < UCP::Model
      def instruments
        read("instruments", SelectedPaymentInstrument, true)
      end
      def selected_term_id
        read("selected_term_id", nil, false)
      end
      def terms
        read("terms", PaymentTerm, true)
      end
      FIELDS = {"instruments" => "instruments", "selected_term_id" => "selected_term_id", "terms" => "terms"}.freeze
    end
    # #/components/schemas/PaymentAp2MandateErrorCode
    class PaymentAp2MandateErrorCode < UCP::Value
    end
    # #/components/schemas/PaymentCompleteRequest
    class PaymentCompleteRequest < UCP::Model
      def instruments
        read("instruments", SelectedPaymentInstrument, true)
      end
      FIELDS = {"instruments" => "instruments"}.freeze
    end
    # #/components/schemas/PaymentCreateRequest
    class PaymentCreateRequest < UCP::Model
      def instruments
        read("instruments", SelectedPaymentInstrument, true)
      end
      FIELDS = {"instruments" => "instruments"}.freeze
    end
    # #/components/schemas/PaymentCredential
    class PaymentCredential < UCP::Model
      def type
        read("type", nil, false)
      end
      FIELDS = {"type" => "type"}.freeze
    end
    # #/components/schemas/PaymentHandlerBase
    class PaymentHandlerBase < UCP::Model
      def available_instruments
        read("available_instruments", AvailablePaymentInstrument, true)
      end
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"available_instruments" => "available_instruments", "config" => "config", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PaymentHandlerBusinessSchema
    class PaymentHandlerBusinessSchema < UCP::Model
      def available_instruments
        read("available_instruments", AvailablePaymentInstrument, true)
      end
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"available_instruments" => "available_instruments", "config" => "config", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PaymentHandlerPlatformSchema
    class PaymentHandlerPlatformSchema < UCP::Model
      def available_instruments
        read("available_instruments", AvailablePaymentInstrument, true)
      end
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"available_instruments" => "available_instruments", "config" => "config", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PaymentHandlerResponseSchema
    class PaymentHandlerResponseSchema < UCP::Model
      def available_instruments
        read("available_instruments", AvailablePaymentInstrument, true)
      end
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"available_instruments" => "available_instruments", "config" => "config", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PaymentIdentity
    class PaymentIdentity < UCP::Model
      def access_token
        read("access_token", nil, false)
      end
      FIELDS = {"access_token" => "access_token"}.freeze
    end
    # #/components/schemas/PaymentInstrument
    class PaymentInstrument < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def billing_address
        read("billing_address", PostalAddress, false)
      end
      def credential
        read("credential", PaymentCredential, false)
      end
      def field_display
        read("display", nil, false)
      end
      def handler_id
        read("handler_id", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"amount" => "amount", "billing_address" => "billing_address", "credential" => "credential", "field_display" => "display", "handler_id" => "handler_id", "id" => "id", "type" => "type"}.freeze
    end
    # #/components/schemas/PaymentSchedule
    class PaymentSchedule < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def description
        read("description", Description, false)
      end
      def due_at
        read("due_at", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"amount" => "amount", "description" => "description", "due_at" => "due_at", "id" => "id", "type" => "type"}.freeze
    end
    # #/components/schemas/PaymentSplitPaymentsBusinessSchema
    class PaymentSplitPaymentsBusinessSchema < UCP::Model
      def config
        read("config", BusinessSplitPaymentsConfig, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PaymentTerm
    class PaymentTerm < UCP::Model
      def description
        read("description", Description, false)
      end
      def id
        read("id", nil, false)
      end
      def schedules
        read("schedules", PaymentSchedule, true)
      end
      def title
        read("title", nil, false)
      end
      FIELDS = {"description" => "description", "id" => "id", "schedules" => "schedules", "title" => "title"}.freeze
    end
    # #/components/schemas/PaymentUpdateRequest
    class PaymentUpdateRequest < UCP::Model
      def instruments
        read("instruments", SelectedPaymentInstrument, true)
      end
      def selected_term_id
        read("selected_term_id", nil, false)
      end
      FIELDS = {"instruments" => "instruments", "selected_term_id" => "selected_term_id"}.freeze
    end
    # #/components/schemas/PermalinkBusinessSchema
    class PermalinkBusinessSchema < UCP::Model
      def config
        read("config", PermalinkConfig, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PermalinkConfig
    class PermalinkConfig < UCP::Model
      def endpoint
        read("endpoint", nil, false)
      end
      FIELDS = {"endpoint" => "endpoint"}.freeze
    end
    # #/components/schemas/PermalinkEndpoint
    class PermalinkEndpoint < UCP::Value
    end
    # #/components/schemas/PermalinkPlatformSchema
    class PermalinkPlatformSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PermalinkResponseSchema
    class PermalinkResponseSchema < UCP::Model
      def config
        read("config", nil, false)
      end
      def extends
        read("extends", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "extends" => "extends", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/PickupMethod
    class PickupMethod < UCP::Model
      def destinations
        read("destinations", LocationDestination, true)
      end
      def groups
        read("groups", FulfillmentGroup, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"destinations" => "destinations", "groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/PickupMethodCreateRequest
    class PickupMethodCreateRequest < UCP::Model
      def groups
        read("groups", FulfillmentGroupCreateRequest, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"groups" => "groups", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/PickupMethodUpdateRequest
    class PickupMethodUpdateRequest < UCP::Model
      def groups
        read("groups", FulfillmentGroupUpdateRequest, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/PlatformFulfillmentConfig
    class PlatformFulfillmentConfig < UCP::Model
      def supports_multi_group
        read("supports_multi_group", nil, false)
      end
      FIELDS = {"supports_multi_group" => "supports_multi_group"}.freeze
    end
    # #/components/schemas/Policy
    class Policy < UCP::Model
      def applies_to
        read("applies_to", nil, true)
      end
      def description
        read("description", Description, false)
      end
      def type
        read("type", nil, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"applies_to" => "applies_to", "description" => "description", "type" => "type", "url" => "url"}.freeze
    end
    # #/components/schemas/PostalAddress
    class PostalAddress < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_locality
        read("address_locality", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def extended_address
        read("extended_address", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      def street_address
        read("street_address", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_locality" => "address_locality", "address_region" => "address_region", "extended_address" => "extended_address", "first_name" => "first_name", "last_name" => "last_name", "phone_number" => "phone_number", "postal_code" => "postal_code", "street_address" => "street_address"}.freeze
    end
    # #/components/schemas/Price
    class Price < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      FIELDS = {"amount" => "amount", "currency" => "currency"}.freeze
    end
    # #/components/schemas/PriceFilter
    class PriceFilter < UCP::Model
      def max
        read("max", nil, false)
      end
      def min
        read("min", nil, false)
      end
      FIELDS = {"max" => "max", "min" => "min"}.freeze
    end
    # #/components/schemas/PriceRange
    class PriceRange < UCP::Model
      def max
        read("max", Price, false)
      end
      def min
        read("min", Price, false)
      end
      FIELDS = {"max" => "max", "min" => "min"}.freeze
    end
    # #/components/schemas/Product
    class Product < UCP::Model
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price_range
        read("list_price_range", PriceRange, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", ProductOption, true)
      end
      def price_range
        read("price_range", PriceRange, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def url
        read("url", nil, false)
      end
      def variants
        read("variants", Variant, true)
      end
      FIELDS = {"categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price_range" => "list_price_range", "media" => "media", "metadata" => "metadata", "options" => "options", "price_range" => "price_range", "rating" => "rating", "tags" => "tags", "title" => "title", "url" => "url", "variants" => "variants"}.freeze
    end
    # #/components/schemas/ProductOption
    class ProductOption < UCP::Model
      def name
        read("name", nil, false)
      end
      def values
        read("values", OptionValue, true)
      end
      FIELDS = {"name" => "name", "values" => "values"}.freeze
    end
    # #/components/schemas/Profile
    class Profile < UCP::Model
      def keys
        read("keys", JwkPublicKey, true)
      end
      def ucp
        read("ucp", UcpBase, false)
      end
      FIELDS = {"keys" => "keys", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/ProfileBase
    class ProfileBase < UCP::Model
      def keys
        read("keys", JwkPublicKey, true)
      end
      def ucp
        read("ucp", UcpBase, false)
      end
      FIELDS = {"keys" => "keys", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/ProfileBusinessSchema
    class ProfileBusinessSchema < UCP::Model
      def keys
        read("keys", JwkPublicKey, true)
      end
      def ucp
        read("ucp", UcpBusinessSchema, false)
      end
      FIELDS = {"keys" => "keys", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/ProfilePlatformSchema
    class ProfilePlatformSchema < UCP::Model
      def keys
        read("keys", JwkPublicKey, true)
      end
      def ucp
        read("ucp", UcpPlatformSchema, false)
      end
      FIELDS = {"keys" => "keys", "ucp" => "ucp"}.freeze
    end
    # #/components/schemas/Provider
    class Provider < UCP::Value
      def self.resolve(data)
        case data.fetch('type') { data[:type] }
        when "oauth2" then Oauth2Provider.from_h(data)
        when ::String then ProviderBase.from_h(data)
        else new(data)
        end
      end
      def variant
        @value.is_a?(::Hash) ? self.class.resolve(@value) : self
      end
    end
    # #/components/schemas/ProviderBase
    class ProviderBase < UCP::Model
      def type
        read("type", nil, false)
      end
      FIELDS = {"type" => "type"}.freeze
    end
    # #/components/schemas/QuantityUnit
    class QuantityUnit < UCP::Model
      def display_text
        read("display_text", nil, false)
      end
      def increment
        read("increment", nil, false)
      end
      def scale
        read("scale", nil, false)
      end
      def unit
        read("unit", nil, false)
      end
      FIELDS = {"display_text" => "display_text", "increment" => "increment", "scale" => "scale", "unit" => "unit"}.freeze
    end
    # #/components/schemas/Rating
    class Rating < UCP::Model
      def count
        read("count", nil, false)
      end
      def scale_max
        read("scale_max", nil, false)
      end
      def scale_min
        read("scale_min", nil, false)
      end
      def field_value
        read("value", nil, false)
      end
      FIELDS = {"count" => "count", "scale_max" => "scale_max", "scale_min" => "scale_min", "field_value" => "value"}.freeze
    end
    # #/components/schemas/RequestConstraints
    class RequestConstraints < UCP::Model
      def any_of
        read("anyOf", ConstraintExpression, true)
      end
      def path
        read("path", nil, false)
      end
      def properties
        read("properties", nil, false)
      end
      def required
        read("required", nil, true)
      end
      FIELDS = {"any_of" => "anyOf", "path" => "path", "properties" => "properties", "required" => "required"}.freeze
    end
    # #/components/schemas/Requires
    class Requires < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def protocol
        read("protocol", VersionConstraint, false)
      end
      FIELDS = {"capabilities" => "capabilities", "protocol" => "protocol"}.freeze
    end
    # #/components/schemas/ResponseAskSchema
    class ResponseAskSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ResponseCartSchema
    class ResponseCartSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ResponseCatalogSchema
    class ResponseCatalogSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ResponseCheckoutSchema
    class ResponseCheckoutSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ResponseLocationSchema
    class ResponseLocationSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ResponseOrderSchema
    class ResponseOrderSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/ReverseDomainName
    class ReverseDomainName < UCP::Value
    end
    # #/components/schemas/RewardAmount
    class RewardAmount < UCP::Value
    end
    # #/components/schemas/RewardCurrency
    class RewardCurrency < UCP::Model
      def code
        read("code", nil, false)
      end
      def decimal_places
        read("decimal_places", nil, false)
      end
      def name
        read("name", nil, false)
      end
      FIELDS = {"code" => "code", "decimal_places" => "decimal_places", "name" => "name"}.freeze
    end
    # #/components/schemas/ScopePolicy
    class ScopePolicy < UCP::Model
      def description
        read("description", Description, false)
      end
      FIELDS = {"description" => "description"}.freeze
    end
    # #/components/schemas/ScopeToken
    class ScopeToken < UCP::Value
    end
    # #/components/schemas/SearchFilters
    class SearchFilters < UCP::Model
      def categories
        read("categories", nil, true)
      end
      def price
        read("price", PriceFilter, false)
      end
      FIELDS = {"categories" => "categories", "price" => "price"}.freeze
    end
    # #/components/schemas/SelectedOption
    class SelectedOption < UCP::Model
      def id
        read("id", nil, false)
      end
      def label
        read("label", nil, false)
      end
      def name
        read("name", nil, false)
      end
      FIELDS = {"id" => "id", "label" => "label", "name" => "name"}.freeze
    end
    # #/components/schemas/SelectedPaymentInstrument
    class SelectedPaymentInstrument < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def billing_address
        read("billing_address", PostalAddress, false)
      end
      def credential
        read("credential", PaymentCredential, false)
      end
      def field_display
        read("display", nil, false)
      end
      def handler_id
        read("handler_id", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def selected
        read("selected", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"amount" => "amount", "billing_address" => "billing_address", "credential" => "credential", "field_display" => "display", "handler_id" => "handler_id", "id" => "id", "selected" => "selected", "type" => "type"}.freeze
    end
    # #/components/schemas/ServiceBase
    class ServiceBase < UCP::Model
      def config
        read("config", nil, false)
      end
      def endpoint
        read("endpoint", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def transport
        read("transport", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "endpoint" => "endpoint", "id" => "id", "schema" => "schema", "spec" => "spec", "transport" => "transport", "version" => "version"}.freeze
    end
    # #/components/schemas/ServiceBusinessSchema
    class ServiceBusinessSchema < UCP::Value
    end
    # #/components/schemas/ServicePlatformSchema
    class ServicePlatformSchema < UCP::Value
    end
    # #/components/schemas/ServiceResponseSchema
    class ServiceResponseSchema < UCP::Value
    end
    # #/components/schemas/ShippingDestination
    class ShippingDestination < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_locality
        read("address_locality", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def extended_address
        read("extended_address", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      def street_address
        read("street_address", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_locality" => "address_locality", "address_region" => "address_region", "extended_address" => "extended_address", "first_name" => "first_name", "id" => "id", "last_name" => "last_name", "phone_number" => "phone_number", "postal_code" => "postal_code", "street_address" => "street_address", "type" => "type"}.freeze
    end
    # #/components/schemas/ShippingDestinationCreateRequest
    class ShippingDestinationCreateRequest < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_locality
        read("address_locality", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def extended_address
        read("extended_address", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      def street_address
        read("street_address", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_locality" => "address_locality", "address_region" => "address_region", "extended_address" => "extended_address", "first_name" => "first_name", "id" => "id", "last_name" => "last_name", "phone_number" => "phone_number", "postal_code" => "postal_code", "street_address" => "street_address", "type" => "type"}.freeze
    end
    # #/components/schemas/ShippingDestinationUpdateRequest
    class ShippingDestinationUpdateRequest < UCP::Model
      def address_country
        read("address_country", nil, false)
      end
      def address_locality
        read("address_locality", nil, false)
      end
      def address_region
        read("address_region", nil, false)
      end
      def extended_address
        read("extended_address", nil, false)
      end
      def first_name
        read("first_name", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def last_name
        read("last_name", nil, false)
      end
      def phone_number
        read("phone_number", nil, false)
      end
      def postal_code
        read("postal_code", nil, false)
      end
      def street_address
        read("street_address", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"address_country" => "address_country", "address_locality" => "address_locality", "address_region" => "address_region", "extended_address" => "extended_address", "first_name" => "first_name", "id" => "id", "last_name" => "last_name", "phone_number" => "phone_number", "postal_code" => "postal_code", "street_address" => "street_address", "type" => "type"}.freeze
    end
    # #/components/schemas/ShippingMethod
    class ShippingMethod < UCP::Model
      def destinations
        read("destinations", ShippingDestination, true)
      end
      def groups
        read("groups", FulfillmentGroup, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"destinations" => "destinations", "groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/ShippingMethodCreateRequest
    class ShippingMethodCreateRequest < UCP::Model
      def destinations
        read("destinations", ShippingDestinationCreateRequest, true)
      end
      def groups
        read("groups", FulfillmentGroupCreateRequest, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"destinations" => "destinations", "groups" => "groups", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/ShippingMethodUpdateRequest
    class ShippingMethodUpdateRequest < UCP::Model
      def destinations
        read("destinations", ShippingDestinationUpdateRequest, true)
      end
      def groups
        read("groups", FulfillmentGroupUpdateRequest, true)
      end
      def id
        read("id", nil, false)
      end
      def line_item_ids
        read("line_item_ids", nil, true)
      end
      def selected_destination_id
        read("selected_destination_id", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"destinations" => "destinations", "groups" => "groups", "id" => "id", "line_item_ids" => "line_item_ids", "selected_destination_id" => "selected_destination_id", "type" => "type"}.freeze
    end
    # #/components/schemas/Signals
    class Signals < UCP::Model
      def dev_ucp_buyer_ip
        read("dev.ucp.buyer_ip", nil, false)
      end
      def dev_ucp_user_agent
        read("dev.ucp.user_agent", nil, false)
      end
      FIELDS = {"dev_ucp_buyer_ip" => "dev.ucp.buyer_ip", "dev_ucp_user_agent" => "dev.ucp.user_agent"}.freeze
    end
    # #/components/schemas/SignedAmount
    class SignedAmount < UCP::Value
    end
    # #/components/schemas/Success
    class Success < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/TimeInterval
    class TimeInterval < UCP::Model
      def closes
        read("closes", nil, false)
      end
      def opens
        read("opens", nil, false)
      end
      FIELDS = {"closes" => "closes", "opens" => "opens"}.freeze
    end
    # #/components/schemas/TokenCredential
    class TokenCredential < UCP::Model
      def type
        read("type", nil, false)
      end
      FIELDS = {"type" => "type"}.freeze
    end
    # #/components/schemas/Total
    class Total < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def display_text
        read("display_text", nil, false)
      end
      def type
        read("type", nil, false)
      end
      FIELDS = {"amount" => "amount", "display_text" => "display_text", "type" => "type"}.freeze
    end
    # #/components/schemas/Totals
    class Totals < UCP::Value
    end
    # #/components/schemas/UcpAgent
    class UcpAgent < UCP::Model
      def profile
        read("profile", nil, false)
      end
      FIELDS = {"profile" => "profile"}.freeze
    end
    # #/components/schemas/UcpBase
    class UcpBase < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/UcpBusinessSchema
    class UcpBusinessSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def supported_versions
        read("supported_versions", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "supported_versions" => "supported_versions", "version" => "version"}.freeze
    end
    # #/components/schemas/UcpEntity
    class UcpEntity < UCP::Model
      def config
        read("config", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def schema
        read("schema", nil, false)
      end
      def spec
        read("spec", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"config" => "config", "id" => "id", "schema" => "schema", "spec" => "spec", "version" => "version"}.freeze
    end
    # #/components/schemas/UcpError
    class UcpError < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/UcpPlatformSchema
    class UcpPlatformSchema < UCP::Model
      def capabilities
        read("capabilities", nil, false)
      end
      def map_order
        read("map_order", MapOrder, false)
      end
      def payment_handlers
        read("payment_handlers", nil, false)
      end
      def services
        read("services", nil, false)
      end
      def status
        read("status", nil, false)
      end
      def version
        read("version", nil, false)
      end
      FIELDS = {"capabilities" => "capabilities", "map_order" => "map_order", "payment_handlers" => "payment_handlers", "services" => "services", "status" => "status", "version" => "version"}.freeze
    end
    # #/components/schemas/Unit
    class Unit < UCP::Model
      def display_text
        read("display_text", nil, false)
      end
      def scale
        read("scale", nil, false)
      end
      def unit
        read("unit", nil, false)
      end
      FIELDS = {"display_text" => "display_text", "scale" => "scale", "unit" => "unit"}.freeze
    end
    # #/components/schemas/UnitPrice
    class UnitPrice < UCP::Model
      def amount
        read("amount", nil, false)
      end
      def currency
        read("currency", nil, false)
      end
      def measure
        read("measure", nil, false)
      end
      def reference
        read("reference", nil, false)
      end
      FIELDS = {"amount" => "amount", "currency" => "currency", "measure" => "measure", "reference" => "reference"}.freeze
    end
    # #/components/schemas/ValueConstraint
    class ValueConstraint < UCP::Value
    end
    # #/components/schemas/Variant
    class Variant < UCP::Model
      def availability
        read("availability", Availability, false)
      end
      def barcodes
        read("barcodes", nil, true)
      end
      def categories
        read("categories", Category, true)
      end
      def description
        read("description", Description, false)
      end
      def handle
        read("handle", nil, false)
      end
      def id
        read("id", nil, false)
      end
      def list_price
        read("list_price", Price, false)
      end
      def media
        read("media", Media, true)
      end
      def metadata
        read("metadata", nil, false)
      end
      def options
        read("options", SelectedOption, true)
      end
      def price
        read("price", Price, false)
      end
      def quantity_unit
        read("quantity_unit", QuantityUnit, false)
      end
      def rating
        read("rating", Rating, false)
      end
      def seller
        read("seller", nil, false)
      end
      def sku
        read("sku", nil, false)
      end
      def tags
        read("tags", nil, true)
      end
      def title
        read("title", nil, false)
      end
      def unit_price
        read("unit_price", UnitPrice, false)
      end
      def url
        read("url", nil, false)
      end
      FIELDS = {"availability" => "availability", "barcodes" => "barcodes", "categories" => "categories", "description" => "description", "handle" => "handle", "id" => "id", "list_price" => "list_price", "media" => "media", "metadata" => "metadata", "options" => "options", "price" => "price", "quantity_unit" => "quantity_unit", "rating" => "rating", "seller" => "seller", "sku" => "sku", "tags" => "tags", "title" => "title", "unit_price" => "unit_price", "url" => "url"}.freeze
    end
    # #/components/schemas/Version
    class Version < UCP::Value
    end
    # #/components/schemas/VersionConstraint
    class VersionConstraint < UCP::Model
      def max
        read("max", nil, false)
      end
      def min
        read("min", nil, false)
      end
      FIELDS = {"max" => "max", "min" => "min"}.freeze
    end
    # #/components/schemas/WarningCode
    class WarningCode < UCP::Value
    end
  end
end

require 'helper'

module Mollie
  class UtilTest < Test::Unit::TestCase
    def test_extract_id
      links = {
        'customer' => {
          'href' => 'https://api.mollie.com/v2/customers/cst_4qqhO89gsT',
          'type' => 'application/hal+json'
        }
      }

      customer_id = Util.extract_id(links, 'customer')
      assert_equal 'cst_4qqhO89gsT', customer_id
    end

    def test_extract_id_missing_link
      links = {
        'customer' => {
          'href' => 'https://api.mollie.com/v2/customers/cst_4qqhO89gsT',
          'type' => 'application/hal+json'
        }
      }

      customer_id = Util.extract_id(links, 'unknown-resource')
      assert_nil customer_id
    end

    def test_camelize_keys_order_payment_options
      body = Util.camelize_keys(
        order_number: '1',
        payment: { webhook_url: 'https://example.com/hook', customer_id: 'cst_1', sequence_type: 'first' }
      )

      assert_equal(
        { 'orderNumber' => '1',
          'payment' => { 'webhookUrl' => 'https://example.com/hook', 'customerId' => 'cst_1', 'sequenceType' => 'first' } },
        body
      )
    end

    def test_camelize_keys_routing
      body = Util.camelize_keys(
        routing: [{ destination: { type: 'organization', organization_id: 'org_1' }, release_date: '2026-12-01' }]
      )

      assert_equal(
        { 'routing' => [{ 'destination' => { 'type' => 'organization', 'organizationId' => 'org_1' },
                          'releaseDate' => '2026-12-01' }] },
        body
      )
    end
  end
end

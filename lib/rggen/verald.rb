# frozen_string_literal: true

require_relative 'verald/version'
require_relative 'verald/utility'
require_relative 'verald/component'
require_relative 'verald/feature'
require_relative 'verald/factories'
require_relative 'verald/register_common'
require_relative 'verald/register_map/keyword_checker'

RgGen.setup_plugin :'rggen-verald' do |plugin|
  plugin.version RgGen::Verald::VERSION

  plugin.register_component :verald do
    component RgGen::Verald::Component,
              RgGen::Verald::ComponentFactory
    feature RgGen::Verald::Feature,
            RgGen::Verald::FeatureFactory
  end

  plugin.files [
    'verald/register_block/verald_ral_file',
    'verald/register_block/verald_ral_model',
    'verald/register_file/verald_ral_model',
    'verald/register/type',
    'verald/register/type/external',
    'verald/register/type/indirect',
    'verald/register/type/maskable',
    'verald/bit_field/type',
    'verald/bit_field/type/counter_rwc_rwhw_rws_rwtrg',
    'verald/bit_field/type/custom',
    'verald/bit_field/type/rof_rohw_rotrg',
    'verald/bit_field/type/row0trg_row1trg_rowo_rowotrg_w0trg_w1trg',
    'verald/bit_field/type/rwe_rwl',
    'verald/bit_field/type/verald_types',
    'verald/bit_field/type/wotrg'
  ]

  plugin.files [
    'verald/register_map/name'
  ]
end

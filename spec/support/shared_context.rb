# frozen_string_literal: true

RSpec.shared_context 'verald common' do
  include_context 'configuration common'
  include_context 'register map common'

  def build_verald_factory(builder)
    builder.build_factory(:output, :verald)
  end

  def create_verald(configuration = nil, &data_block)
    register_map =
      create_register_map(configuration) { register_block(&data_block) }
    @verald_factory[0] ||= build_verald_factory(RgGen.builder)
    @verald_factory[0].create(configuration || default_configuration, register_map)
  end

  def delete_verald_factory
    @verald_factory.clear
  end

  before(:all) do
    @verald_factory ||= []
  end
end

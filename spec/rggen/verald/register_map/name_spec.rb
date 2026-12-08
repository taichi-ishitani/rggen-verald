# frozen_string_literal: true

RSpec.describe 'register_map/name' do
  include_context 'clean-up builder'
  include_context 'register map common'

  before(:all) do
    RgGen.enable_all
  end

  ['match', 'type', 'loop', 'ref', 'self', 'Self', 'async'].each do |keyword|
    it "raises an error for a Rust keyword as a name: #{keyword}" do
      expect {
        create_register_map { register_block { name keyword; byte_size 256 } }
      }.to raise_source_error "rust keyword is not allowed for register block name: #{keyword}"

      expect {
        create_register_map do
          register_block do
            name 'block_0'; byte_size 256
            register_file { name keyword; offset_address 0x00; register { name 'register_0'; offset_address 0x00; bit_field { bit_assignment lsb: 0; type :rw; initial_value 0 } } }
          end
        end
      }.to raise_source_error "rust keyword is not allowed for register file name: #{keyword}"

      expect {
        create_register_map do
          register_block do
            name 'block_0'; byte_size 256
            register { name keyword; offset_address 0x00; bit_field { name 'bit_field_0'; bit_assignment lsb: 0; type :rw; initial_value 0 } }
          end
        end
      }.to raise_source_error "rust keyword is not allowed for register name: #{keyword}"

      expect {
        create_register_map do
          register_block do
            name 'block_0'; byte_size 256
            register { name 'register_0'; offset_address 0x00; bit_field { name keyword; bit_assignment lsb: 0; type :rw; initial_value 0 } }
          end
        end
      }.to raise_source_error "rust keyword is not allowed for bit field name: #{keyword}"
    end
  end
end

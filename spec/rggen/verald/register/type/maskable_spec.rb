# frozen_string_literal: true

RSpec.describe 'register/type/maskable' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.enable_all
  end

  let(:verald) do
    create_verald do
      name 'block_0'
      byte_size 256

      register do
        name 'register_0'
        offset_address 0x00
        type :maskable
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 16; type :rw; initial_value 0 }
      end

      register do
        name 'register_1'
        offset_address 0x10
        size [4]
        type :maskable
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :rw; initial_value 0 }
      end
    end
  end

  it "declares the register with RgGen's register type Maskable" do
    expect(verald.registers[0]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32, kind = rggen_verald_ral::Maskable)]
      pub struct Register0 {
          #[field(lsb = 0, width = 16, reset = 0x0000)]
          pub bit_field_0: verald::tb::ral::field_types::Rw,
      }
    CODE
    expect(verald.registers[1].ral_member).to eq <<~'CODE'.chomp
      #[addrmap(0x10, array = [4])]
      pub register_1: Register1,
    CODE
  end
end

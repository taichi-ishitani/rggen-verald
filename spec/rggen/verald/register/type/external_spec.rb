# frozen_string_literal: true

RSpec.describe 'register/type/external' do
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
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end

      register do
        name 'register_1'
        offset_address 0x40
        size [16]
        type :external
      end

      register do
        name 'register_2'
        offset_address 0x80
        size [32]
        type :external
      end
    end
  end

  let(:registers) do
    verald.registers
  end

  it 'generates no register model' do
    expect(registers[1]).not_to generate_code(:ral_model, :top_down, 'pub struct')
  end

  it 'is a type parameter of the block, bounded by Block and not integrated by default' do
    expect(registers[1].type_parameter).to eq 'Register1: verald::tb::ral::Block = verald::tb::ral::NullBlock'
    expect(registers[2].type_parameter).to eq 'Register2: verald::tb::ral::Block = verald::tb::ral::NullBlock'
    expect(registers[0].type_parameter).to be_nil
  end

  it 'places the register by its size' do
    expect(registers[1].ral_member).to eq <<~'CODE'.chomp
      #[addrmap(0x40, size = 0x40)]
      pub register_1: Register1,
    CODE
    expect(registers[2].ral_member).to eq <<~'CODE'.chomp
      #[addrmap(0x80, size = 0x80)]
      pub register_2: Register2,
    CODE
  end
end

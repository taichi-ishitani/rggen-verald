# frozen_string_literal: true

RSpec.describe 'register/type/indirect' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.enable_all
  end

  let(:registers) do
    verald = create_verald do
      name 'block_0'
      byte_size 256

      register do
        name 'register_0'
        offset_address 0x00
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        bit_field { name 'bit_field_1'; bit_assignment lsb: 8, width: 2; type :rw; initial_value 0 }
        bit_field { name 'bit_field_2'; bit_assignment lsb: 16, width: 4; type :rw; initial_value 0 }
      end

      register_file do
        name 'register_file_1'
        offset_address 0x10
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 2; type :rw; initial_value 0 }
        end
      end

      register do
        name 'register_2'
        offset_address 0x20
        type [:indirect, ['register_0.bit_field_0', 1]]
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end

      register do
        name 'register_3'
        offset_address 0x24
        size [2, 4]
        type [:indirect, ['register_0.bit_field_0', 0], 'register_0.bit_field_1', 'register_0.bit_field_2']
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end

      register_file do
        name 'register_file_4'
        offset_address 0x30
        register do
          name 'register_0'
          offset_address 0x00
          size [2]
          type [:indirect, 'register_file_1.register_0.bit_field_0', ['register_0.bit_field_2', 3]]
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
      end
    end
    verald.registers
  end

  it 'declares the register as an indirect register with its index fields' do
    expect(registers[2]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32, kind = indirect, block = Block0, ref(register_0.bit_field_0, 0x1))]
      pub struct Register2 {
          #[field(lsb = 0, width = 1, reset = 0x0)]
          pub bit_field_0: verald::tb::ral::field_types::Rw,
      }
    CODE
  end

  it 'gives the register its own array, the array indexes before the value indexes' do
    expect(registers[3]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32, kind = indirect, array = [2, 4], block = Block0, ref(register_0.bit_field_1), ref(register_0.bit_field_2), ref(register_0.bit_field_0, 0x0))]
      pub struct Register3 {
    CODE
    expect(registers[4]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32, kind = indirect, array = [2], block = super::Block0, ref(register_file_1.register_0.bit_field_0), ref(register_0.bit_field_2, 0x3))]
      pub struct Register0 {
    CODE
  end

  it 'places the register without its array' do
    expect(registers[3].ral_member).to eq <<~'CODE'.chomp
      #[addrmap(0x24)]
      pub register_3: Register3,
    CODE
  end

  it 'has references' do
    expect(registers[2].ral_refs?).to be true
    expect(registers[0].ral_refs?).to be false
  end
end

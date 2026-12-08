# frozen_string_literal: true

RSpec.describe 'register/type' do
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
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :rw; initial_value 0 }
        bit_field { name 'bit_field_1'; bit_assignment lsb: 8, width: 4; type :ro }
      end

      register do
        name 'register_1'
        offset_address 0x04
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :ro }
      end

      register do
        name 'register_2'
        offset_address 0x08
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :wo; initial_value 0 }
      end

      register do
        name 'register_3'
        offset_address 0x10
        size [2, 3]
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :rw; initial_value 0 }
      end

      register do
        name 'register_4'
        offset_address 0x30
        size [4, step: 8]
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :rw; initial_value 0 }
      end

      register do
        name 'register_5'
        offset_address 0x60
        bit_field { name 'bit_field_0'; bit_assignment lsb: 32, width: 4; type :rw; initial_value 0 }
      end

      register do
        name 'register_6'
        offset_address 0x80
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :reserved }
        bit_field { name 'bit_field_1'; bit_assignment lsb: 4, width: 4; type :rw; initial_value 0 }
      end

      register_file do
        name 'register_file_7'
        offset_address 0x90
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4; type :rw; initial_value 0 }
        end
      end
    end
  end

  let(:registers) do
    verald.registers
  end

  it 'declares the register model as a struct with #[reg]' do
    expect(registers[0]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32)]
      pub struct Register0 {
          #[field(lsb = 0, width = 4, reset = 0x0)]
          pub bit_field_0: verald::tb::ral::field_types::Rw,
          #[field(lsb = 8, width = 4, volatile)]
          pub bit_field_1: verald::tb::ral::field_types::Ro,
      }
    CODE
    expect(registers[3]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32)]
      pub struct Register3 {
          #[field(lsb = 0, width = 4, reset = 0x0)]
          pub bit_field_0: verald::tb::ral::field_types::Rw,
      }
    CODE
  end

  it 'gives the register its width' do
    expect(registers[5]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 64)]
      pub struct Register5 {
    CODE
  end

  it 'gives the register its rights, if it is read-only or write-only' do
    expect(registers[1]).to generate_code(:ral_model, :top_down, '#[reg(width = 32, rights = ro)]')
    expect(registers[2]).to generate_code(:ral_model, :top_down, '#[reg(width = 32, rights = wo)]')
  end

  it 'leaves out reserved bit fields' do
    expect(registers[6]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32)]
      pub struct Register6 {
          #[field(lsb = 4, width = 4, reset = 0x0)]
          pub bit_field_1: verald::tb::ral::field_types::Rw,
      }
    CODE
  end

  it 'names the register model by its own name' do
    expect(registers[7]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[reg(width = 32)]
      pub struct Register0 {
    CODE
  end

  describe '#ral_member' do
    it 'returns the member placing the register by #[addrmap], its type in the module of its register file' do
      expect(registers[0].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x00)]
        pub register_0: Register0,
      CODE
      expect(registers[7].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x00)]
        pub register_0: register_file_7::Register0,
      CODE
    end

    it 'gives an array register its dimensions, and its step if it is not the byte width' do
      expect(registers[3].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x10, array = [2, 3])]
        pub register_3: Register3,
      CODE
      expect(registers[4].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x30, step = 0x8, array = [4])]
        pub register_4: Register4,
      CODE
    end
  end
end

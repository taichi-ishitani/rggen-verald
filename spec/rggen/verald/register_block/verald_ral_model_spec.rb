# frozen_string_literal: true

RSpec.describe 'register_block/verald_ral_model' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.enable_all
  end

  def create_block(&body)
    create_verald(&body).register_blocks[0]
  end

  it 'declares the block model as a struct with #[block]' do
    block = create_block do
      name 'block_0'
      byte_size 256
      register do
        name 'register_0'
        offset_address 0x00
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end
      register_file do
        name 'register_file_1'
        offset_address 0x10
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
      end
    end

    expect(block).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[block]
      pub struct Block0 {
          #[addrmap(0x00)]
          pub register_0: Register0,
          #[addrmap(0x10)]
          pub register_file_1: RegisterFile1,
      }
    CODE
  end

  it 'gives the block a type parameter for each external register' do
    block = create_block do
      name 'block_0'
      byte_size 256
      register do
        name 'register_0'
        offset_address 0x00
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end
      register do
        name 'register_1'
        offset_address 0x04
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rwe; initial_value 0; reference 'register_0.bit_field_0' }
      end
      register do
        name 'register_2'
        offset_address 0x40
        size [16]
        type :external
      end
    end

    expect(block).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[block]
      pub struct Block0<Register2: verald::tb::ral::Block = verald::tb::ral::NullBlock> {
    CODE
    expect(block.registers[1]).to generate_code(:ral_model, :top_down, '#[reg(width = 32, block = Block0<_>)]')
  end

  it 'gives the parameters of several external registers to the block and its references' do
    block = create_block do
      name 'block_0'
      byte_size 256
      register do
        name 'register_0'
        offset_address 0x00
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rwe; initial_value 0; reference 'register_1.bit_field_0' }
      end
      register do
        name 'register_1'
        offset_address 0x04
        bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
      end
      register do
        name 'register_2'
        offset_address 0x40
        size [16]
        type :external
      end
      register do
        name 'register_3'
        offset_address 0x80
        size [32]
        type :external
      end
    end

    expect(block).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      #[block]
      pub struct Block0<Register2: verald::tb::ral::Block = verald::tb::ral::NullBlock, Register3: verald::tb::ral::Block = verald::tb::ral::NullBlock> {
          #[addrmap(0x00)]
          pub register_0: Register0,
    CODE
    expect(block.registers[0]).to generate_code(:ral_model, :top_down, '#[reg(width = 32, block = Block0<_, _>)]')
  end

end

# frozen_string_literal: true

RSpec.describe 'register_file/verald_ral_model' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.enable_all
  end

  let(:register_files) do
    verald = create_verald do
      name 'block_0'
      byte_size 256

      register_file do
        name 'register_file_0'
        offset_address 0x00
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
        register do
          name 'register_1'
          offset_address 0x04
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
      end

      register_file do
        name 'register_file_1'
        offset_address 0x10
        size [2, 2]
        register_file do
          name 'register_file_0'
          offset_address 0x00
          register do
            name 'register_0'
            offset_address 0x00
            bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rwe; initial_value 0; reference 'register_file_0.register_0.bit_field_0' }
          end
        end
      end

      register_file do
        name 'register_file_2'
        offset_address 0x40
        size [2, step: 16]
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
      end
    end
    verald.register_files
  end

  it 'puts the models of its children in the module named after it, and declares its own model with #[regfile]' do
    expect(register_files[0]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      pub mod register_file_0 {
          use verald::tb::ral::reg;

          #[reg(width = 32)]
          pub struct Register0 {
              #[field(lsb = 0, width = 1, reset = 0x0)]
              pub bit_field_0: verald::tb::ral::field_types::Rw,
          }

          #[reg(width = 32)]
          pub struct Register1 {
              #[field(lsb = 0, width = 1, reset = 0x0)]
              pub bit_field_0: verald::tb::ral::field_types::Rw,
          }
      }

      #[regfile]
      pub struct RegisterFile0 {
          #[addrmap(0x00)]
          pub register_0: register_file_0::Register0,
          #[addrmap(0x04)]
          pub register_1: register_file_0::Register1,
      }
    CODE
  end

  it 'nests the modules of nested register files, and gives the block through them when its registers have references' do
    expect(register_files[1]).to generate_code(:ral_model, :top_down, <<~'CODE'.chomp)
      pub mod register_file_1 {
          use verald::tb::ral::regfile;

          pub mod register_file_0 {
              use verald::tb::ral::reg;

              #[reg(width = 32, block = super::super::Block0)]
              pub struct Register0 {
                  #[field(lsb = 0, width = 1, reset = 0x0, ref(register_file_0.register_0.bit_field_0))]
                  pub bit_field_0: rggen_verald_ral::Rwe,
              }
          }

          #[regfile(block = super::Block0)]
          pub struct RegisterFile0 {
              #[addrmap(0x00)]
              pub register_0: register_file_0::Register0,
          }
      }

      #[regfile(block = Block0)]
      pub struct RegisterFile1 {
          #[addrmap(0x00)]
          pub register_file_0: register_file_1::RegisterFile0,
      }
    CODE
  end

  describe '#ral_member' do
    it 'returns the member placing the register file by #[addrmap]' do
      expect(register_files[0].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x00)]
        pub register_file_0: RegisterFile0,
      CODE
      expect(register_files[1].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x10, array = [2, 2])]
        pub register_file_1: RegisterFile1,
      CODE
    end

    it 'gives the step if it is not the span of its members' do
      expect(register_files[3].ral_member).to eq <<~'CODE'.chomp
        #[addrmap(0x40, step = 0x10, array = [2])]
        pub register_file_2: RegisterFile2,
      CODE
    end
  end
end

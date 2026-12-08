# frozen_string_literal: true

RSpec.describe 'bit_field/type' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.enable_all
  end

  def create_bit_fields(&body)
    configuration = create_configuration(enable_wide_register: true)
    create_verald(configuration, &body).bit_fields
  end

  describe 'field types' do
    let(:types) do
      {
        rw: 'verald::tb::ral::field_types::Rw', ro: 'verald::tb::ral::field_types::Ro', wo: 'verald::tb::ral::field_types::Wo',
        rc: 'verald::tb::ral::field_types::Rc', rs: 'verald::tb::ral::field_types::Rs',
        wrc: 'verald::tb::ral::field_types::Wrc', wrs: 'verald::tb::ral::field_types::Wrs',
        wc: 'verald::tb::ral::field_types::Wc', ws: 'verald::tb::ral::field_types::Ws',
        wsrc: 'verald::tb::ral::field_types::Wsrc', wcrs: 'verald::tb::ral::field_types::Wcrs',
        w1c: 'verald::tb::ral::field_types::W1c', w1s: 'verald::tb::ral::field_types::W1s', w1t: 'verald::tb::ral::field_types::W1t',
        w0c: 'verald::tb::ral::field_types::W0c', w0s: 'verald::tb::ral::field_types::W0s', w0t: 'verald::tb::ral::field_types::W0t',
        w1src: 'verald::tb::ral::field_types::W1src', w1crs: 'verald::tb::ral::field_types::W1crs',
        w0src: 'verald::tb::ral::field_types::W0src', w0crs: 'verald::tb::ral::field_types::W0crs',
        woc: 'verald::tb::ral::field_types::Woc', wos: 'verald::tb::ral::field_types::Wos',
        w1: 'verald::tb::ral::field_types::W1', wo1: 'verald::tb::ral::field_types::Wo1',
        counter: 'verald::tb::ral::field_types::Rw', rwc: 'verald::tb::ral::field_types::Rw', rwhw: 'verald::tb::ral::field_types::Rw',
        rws: 'verald::tb::ral::field_types::Rw', rwtrg: 'verald::tb::ral::field_types::Rw',
        rof: 'verald::tb::ral::field_types::Ro', rohw: 'verald::tb::ral::field_types::Ro', rotrg: 'verald::tb::ral::field_types::Ro',
        wotrg: 'verald::tb::ral::field_types::Wo',
        rowo: 'rggen_verald_ral::Rowo', rowotrg: 'rggen_verald_ral::Rowotrg',
        w0trg: 'rggen_verald_ral::W0trg', w1trg: 'rggen_verald_ral::W1trg',
        row0trg: 'rggen_verald_ral::Row0trg', row1trg: 'rggen_verald_ral::Row1trg',
        rwe: 'rggen_verald_ral::Rwe', rwl: 'rggen_verald_ral::Rwl'
      }
    end

    let(:bit_fields) do
      types = self.types.keys
      create_bit_fields do
        name 'block_0'
        byte_size 1024
        types.each_with_index do |type, i|
          register do
            name "register_#{i}"
            offset_address 4 * i
            bit_field do
              name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type type
              initial_value 0 unless [:ro, :rotrg, :row0trg, :row1trg, :w0trg, :w1trg].include?(type)
            end
          end
        end
      end
    end

    it 'declares each type of bit field with its field type' do
      types.each_value.with_index do |field_type, i|
        expect(bit_fields[i].ral_member).to end_with "pub bit_field_0: #{field_type},"
      end
    end
  end

  describe 'custom' do
    let(:bit_fields) do
      create_bit_fields do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :custom; initial_value 0 }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 1, width: 1; type [:custom, sw_read: :none, sw_write_once: true]; initial_value 0 }
          bit_field { name 'bit_field_2'; bit_assignment lsb: 2, width: 1; type [:custom, sw_read: :set, sw_write: :clear_0]; initial_value 0 }
          bit_field { name 'bit_field_3'; bit_assignment lsb: 3, width: 1; type [:custom, sw_read: :clear, sw_write: :toggle_1]; initial_value 0 }
          bit_field { name 'bit_field_4'; bit_assignment lsb: 4, width: 1; type [:custom, sw_write: :none] }
        end
      end
    end

    it "declares the bit field with RgGen's Custom given its accesses" do
      expect(bit_fields[0].ral_member).to end_with(
        'pub bit_field_0: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteDefault, false>,'
      )
      expect(bit_fields[1].ral_member).to end_with(
        'pub bit_field_1: rggen_verald_ral::Custom<rggen_verald_ral::ReadNone, rggen_verald_ral::WriteDefault, true>,'
      )
      expect(bit_fields[2].ral_member).to end_with(
        'pub bit_field_2: rggen_verald_ral::Custom<rggen_verald_ral::ReadSet, rggen_verald_ral::WriteClear0, false>,'
      )
      expect(bit_fields[3].ral_member).to end_with(
        'pub bit_field_3: rggen_verald_ral::Custom<rggen_verald_ral::ReadClear, rggen_verald_ral::WriteToggle1, false>,'
      )
      expect(bit_fields[4].ral_member).to end_with(
        'pub bit_field_4: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteNone, false>,'
      )
    end
  end

  describe '#[field]' do
    let(:bit_fields) do
      create_bit_fields do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 1 }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 4, width: 8; type :rw; initial_value 0xa }
          bit_field { name 'bit_field_2'; bit_assignment lsb: 12, width: 4; type :ro }
          bit_field { name 'bit_field_3'; bit_assignment lsb: 16, width: 2, sequence_size: 2; type :rw; initial_value 0 }
          bit_field { name 'bit_field_4'; bit_assignment lsb: 20, width: 2, sequence_size: 2, step: 4; type :rw; initial_value [1, 2] }
        end
        register do
          name 'register_1'
          offset_address 0x10
          size [2]
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 4, sequence_size: 2; type :rw; initial_value [[1, 2], [3, 4]] }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 8, width: 4, sequence_size: 2; type :rw; initial_value default: 5 }
        end
      end
    end

    it 'gives the bit field its LSB and width' do
      expect(bit_fields[0].ral_member).to eq <<~'CODE'.chomp
        #[field(lsb = 0, width = 1, reset = 0x1)]
        pub bit_field_0: verald::tb::ral::field_types::Rw,
      CODE
    end

    it 'gives the bit field its reset value, if it has one' do
      expect(bit_fields[1].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 4, width = 8, reset = 0x0a)]
      CODE
      expect(bit_fields[2].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 12, width = 4, volatile)]
      CODE
    end

    it 'gives a sequential bit field its array, and its step if it is not its width' do
      expect(bit_fields[3].ral_member).to start_with('#[field(lsb = 16, width = 2, array = [2], reset = 0x0)]')
      expect(bit_fields[4].ral_member).to start_with('#[field(lsb = 20, width = 2, step = 4, array = [2], reset = [0x1, 0x2])]')
    end

    it 'gives reset values for each element flattened over every level' do
      expect(bit_fields[5].ral_member).to start_with('#[field(lsb = 0, width = 4, array = [2], reset = [0x1, 0x2, 0x3, 0x4])]')
      expect(bit_fields[6].ral_member).to start_with('#[field(lsb = 8, width = 4, array = [2], reset = 0x5)]')
    end

    it 'gives a volatile bit field volatile' do
      bit_fields = create_bit_fields do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rc; initial_value 0 }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 1, width: 1; type :w1c; initial_value 0 }
          bit_field { name 'bit_field_2'; bit_assignment lsb: 2, width: 1; type :rw; initial_value 0 }
        end
      end
      expect(bit_fields[0].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 0, width = 1, reset = 0x0, volatile)]
      CODE
      expect(bit_fields[1].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 1, width = 1, reset = 0x0, volatile)]
      CODE
      expect(bit_fields[2].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 2, width = 1, reset = 0x0)]
      CODE
    end
  end

  describe 'references' do
    let(:verald) do
      create_verald do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 1, width: 2; type :rw; initial_value 0 }
        end
        register do
          name 'register_1'
          offset_address 0x04
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rwe; initial_value 0; reference 'register_0.bit_field_0' }
          bit_field { name 'bit_field_1'; bit_assignment lsb: 1, width: 1; type :rwl; initial_value 0; reference 'register_0.bit_field_1' }
          bit_field { name 'bit_field_2'; bit_assignment lsb: 2, width: 1; type :rwe; initial_value 0 }
          bit_field { name 'bit_field_3'; bit_assignment lsb: 3, width: 1; type :rc; initial_value 0; reference 'register_0.bit_field_0' }
        end
        register_file do
          name 'register_file_2'
          offset_address 0x10
          size [2]
          register do
            name 'register_0'
            offset_address 0x00
            size [2, 2]
            bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1, sequence_size: 2; type :rw; initial_value 0 }
          end
          register do
            name 'register_1'
            offset_address 0x10
            size [2, 2]
            bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1, sequence_size: 2; type :rwe; initial_value 0; reference 'register_file_2.register_0.bit_field_0' }
            bit_field { name 'bit_field_1'; bit_assignment lsb: 2, width: 1, sequence_size: 2; type :rwl; initial_value 0; reference 'register_0.bit_field_0' }
          end
        end
      end
    end

    let(:bit_fields) do
      verald.bit_fields
    end

    it 'gives RWE and RWL bit fields their references' do
      expect(bit_fields[2].ral_member).to eq <<~'CODE'.chomp
        #[field(lsb = 0, width = 1, reset = 0x0, ref(register_0.bit_field_0))]
        pub bit_field_0: rggen_verald_ral::Rwe,
      CODE
      expect(bit_fields[3].ral_member).to eq <<~'CODE'.chomp
        #[field(lsb = 1, width = 1, reset = 0x0, ref(register_0.bit_field_1))]
        pub bit_field_1: rggen_verald_ral::Rwl,
      CODE
    end

    it 'takes all the elements of each arrayed level in the path' do
      expect(bit_fields[7].ral_member).to eq <<~'CODE'.chomp
        #[field(lsb = 0, width = 1, array = [2], reset = 0x0, ref(register_file_2[..].register_0[..][..].bit_field_0[..]))]
        pub bit_field_0: rggen_verald_ral::Rwe,
      CODE
      expect(bit_fields[8].ral_member).to start_with('#[field(lsb = 2, width = 1, array = [2], reset = 0x0, ref(register_0.bit_field_0))]')
    end

    it 'gives no references to the other bit fields' do
      expect(bit_fields[4].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 2, width = 1, reset = 0x0, volatile)]
      CODE
      expect(bit_fields[5].ral_member).to start_with <<~'CODE'.chomp
        #[field(lsb = 3, width = 1, reset = 0x0, volatile)]
      CODE
      expect(bit_fields[4].ral_refs?).to be false
      expect(bit_fields[5].ral_refs?).to be false
    end

    it 'gives the block to the registers and register files with references' do
      expect(verald.registers[1]).to generate_code(:ral_model, :top_down, '#[reg(width = 32, block = Block0)]')
      expect(verald.registers[0]).to generate_code(:ral_model, :top_down, '#[reg(width = 32)]')
      expect(verald.register_files[0]).to generate_code(:ral_model, :top_down, '#[regfile(block = Block0)]')
    end
  end
end

# frozen_string_literal: true

RSpec.describe 'register_block/verald_ral_file' do
  include_context 'clean-up builder'
  include_context 'verald common'

  before(:all) do
    RgGen.define_simple_feature(:register_block, :protocol) do
      configuration { build {} }
    end
    RgGen.enable_all
  end

  after(:all) do
    RgGen.delete(:register_block, :protocol)
  end

  before do
    allow(FileUtils).to receive(:mkpath)
  end

  let(:configuration) do
    file = ['config.json', 'config.toml', 'config.yml'].sample
    path = File.join(RGGEN_SAMPLE_DIRECTORY, file)
    build_configuration_factory(RgGen.builder, false).create([path])
  end

  let(:register_map) do
    file_0 = ['block_0.rb', 'block_0.toml', 'block_0.yml'].sample
    file_1 = ['block_1.rb', 'block_1.toml', 'block_1.yml'].sample
    path = [file_0, file_1].map { |file| File.join(RGGEN_SAMPLE_DIRECTORY, file) }
    build_register_map_factory(RgGen.builder, false).create(configuration, path)
  end

  let(:verald) do
    build_verald_factory(RgGen.builder)
      .create(configuration, register_map).register_blocks
  end

  let(:expected_code) do
    ['block_0_ral.rs', 'block_1_ral.rs']
      .map { |file| File.binread(File.join(RGGEN_VERALD_ROOT, 'example', 'src', file)) }
  end

  describe 'use declarations' do
    let(:configuration) do
      create_configuration
    end

    def write_code(&body)
      register_map = create_register_map(configuration) { register_block(&body) }
      block = build_verald_factory(RgGen.builder).create(configuration, register_map).register_blocks[0]
      code = nil
      allow(File).to receive(:binwrite) { |_, content| code = content.to_s }
      block.write_file
      code
    end

    it 'skips rustfmt and imports the macros of Verald it uses alone' do
      code = write_code do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          bit_field { name 'bit_field_0'; bit_assignment lsb: 0, width: 1; type :rw; initial_value 0 }
        end
      end
      expect(code).to start_with "#![cfg_attr(rustfmt, rustfmt_skip)]\n\nuse verald::tb::ral::{block, reg};\n\n#[reg("

      code = write_code do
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
        end
      end
      expect(code).to start_with "#![cfg_attr(rustfmt, rustfmt_skip)]\n\nuse verald::tb::ral::{block, regfile};\n\npub mod register_file_0 {"

      code = write_code do
        name 'block_0'
        byte_size 256
        register do
          name 'register_0'
          offset_address 0x00
          size [16]
          type :external
        end
      end
      expect(code).to start_with "#![cfg_attr(rustfmt, rustfmt_skip)]\n\nuse verald::tb::ral::block;\n\n#[block]"
    end
  end

  it 'writes the register model of the block to <block>_ral.rs' do
    expect {
      verald[0].write_file('foo')
    }.to write_file match_string('foo/block_0_ral.rs'), expected_code[0]

    expect {
      verald[1].write_file('bar')
    }.to write_file match_string('bar/block_1_ral.rs'), expected_code[1]
  end
end

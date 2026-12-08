# frozen_string_literal: true

RgGen.define_list_item_feature(:register, :type, :indirect) do
  verald do
    kind 'indirect'

    def ral_refs?
      true
    end

    private

    def addrmap_arguments
      [offset_address]
    end

    def own_array_arguments
      register.array? && ["array = #{array_literal(register.array_size)}"] || []
    end

    def ref_arguments
      register.index_entries.zip(index_fields).map do |entry, field|
        path = field.full_name('.')
        if entry.value_index?
          "ref(#{path}, #{hex(entry.value, field.width)})"
        else
          "ref(#{path})"
        end
      end
    end

    def index_fields
      register.collect_index_fields(register_block.bit_fields)
    end
  end
end

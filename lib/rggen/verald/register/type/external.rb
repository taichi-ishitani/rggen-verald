# frozen_string_literal: true

RgGen.define_list_item_feature(:register, :type, :external) do
  verald do
    def ral_member
      ral_member_code(register.name, parameter_name)
    end

    def type_parameter
      "#{parameter_name}: verald::tb::ral::Block = verald::tb::ral::NullBlock"
    end

    def ral_refs?
      false
    end

    private

    def model?
      false
    end

    def parameter_name
      type_name(register.name)
    end

    def addrmap_arguments
      [offset_address, "size = #{hex(register.total_byte_size)}"]
    end
  end
end

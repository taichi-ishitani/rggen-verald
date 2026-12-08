# frozen_string_literal: true

RgGen.define_list_item_feature(:bit_field, :type, :custom) do
  verald do
    field_type do
      "rggen_verald_ral::Custom<#{sw_read}, #{sw_write}, #{bit_field.sw_write_once? && true || false}>"
    end

    private

    def sw_read
      "rggen_verald_ral::Read#{type_name(bit_field.sw_read.to_s)}"
    end

    def sw_write
      "rggen_verald_ral::Write#{type_name(bit_field.sw_write.to_s)}"
    end
  end
end

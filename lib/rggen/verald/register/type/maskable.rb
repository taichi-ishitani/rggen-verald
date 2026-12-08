# frozen_string_literal: true

RgGen.define_list_item_feature(:register, :type, :maskable) do
  verald do
    kind 'rggen_verald_ral::Maskable'
  end
end

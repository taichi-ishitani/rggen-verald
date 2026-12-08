# frozen_string_literal: true

module RgGen
  module Verald
    module Utility
      include Core::Utility::CodeUtility

      def create_blank_file(path)
        Core::Utility::CodeUtility::SourceFile.new(path)
      end

      private

      def hex(value, width = nil)
        if width
          print_width = ([1, value.bit_length, width].max + 3) / 4
          format('0x%0*x', print_width, value)
        else
          format('0x%x', value)
        end
      end

      def type_name(name)
        name.split('_').map { |word| word[0].upcase + word[1..] }.join
      end

      def array_literal(values)
        "[#{values.join(', ')}]"
      end

      def attribute(name, arguments)
        arguments.empty? && "#[#{name}]" || "#[#{name}(#{arguments.join(', ')})]"
      end

      # The `use` of Verald's macros the models of `component`'s children
      # take, besides `macros`.
      def macro_use(component, macros = [])
        children = component.children
        children.any? { |child| child.register? && child.type != :external } &&
          (macros += ['reg'])
        children.any?(&:register_file?) && (macros += ['regfile'])
        if macros.size == 1
          "use verald::tb::ral::#{macros.first};"
        else
          "use verald::tb::ral::{#{macros.join(', ')}};"
        end
      end

      def member_declaration(name, type)
        "pub #{name}: #{type},"
      end

      def struct_definition(attribute_code, name, members, parameters = [])
        code_block do |code|
          code << attribute_code << nl
          code << "pub struct #{name}"
          parameters.empty? || (code << "<#{parameters.join(', ')}>")
          wrap(code, ' {', '}') do
            members.empty? ||
              indent(code, 4) { members.each { |member| code << member << nl } }
          end
        end
      end
    end
  end
end

require 'aruba/cucumber'

# Cucumber substitutes example values into scenario outlines as replacement templates, so a
# backslash followed by a backtick in a value expands into the text before a match. Substitute
# values literally instead.
#
# TODO Remove this when a cucumber-core release allows Gherkin 43, which includes the fix.
# https://github.com/cucumber/gherkin/pull/697
module Gherkin
  module Pickles
    class Compiler
      def interpolate(name, variable_cells, value_cells)
        variable_cells.each_with_index do |variable_cell, index|
          name = name.gsub("<#{variable_cell.value}>") { value_cells[index].value }
        end

        name
      end
    end
  end
end

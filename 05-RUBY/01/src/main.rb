# Единая точка входа для слайдов 6–17.
# Каждый пример запускается в отдельном процессе.
require "rbconfig"

files = %w[
  06_hello 07_types 08_operations 09_conversion
  10_scope 11_objects 12_methods 13_arguments
  14_return_values 15_recursion 16_blocks 17_closures
]

files.each do |name|
  puts "\n########## #{name} ##########\n\n"
  $stdout.flush
  system(RbConfig.ruby, File.join(__dir__, "#{name}.rb"), exception: true)
end

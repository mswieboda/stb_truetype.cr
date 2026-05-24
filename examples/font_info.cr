require "../src/stb_truetype"

def main
  font_path = "examples/assets/Roboto-Regular.ttf"
  puts "Loading font from #{font_path}..."

  unless File.exists?(font_path)
    puts "Error: Font file not found at #{font_path}"
    exit 1
  end

  # Read font file data
  font_data = File.read(font_path).to_slice

  # Initialize FontInfo struct
  info = LibSTBTrueType::FontInfo.new
  if LibSTBTrueType.init_font(pointerof(info), font_data.to_unsafe, 0) == 0
    puts "Error: Failed to initialize font."
    exit 1
  end
  puts "Font initialized successfully!"

  # Query Global Vertical Metrics (unscaled design units)
  LibSTBTrueType.get_font_v_metrics(pointerof(info), out ascent, out descent, out line_gap)
  puts "\n--- Global Vertical Metrics (Design Units) ---"
  puts "Ascent:   #{ascent}"
  puts "Descent:  #{descent}"
  puts "Line Gap: #{line_gap}"

  # Get scale factor for a specific pixel height (e.g., 32px)
  target_pixel_height = 32.0f32
  scale = LibSTBTrueType.scale_for_pixel_height(pointerof(info), target_pixel_height)
  puts "\nScale factor for #{target_pixel_height}px height: #{scale}"
  puts "Scaled Ascent:  #{(ascent.to_f32 * scale).round(2)}px"
  puts "Scaled Descent: #{(descent.to_f32 * scale).round(2)}px"

  # Query Glyph Horizontal Metrics
  puts "\n--- Character Metrics ---"
  ['A', 'g', ' '].each do |char|
    LibSTBTrueType.get_codepoint_h_metrics(pointerof(info), char.ord, out advance, out lsb)
    LibSTBTrueType.get_codepoint_bitmap_box(pointerof(info), char.ord, scale, scale, out x0, out y0, out x1, out y1)
    
    puts "Character '#{char == ' ' ? "Space" : char}' (Unicode #{char.ord}):"
    puts "  Raw Advance Width: #{advance} (Scaled: #{(advance.to_f32 * scale).round(2)}px)"
    puts "  Raw Left Side Bearing: #{lsb} (Scaled: #{(lsb.to_f32 * scale).round(2)}px)"
    puts "  Pixel Bounding Box: [#{x0}, #{y0}] to [#{x1}, #{y1}] (Size: #{x1 - x0}x#{y1 - y0})"
  end

  # Query Kerning Pair (e.g., 'A' and 'V')
  puts "\n--- Kerning Pair Metrics ---"
  glyph_a = LibSTBTrueType.find_glyph_index(pointerof(info), 'A'.ord)
  glyph_v = LibSTBTrueType.find_glyph_index(pointerof(info), 'V'.ord)

  if glyph_a != 0 && glyph_v != 0
    raw_kern = LibSTBTrueType.get_glyph_kern_advance(pointerof(info), glyph_a, glyph_v)
    puts "Kerning for 'A' -> 'V' pair:"
    puts "  Glyph IDs: 'A' => #{glyph_a}, 'V' => #{glyph_v}"
    puts "  Raw Kerning Advance: #{raw_kern} (Scaled: #{(raw_kern.to_f32 * scale).round(2)}px)"
  else
    puts "Warning: Could not find glyph indexes for 'A' or 'V'."
  end
end

main

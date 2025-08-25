-- test_install.lua
-- Simple test script to verify cppnight.nvim installation

local function test_colorscheme()
  print("Testing cppnight.nvim installation...")
  
  -- Test 1: Check if modules can be loaded
  local ok, cppnight = pcall(require, 'cppnight')
  if not ok then
    print("❌ Error: Could not load cppnight module")
    print("Error: " .. tostring(cppnight))
    return false
  end
  print("✅ cppnight module loaded successfully")
  
  -- Test 2: Check if palette can be loaded
  local ok_palette, palette = pcall(require, 'cppnight.palette')
  if not ok_palette then
    print("❌ Error: Could not load cppnight.palette module")
    return false
  end
  print("✅ Palette module loaded successfully")
  
  -- Test 3: Check if colors are defined
  local colors = palette.colors
  if not colors or not colors.bg or not colors.fg then
    print("❌ Error: Color palette not properly defined")
    return false
  end
  print("✅ Color palette properly defined")
  
  -- Test 4: Test colorscheme setup
  local setup_ok, setup_err = pcall(cppnight.setup)
  if not setup_ok then
    print("❌ Error: Could not setup colorscheme")
    print("Error: " .. tostring(setup_err))
    return false
  end
  print("✅ Colorscheme setup successful")
  
  -- Test 5: Test colorscheme loading
  local load_ok, load_err = pcall(function()
    vim.cmd("colorscheme cppnight")
  end)
  if not load_ok then
    print("❌ Error: Could not load colorscheme")
    print("Error: " .. tostring(load_err))
    return false
  end
  print("✅ Colorscheme loaded successfully")
  
  -- Test 6: Check if colorscheme is active
  if vim.g.colors_name ~= "cppnight" then
    print("❌ Error: Colorscheme not active")
    return false
  end
  print("✅ Colorscheme is active")
  
  print("\n🎉 All tests passed! cppnight.nvim is working correctly.")
  return true
end

-- Run the test
test_colorscheme()
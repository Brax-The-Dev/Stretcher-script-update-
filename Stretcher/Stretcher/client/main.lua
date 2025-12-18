local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
nearAmbo = false
L0_1 = NativeUI
L0_1 = L0_1.CreatePool
L0_1 = L0_1()
L1_1 = NativeUI
L1_1 = L1_1.CreateMenu
L2_1 = "Stretcher"
L3_1 = "Code5Mods Menu"
L4_1 = 1420
L5_1 = 0
L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
L3_1 = L0_1
L2_1 = L0_1.AddSubMenu
L4_1 = L1_1
L5_1 = "~b~Customization Menu"
L6_1 = "Modify Stretcher Addons"
L7_1 = 1420
L8_1 = 0
L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
L4_1 = L0_1
L3_1 = L0_1.AddSubMenu
L5_1 = L1_1
L6_1 = "~b~Custom Emotes"
L7_1 = "Use your custom emotes"
L8_1 = 1420
L9_1 = 0
L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
L5_1 = L0_1
L4_1 = L0_1.AddSubMenu
L6_1 = L2_1
L7_1 = "~b~Sheet Color"
L8_1 = "Modify Sheet Color"
L9_1 = 1420
L10_1 = 0
L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
L6_1 = L0_1
L5_1 = L0_1.AddSubMenu
L7_1 = L1_1
L8_1 = "~b~AI Menu"
L9_1 = "AI Interaction Menu"
L10_1 = 1420
L11_1 = 0
L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
L7_1 = L0_1
L6_1 = L0_1.Add
L8_1 = L1_1
L6_1(L7_1, L8_1)
L7_1 = L0_1
L6_1 = L0_1.RefreshIndex
L6_1(L7_1)
L7_1 = L0_1
L6_1 = L0_1.MouseControlsEnabled
L8_1 = false
L6_1(L7_1, L8_1)
L7_1 = L0_1
L6_1 = L0_1.ControlDisablingEnabled
L8_1 = false
L6_1(L7_1, L8_1)
L6_1 = CreateThread
function L7_1()
  local L0_2, L1_2
  while true do
    L0_2 = Wait
    L1_2 = 3
    L0_2(L1_2)
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.ProcessMenus
    L0_2(L1_2)
  end
end
L6_1(L7_1)
L6_1 = {}
L7_1 = "toggle_sides"
L8_1 = "toggle_seat"
L9_1 = "toggle_Defib"
L10_1 = "toggle_sheet"
L11_1 = "toggle_backpack"
L12_1 = "toggle_helmet"
L13_1 = "toggle_traumabag"
L14_1 = "toggle_o2tank"
L6_1[1] = L7_1
L6_1[2] = L8_1
L6_1[3] = L9_1
L6_1[4] = L10_1
L6_1[5] = L11_1
L6_1[6] = L12_1
L6_1[7] = L13_1
L6_1[8] = L14_1
L7_1 = Config
L7_1 = L7_1.Customization
L8_1 = ipairs
L9_1 = L6_1
L8_1, L9_1, L10_1, L11_1 = L8_1(L9_1)
for L12_1, L13_1 in L8_1, L9_1, L10_1, L11_1 do
  L14_1 = L7_1[L13_1]
  L15_1 = NativeUI
  L15_1 = L15_1.CreateItem
  L16_1 = L14_1
  L17_1 = "Customize Stretcher"
  L15_1 = L15_1(L16_1, L17_1)
  L17_1 = L2_1
  L16_1 = L2_1.AddItem
  L18_1 = L15_1
  L16_1(L17_1, L18_1)
end
function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = setCustomization
  L4_2 = A2_2 - 1
  L3_2(L4_2)
end
L2_1.OnItemSelect = L8_1
function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = GetClosestVehicle
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = 3.0
  L4_2 = GetHashKey
  L5_2 = "c5m-stretcher"
  L4_2 = L4_2(L5_2)
  L5_2 = 70
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = DoesEntityExist
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    if 1 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 10
      L2_2 = L2_2(L3_2, L4_2)
      if 1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 10
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 10
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 10
          L5_2 = 1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 2 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      if 0 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 0
        L5_2 = 1
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 0
        L2_2 = L2_2(L3_2, L4_2)
        if 1 ~= L2_2 then
          L2_2 = GetVehicleMod
          L3_2 = L1_2
          L4_2 = 0
          L2_2 = L2_2(L3_2, L4_2)
        end
        if 2 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 0
          L5_2 = 0
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 3 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      if 1 ~= L2_2 then
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 0
        L2_2 = L2_2(L3_2, L4_2)
        if 2 ~= L2_2 then
          goto lbl_118
        end
      end
      L2_2 = SetVehicleMod
      L3_2 = L1_2
      L4_2 = 1
      L5_2 = -1
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      if 2 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 0
        L5_2 = 1
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 0
        L2_2 = L2_2(L3_2, L4_2)
        if 1 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 0
          L5_2 = 2
          L2_2(L3_2, L4_2, L5_2)
          goto lbl_277
          ::lbl_118::
          L2_2 = GetVehicleMod
          L3_2 = L1_2
          L4_2 = 0
          L2_2 = L2_2(L3_2, L4_2)
          if 0 == L2_2 then
            L2_2 = GetVehicleMod
            L3_2 = L1_2
            L4_2 = 1
            L2_2 = L2_2(L3_2, L4_2)
            if -1 == L2_2 then
              L2_2 = SetVehicleMod
              L3_2 = L1_2
              L4_2 = 1
              L5_2 = 0
              L2_2(L3_2, L4_2, L5_2)
            else
              L2_2 = GetVehicleMod
              L3_2 = L1_2
              L4_2 = 1
              L2_2 = L2_2(L3_2, L4_2)
              if 0 == L2_2 then
                L2_2 = SetVehicleMod
                L3_2 = L1_2
                L4_2 = 1
                L5_2 = -1
                L2_2(L3_2, L4_2, L5_2)
              end
            end
          end
        end
      end
    elseif 4 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 3
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 3
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 3
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 3
          L5_2 = -1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 5 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 4
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 4
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 4
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 4
          L5_2 = -1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 6 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 2
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 2
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 2
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 2
          L5_2 = -1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 7 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 34
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 34
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 34
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 34
          L5_2 = -1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    elseif 8 == A0_2 then
      L2_2 = GetVehicleMod
      L3_2 = L1_2
      L4_2 = 6
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = SetVehicleMod
        L3_2 = L1_2
        L4_2 = 6
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      else
        L2_2 = GetVehicleMod
        L3_2 = L1_2
        L4_2 = 6
        L2_2 = L2_2(L3_2, L4_2)
        if 0 == L2_2 then
          L2_2 = SetVehicleMod
          L3_2 = L1_2
          L4_2 = 6
          L5_2 = -1
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    end
  end
  ::lbl_277::
end
setCustomization = L8_1
L8_1 = {}
L9_1 = "White"
L10_1 = "Gray"
L11_1 = "Blue"
L12_1 = "Green"
L13_1 = "Yellow"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L8_1[5] = L13_1
L9_1 = ipairs
L10_1 = L8_1
L9_1, L10_1, L11_1, L12_1 = L9_1(L10_1)
for L13_1, L14_1 in L9_1, L10_1, L11_1, L12_1 do
  L15_1 = NativeUI
  L15_1 = L15_1.CreateItem
  L16_1 = L14_1
  L17_1 = "Equip this style"
  L15_1 = L15_1(L16_1, L17_1)
  L17_1 = L4_1
  L16_1 = L4_1.AddItem
  L18_1 = L15_1
  L16_1(L17_1, L18_1)
  function L16_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2
    L3_2 = setStyleColor
    L4_2 = A2_2
    L3_2(L4_2)
  end
  L4_1.OnItemSelect = L16_1
end
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = GetClosestVehicle
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = 3.0
  L4_2 = GetHashKey
  L5_2 = "c5m-stretcher"
  L4_2 = L4_2(L5_2)
  L5_2 = 70
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if 1 == A0_2 then
    L2_2 = SetVehicleCustomPrimaryColour
    L3_2 = L1_2
    L4_2 = 150
    L5_2 = 150
    L6_2 = 150
    L2_2(L3_2, L4_2, L5_2, L6_2)
  elseif 2 == A0_2 then
    L2_2 = SetVehicleCustomPrimaryColour
    L3_2 = L1_2
    L4_2 = 75
    L5_2 = 75
    L6_2 = 75
    L2_2(L3_2, L4_2, L5_2, L6_2)
  elseif 3 == A0_2 then
    L2_2 = SetVehicleCustomPrimaryColour
    L3_2 = L1_2
    L4_2 = 122
    L5_2 = 158
    L6_2 = 180
    L2_2(L3_2, L4_2, L5_2, L6_2)
  elseif 4 == A0_2 then
    L2_2 = SetVehicleCustomPrimaryColour
    L3_2 = L1_2
    L4_2 = 82
    L5_2 = 148
    L6_2 = 120
    L2_2(L3_2, L4_2, L5_2, L6_2)
  elseif 5 == A0_2 then
    L2_2 = SetVehicleCustomPrimaryColour
    L3_2 = L1_2
    L4_2 = 235
    L5_2 = 213
    L6_2 = 137
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end
setStyleColor = L9_1
L9_1 = Config
L9_1 = L9_1.Emotes1
L9_1 = L9_1.animationName
customEmote1 = L9_1
L9_1 = Config
L9_1 = L9_1.Emotes2
L9_1 = L9_1.animationName
customEmote2 = L9_1
L9_1 = Config
L9_1 = L9_1.Emotes3
L9_1 = L9_1.animationName
customEmote3 = L9_1
L9_1 = Config
L9_1 = L9_1.Emotes4
L9_1 = L9_1.animationName
customEmote4 = L9_1
L9_1 = Config
L9_1 = L9_1.Emotes5
L9_1 = L9_1.animationName
customEmote5 = L9_1
L9_1 = {}
L10_1 = customEmote1
L11_1 = customEmote2
L12_1 = customEmote3
L13_1 = customEmote4
L14_1 = customEmote5
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L9_1[4] = L13_1
L9_1[5] = L14_1
L10_1 = ipairs
L11_1 = L9_1
L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1)
for L14_1, L15_1 in L10_1, L11_1, L12_1, L13_1 do
  L16_1 = NativeUI
  L16_1 = L16_1.CreateItem
  L17_1 = L15_1
  L18_1 = "Interact with Stretcher"
  L16_1 = L16_1(L17_1, L18_1)
  L18_1 = L3_1
  L17_1 = L3_1.AddItem
  L19_1 = L16_1
  L17_1(L18_1, L19_1)
  function L17_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2
    L3_2 = setCustomAnimation
    L4_2 = A2_2
    L3_2(L4_2)
  end
  L3_1.OnItemSelect = L17_1
end
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = GetClosestVehicle
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L3_2 = 3.0
  L4_2 = GetHashKey
  L5_2 = "c5m-stretcher"
  L4_2 = L4_2(L5_2)
  L5_2 = 70
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if 1 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = 0.0
    L7_2 = Config
    L7_2 = L7_2.Emotes1
    L7_2 = L7_2.offsetX
    L8_2 = Config
    L8_2 = L8_2.Emotes1
    L8_2 = L8_2.offsetY
    L9_2 = Config
    L9_2 = L9_2.Emotes1
    L9_2 = L9_2.offsetZ
    L10_2 = 0.0
    L11_2 = 180.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = Config
    L3_2 = L3_2.Emotes1
    L3_2 = L3_2.animationDictionary
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = Config
    L4_2 = L4_2.Emotes1
    L4_2 = L4_2.animationDictionary
    L5_2 = Config
    L5_2 = L5_2.Emotes1
    L5_2 = L5_2.animationClip
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 4 == A0_2 then
  end
  while true do
    L2_2 = IsEntityAttachedToEntity
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      break
    end
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 5
    L2_2(L3_2)
    L2_2 = hintToDisplay
    L3_2 = Config
    L3_2 = L3_2.Language
    L3_2 = L3_2.dismount
    L2_2(L3_2)
    L2_2 = IsControlJustPressed
    L3_2 = 0
    L4_2 = Config
    L4_2 = L4_2.Control
    L4_2 = L4_2.dismount
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = DetachEntity
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = true
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = table
      L2_2 = L2_2.unpack
      L3_2 = GetEntityCoords
      L4_2 = L1_2
      L3_2 = L3_2(L4_2)
      L4_2 = GetEntityForwardVector
      L5_2 = L1_2
      L4_2 = L4_2(L5_2)
      L4_2 = L4_2 * 2.4
      L3_2 = L3_2 + L4_2
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      L5_2 = SetEntityCoords
      L6_2 = GetPlayerPed
      L7_2 = -1
      L6_2 = L6_2(L7_2)
      L7_2 = L2_2
      L8_2 = L3_2
      L9_2 = L4_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = FixVehicleWindow
      L6_2 = L1_2
      L7_2 = 1
      L5_2(L6_2, L7_2)
    end
  end
end
setCustomAnimation = L10_1
L10_1 = {}
L11_1 = "lie_down"
L12_1 = "lie_downRelaxed"
L13_1 = "sit_up1"
L14_1 = "sit_left"
L15_1 = "sit_right"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1
L11_1 = Config
L11_1 = L11_1.Interaction
L12_1 = ipairs
L13_1 = L10_1
L12_1, L13_1, L14_1, L15_1 = L12_1(L13_1)
for L16_1, L17_1 in L12_1, L13_1, L14_1, L15_1 do
  L18_1 = L11_1[L17_1]
  L19_1 = NativeUI
  L19_1 = L19_1.CreateItem
  L20_1 = L18_1
  L21_1 = "Interact with Stretcher"
  L19_1 = L19_1(L20_1, L21_1)
  L21_1 = L1_1
  L20_1 = L1_1.AddItem
  L22_1 = L19_1
  L20_1(L21_1, L22_1)
  function L20_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2
    L3_2 = setAnimation
    L4_2 = A2_2 - 1
    L3_2(L4_2)
  end
  L1_1.OnItemSelect = L20_1
end
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = GetClosestVehicle
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L3_2 = 3.0
  L4_2 = GetHashKey
  L5_2 = "c5m-stretcher"
  L4_2 = L4_2(L5_2)
  L5_2 = 70
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if 3 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = 0.0
    L7_2 = 0.15
    L8_2 = 1.1
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 180.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = "savecouch@"
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = "savecouch@"
    L5_2 = "t_sleep_loop_couch"
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 4 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = -0.1
    L7_2 = 0.2
    L8_2 = 0.9
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 180.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = "savecountryside@"
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = "savecountryside@"
    L5_2 = "m_sleep_loop_countryside"
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 5 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = 0.0
    L7_2 = 0.2
    L8_2 = 1.5
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 180.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = "amb@world_human_stupor@male_looking_left@base"
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = "amb@world_human_stupor@male_looking_left@base"
    L5_2 = "base"
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 6 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = 0.0
    L7_2 = -0.5
    L8_2 = 0.75
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 270.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = "missheist_jewelleadinout"
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = "missheist_jewelleadinout"
    L5_2 = "jh_int_outro_loop_b"
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 7 == A0_2 then
    L2_2 = AttachEntityToEntity
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2
    L5_2 = GetPlayerPed
    L6_2 = -1
    L5_2 = L5_2(L6_2)
    L6_2 = 0.0
    L7_2 = -0.5
    L8_2 = 0.75
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 90.0
    L12_2 = 0.0
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L17_2 = 2
    L18_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = LoadAnim
    L3_2 = "missheist_jewelleadinout"
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = "missheist_jewelleadinout"
    L5_2 = "jh_int_outro_loop_b"
    L6_2 = 8.0
    L7_2 = 8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  elseif 8 == A0_2 then
    L2_2 = print
    L3_2 = "cpr"
    L2_2(L3_2)
  end
  while true do
    L2_2 = IsEntityAttachedToEntity
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      break
    end
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 5
    L2_2(L3_2)
    L2_2 = hintToDisplay
    L3_2 = Config
    L3_2 = L3_2.Language
    L3_2 = L3_2.dismount
    L2_2(L3_2)
    L2_2 = IsControlJustPressed
    L3_2 = 0
    L4_2 = Config
    L4_2 = L4_2.Control
    L4_2 = L4_2.dismount
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = DetachEntity
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = true
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = table
      L2_2 = L2_2.unpack
      L3_2 = GetEntityCoords
      L4_2 = L1_2
      L3_2 = L3_2(L4_2)
      L4_2 = GetEntityForwardVector
      L5_2 = L1_2
      L4_2 = L4_2(L5_2)
      L4_2 = L4_2 * 2.4
      L3_2 = L3_2 + L4_2
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      L5_2 = SetEntityCoords
      L6_2 = GetPlayerPed
      L7_2 = -1
      L6_2 = L6_2(L7_2)
      L7_2 = L2_2
      L8_2 = L3_2
      L9_2 = L4_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = FixVehicleWindow
      L6_2 = L1_2
      L7_2 = 1
      L5_2(L6_2, L7_2)
    end
  end
end
setAnimation = L12_1
L12_1 = {}
L13_1 = "pickup_closest"
L14_1 = "empty_stretcher"
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = Config
L13_1 = L13_1.ai
L14_1 = ipairs
L15_1 = L12_1
L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1)
for L18_1, L19_1 in L14_1, L15_1, L16_1, L17_1 do
  L20_1 = L13_1[L19_1]
  L21_1 = NativeUI
  L21_1 = L21_1.CreateItem
  L22_1 = L20_1
  L23_1 = "Interact with AI within 5m radius"
  L21_1 = L21_1(L22_1, L23_1)
  L23_1 = L5_1
  L22_1 = L5_1.AddItem
  L24_1 = L21_1
  L22_1(L23_1, L24_1)
  function L22_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2
    L3_2 = setAI
    L4_2 = A2_2
    L3_2(L4_2)
  end
  L5_1.OnItemSelect = L22_1
end
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  if 1 == A0_2 then
    L1_2 = GetClosestVehicle
    L2_2 = GetEntityCoords
    L3_2 = PlayerPedId
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L3_2()
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L3_2 = 3.0
    L4_2 = GetHashKey
    L5_2 = "c5m-stretcher"
    L4_2 = L4_2(L5_2)
    L5_2 = 70
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L2_2 = GetEntityCoords
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = FindClosestDeadPed
    L3_2, L4_2 = L3_2()
    if nil ~= L3_2 and L4_2 <= 5.0 then
      L5_2 = GetDistanceBetweenCoords
      L6_2 = GetEntityCoords
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      L7_2 = L2_2
      L8_2 = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 <= 5.0 then
        L5_2 = ClearPedTasksImmediately
        L6_2 = L3_2
        L5_2(L6_2)
        L5_2 = ResurrectPed
        L6_2 = L3_2
        L5_2(L6_2)
        L5_2 = GetEntityMaxHealth
        L6_2 = L3_2
        L5_2 = L5_2(L6_2)
        L6_2 = SetEntityHealth
        L7_2 = L3_2
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        L6_2 = ClearPedTasksImmediately
        L7_2 = L3_2
        L6_2(L7_2)
        L6_2 = ClearPedBloodDamage
        L7_2 = L3_2
        L6_2(L7_2)
        L6_2 = AttachEntityToEntity
        L7_2 = L3_2
        L8_2 = L1_2
        L9_2 = 0.7
        L10_2 = 0
        L11_2 = 0.0
        L11_2 = -L11_2
        L12_2 = 1.5
        L13_2 = 180.0
        L14_2 = 180.0
        L15_2 = -1.0
        L16_2 = 0.0
        L17_2 = false
        L18_2 = false
        L19_2 = true
        L20_2 = true
        L21_2 = 2
        L22_2 = true
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        L6_2 = LoadAnim
        L7_2 = "anim@gangops@morgue@table@"
        L6_2(L7_2)
        L6_2 = TaskPlayAnim
        L7_2 = L3_2
        L8_2 = "anim@gangops@morgue@table@"
        L9_2 = "body_search"
        L10_2 = 8.0
        L11_2 = 8.0
        L12_2 = -1
        L13_2 = 1
        L14_2 = 0
        L15_2 = false
        L16_2 = false
        L17_2 = false
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L6_2 = FreezeEntityPosition
        L7_2 = L3_2
        L6_2(L7_2)
      end
    end
  elseif 2 == A0_2 then
    L1_2 = GetClosestVehicle
    L2_2 = GetEntityCoords
    L3_2 = PlayerPedId
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L3_2()
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L3_2 = 3.0
    L4_2 = GetHashKey
    L5_2 = "c5m-stretcher"
    L4_2 = L4_2(L5_2)
    L5_2 = 70
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L2_2 = GetEntityCoords
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = FindClosestAlivePed
    L3_2, L4_2 = L3_2()
    if nil ~= L3_2 and L4_2 <= 2.0 then
      L5_2 = DeleteEntity
      L6_2 = L3_2
      L5_2(L6_2)
    end
  end
end
setAI = L14_1
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = nil
  L1_2 = -1
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = ipairs
  L4_2 = GetGamePool
  L5_2 = "CPed"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = IsEntityDead
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = GetEntityCoords
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L9_2 = L2_2 - L9_2
        L9_2 = #L9_2
        if -1 == L1_2 or L1_2 > L9_2 then
          L10_2 = L8_2
          L1_2 = L9_2
          L0_2 = L10_2
        end
      end
    end
  end
  L3_2 = L0_2
  L4_2 = L1_2
  return L3_2, L4_2
end
FindClosestDeadPed = L14_1
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = nil
  L1_2 = -1
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = ipairs
  L4_2 = GetGamePool
  L5_2 = "CPed"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = IsEntityAttachedToAnyVehicle
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = GetEntityCoords
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L9_2 = L2_2 - L9_2
        L9_2 = #L9_2
        if -1 == L1_2 or L1_2 > L9_2 then
          L10_2 = L8_2
          L1_2 = L9_2
          L0_2 = L10_2
        end
      end
    end
  end
  L3_2 = L0_2
  L4_2 = L1_2
  return L3_2, L4_2
end
FindClosestAlivePed = L14_1
function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = GetGamePool
  L4_2 = "CVehicle"
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = A2_2
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = GetEntityModel
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    if L12_2 == A1_2 then
      L12_2 = GetEntityCoords
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      L13_2 = A0_2 - L12_2
      L13_2 = #L13_2
      if L5_2 > L13_2 then
        L4_2 = L11_2
        L5_2 = L13_2
      end
    end
  end
  return L4_2
end
GetClosestVehicleOfType = L14_1
L14_1 = Citizen
L14_1 = L14_1.CreateThread
function L15_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  while true do
    L0_2 = 2000
    L1_2 = GetEntityCoords
    L2_2 = GetPlayerPed
    L3_2 = -1
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2 = GetClosestVehicle
    L3_2 = L1_2
    L4_2 = 3.0
    L5_2 = GetHashKey
    L6_2 = "c5m-stretcher"
    L5_2 = L5_2(L6_2)
    L6_2 = 30
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L3_2 = DoesEntityExist
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L0_2 = 5
      L3_2 = GetEntityCoords
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = GetOffsetFromEntityInWorldCoords
      L5_2 = L2_2
      L6_2 = 0
      L7_2 = -1.6
      L8_2 = 0.7
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L5_2 = GetDistanceBetweenCoords
      L6_2 = L1_2
      L7_2 = L3_2
      L8_2 = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = 1.5
      if L5_2 <= L6_2 then
        L5_2 = GetDistanceBetweenCoords
        L6_2 = L1_2
        L7_2 = L4_2
        L8_2 = true
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = 0.5
        if L5_2 > L6_2 then
          L5_2 = L0_1
          L6_2 = L5_2
          L5_2 = L5_2.IsAnyMenuOpen
          L5_2 = L5_2(L6_2)
          if false == L5_2 then
            L5_2 = IsPedInAnyVehicle
            L6_2 = GetPlayerPed
            L7_2 = -1
            L6_2 = L6_2(L7_2)
            L7_2 = false
            L5_2 = L5_2(L6_2, L7_2)
            if false == L5_2 then
              L5_2 = hintToDisplay
              L6_2 = Config
              L6_2 = L6_2.Language
              L6_2 = L6_2.menu_prompt
              L5_2(L6_2)
              L5_2 = IsControlJustPressed
              L6_2 = 0
              L7_2 = Config
              L7_2 = L7_2.Control
              L7_2 = L7_2.menu_prompt
              L5_2 = L5_2(L6_2, L7_2)
              if L5_2 then
                L5_2 = L1_1
                L6_2 = L5_2
                L5_2 = L5_2.Visible
                L7_2 = L1_1
                L8_2 = L7_2
                L7_2 = L7_2.Visible
                L7_2 = L7_2(L8_2)
                L7_2 = not L7_2
                L5_2(L6_2, L7_2)
              end
            end
          end
        end
      end
      L5_2 = GetDistanceBetweenCoords
      L6_2 = L1_2
      L7_2 = L4_2
      L8_2 = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = 0.5
      if L5_2 <= L6_2 then
        L5_2 = nearAmbo
        if false == L5_2 then
          L5_2 = IsEntityAttachedToEntity
          L6_2 = L2_2
          L7_2 = GetPlayerPed
          L8_2 = -1
          L7_2, L8_2 = L7_2(L8_2)
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          if false == L5_2 then
            L5_2 = IsPedInAnyVehicle
            L6_2 = GetPlayerPed
            L7_2 = -1
            L6_2 = L6_2(L7_2)
            L7_2 = false
            L5_2 = L5_2(L6_2, L7_2)
            if false == L5_2 then
              L5_2 = hintToDisplay
              L6_2 = Config
              L6_2 = L6_2.Language
              L6_2 = L6_2.stretcher_grab
              L5_2(L6_2)
              L5_2 = IsControlJustPressed
              L6_2 = 0
              L7_2 = Config
              L7_2 = L7_2.Control
              L7_2 = L7_2.stretcher_grab
              L5_2 = L5_2(L6_2, L7_2)
              if L5_2 then
                while true do
                  L5_2 = NetworkHasControlOfEntity
                  L6_2 = L2_2
                  L5_2 = L5_2(L6_2)
                  if L5_2 then
                    break
                  end
                  L5_2 = Citizen
                  L5_2 = L5_2.Wait
                  L6_2 = 1
                  L5_2(L6_2)
                  L5_2 = NetworkRequestControlOfEntity
                  L6_2 = L2_2
                  L5_2(L6_2)
                end
                L5_2 = holdStretcher
                L6_2 = L2_2
                L5_2(L6_2)
              end
            end
          end
        end
      end
      L5_2 = GetDistanceBetweenCoords
      L6_2 = L1_2
      L7_2 = L3_2
      L8_2 = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = 1.5
      if L5_2 > L6_2 then
        L5_2 = L0_1
        L6_2 = L5_2
        L5_2 = L5_2.CloseAllMenus
        L5_2(L6_2)
      end
    end
    L3_2 = Citizen
    L3_2 = L3_2.Wait
    L4_2 = L0_2
    L3_2(L4_2)
  end
end
L14_1(L15_1)
L14_1 = Citizen
L14_1 = L14_1.CreateThread
function L15_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  while true do
    L0_2 = 2000
    ambulance = nil
    L1_2 = pairs
    L2_2 = Config
    L2_2 = L2_2.Ambulance
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = GetClosestVehicleOfType
      L8_2 = GetEntityCoords
      L9_2 = PlayerPedId
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L9_2()
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L9_2 = GetHashKey
      L10_2 = L6_2.hash
      L9_2 = L9_2(L10_2)
      L10_2 = 8.0
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 then
        ambulance = L7_2
        L8_2 = L6_2.position
        ambo_position = L8_2
        L8_2 = L6_2.positionRange
        ambo_range = L8_2
        L8_2 = L6_2.doors
        ambo_dooropen = L8_2
        L8_2 = L6_2.depth
        ambo_depth = L8_2
        L8_2 = L6_2.height
        ambo_height = L8_2
        L8_2 = L6_2.offset
        ambo_offset = L8_2
        L8_2 = L6_2.preconfig
        ambo_preconfig = L8_2
        L8_2 = L6_2.yrot
        if not L8_2 then
          L8_2 = 0.0
        end
        ambo_yrot = L8_2
        break
      end
    end
    L1_2 = DoesEntityExist
    L2_2 = ambulance
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L0_2 = 5
      L1_2 = GetEntityCoords
      L2_2 = PlayerPedId
      L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L2_2()
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L2_2 = GetEntityCoords
      L3_2 = ambulance
      L2_2 = L2_2(L3_2)
      L3_2 = table
      L3_2 = L3_2.unpack
      L4_2 = GetEntityCoords
      L5_2 = PlayerPedId
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L5_2()
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L6_2 = table
      L6_2 = L6_2.unpack
      L7_2 = GetOffsetFromEntityInWorldCoords
      L8_2 = ambulance
      L9_2 = 0.0
      L10_2 = ambo_position
      L11_2 = 0.0
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L9_2 = Config
      L9_2 = L9_2.DevMode
      if true == L9_2 then
        L9_2 = DrawMarker
        L10_2 = 23
        L11_2 = L6_2
        L12_2 = L7_2
        L13_2 = L8_2
        L14_2 = 0.0
        L15_2 = 0.0
        L16_2 = 0.0
        L17_2 = 0.0
        L18_2 = 0.0
        L19_2 = 0.0
        L20_2 = ambo_range
        L21_2 = ambo_range
        L22_2 = 1.0
        L23_2 = 120
        L24_2 = 255
        L25_2 = 120
        L26_2 = 155
        L27_2 = false
        L28_2 = true
        L29_2 = 2
        L30_2 = nil
        L31_2 = nil
        L32_2 = false
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      end
      L9_2 = GetDistanceBetweenCoords
      L10_2 = L3_2
      L11_2 = L4_2
      L12_2 = L5_2
      L13_2 = L6_2
      L14_2 = L7_2
      L15_2 = L8_2
      L16_2 = true
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L10_2 = ambo_range
      if L9_2 <= L10_2 then
        nearAmbo = true
        L9_2 = ambo_dooropen
        if "override" ~= L9_2 then
          L9_2 = hintToDisplay
          L10_2 = Config
          L10_2 = L10_2.Language
          L10_2 = L10_2.ambulance_prompt
          L9_2(L10_2)
          L9_2 = IsControlJustPressed
          L10_2 = 0
          L11_2 = Config
          L11_2 = L11_2.Control
          L11_2 = L11_2.ambulance_doors
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = ambo_dooropen
            if L9_2 then
              L9_2 = ambo_dooropen
              L9_2 = #L9_2
              if L9_2 > 0 then
                L9_2 = ambo_dooropen
                L10_2 = false
                L11_2 = ipairs
                L12_2 = L9_2
                L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
                for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
                  L17_2 = GetVehicleDoorAngleRatio
                  L18_2 = ambulance
                  L19_2 = L16_2
                  L17_2 = L17_2(L18_2, L19_2)
                  L18_2 = 0.1
                  if L17_2 > L18_2 then
                    L10_2 = true
                    break
                  end
                end
                if L10_2 then
                  L11_2 = ipairs
                  L12_2 = L9_2
                  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
                  for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
                    L17_2 = SetVehicleDoorShut
                    L18_2 = ambulance
                    L19_2 = L16_2
                    L20_2 = false
                    L17_2(L18_2, L19_2, L20_2)
                  end
                else
                  L11_2 = ipairs
                  L12_2 = L9_2
                  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
                  for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
                    L17_2 = SetVehicleDoorOpen
                    L18_2 = ambulance
                    L19_2 = L16_2
                    L20_2 = false
                    L21_2 = false
                    L17_2(L18_2, L19_2, L20_2, L21_2)
                  end
                end
            end
            else
              L9_2 = print
              L10_2 = "config error"
              L9_2(L10_2)
            end
          end
        else
          L9_2 = ambo_dooropen
          if "override" == L9_2 then
            L9_2 = hintToDisplay
            L10_2 = Config
            L10_2 = L10_2.Language
            L10_2 = L10_2.ambulance_prompt1
            L9_2(L10_2)
          end
        end
        L9_2 = IsControlJustPressed
        L10_2 = 0
        L11_2 = Config
        L11_2 = L11_2.Control
        L11_2 = L11_2.stretcher_grab
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = toggleStow
          L10_2 = ambulance
          L9_2(L10_2)
        end
      else
        nearAmbo = false
      end
    else
      L0_2 = 2000
      nearAmbo = false
    end
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = L0_2
    L1_2(L2_2)
  end
end
L14_1(L15_1)
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  nearAmbo = true
  L1_2 = GetClosestVehicle
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L3_2 = 30.0
  L4_2 = GetHashKey
  L5_2 = "c5m-stretcher"
  L4_2 = L4_2(L5_2)
  L5_2 = 70
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = IsEntityAttachedToEntity
  L3_2 = L1_2
  L4_2 = PlayerPedId
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if 1 == L2_2 then
    L2_2 = ambo_preconfig
    if "yes" == L2_2 then
      L2_2 = GetEntityBoneIndexByName
      L3_2 = A0_2
      L4_2 = "chassis"
      L2_2 = L2_2(L3_2, L4_2)
      if -1 == L2_2 then
        L2_2 = 0
      end
      L3_2 = AttachEntityToEntity
      L4_2 = L1_2
      L5_2 = A0_2
      L6_2 = L2_2
      L7_2 = ambo_offset
      L8_2 = ambo_depth
      L9_2 = ambo_height
      L10_2 = 0.0
      L11_2 = 0.0
      L12_2 = ambo_yrot
      L13_2 = false
      L14_2 = false
      L15_2 = false
      L16_2 = false
      L17_2 = 2
      L18_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L3_2 = SetVehicleMod
      L4_2 = L1_2
      L5_2 = 32
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = SetVehicleEngineOn
      L4_2 = L1_2
      L5_2 = 0
      L6_2 = 1
      L7_2 = 1
      L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = ClearPedTasksImmediately
      L4_2 = PlayerPedId
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2()
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    else
      L2_2 = 0
      L3_2 = AttachEntityToEntity
      L4_2 = L1_2
      L5_2 = A0_2
      L6_2 = L2_2
      L7_2 = ambo_offset
      L8_2 = ambo_depth
      L9_2 = ambo_height
      L10_2 = 0.0
      L11_2 = 0.0
      L12_2 = ambo_yrot
      L13_2 = false
      L14_2 = false
      L15_2 = false
      L16_2 = false
      L17_2 = 2
      L18_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L3_2 = SetVehicleEngineOn
      L4_2 = L1_2
      L5_2 = 0
      L6_2 = 1
      L7_2 = 1
      L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = SetVehicleMod
      L4_2 = L1_2
      L5_2 = 32
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = ClearPedTasksImmediately
      L4_2 = PlayerPedId
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2()
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  else
    L2_2 = IsEntityAttachedToEntity
    L3_2 = L1_2
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    if 1 == L2_2 then
      L2_2 = IsEntityAttachedToEntity
      L3_2 = L1_2
      L4_2 = PlayerPedId
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      if 1 ~= L2_2 then
        while true do
          L2_2 = NetworkHasControlOfEntity
          L3_2 = L1_2
          L2_2 = L2_2(L3_2)
          if L2_2 then
            break
          end
          L2_2 = Citizen
          L2_2 = L2_2.Wait
          L3_2 = 1
          L2_2(L3_2)
          L2_2 = NetworkRequestControlOfEntity
          L3_2 = L1_2
          L2_2(L3_2)
        end
        L2_2 = holdStretcher
        L3_2 = L1_2
        L2_2(L3_2)
      end
    end
  end
end
toggleStow = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = LoadAnim
  L2_2 = "anim@heists@box_carry@"
  L1_2(L2_2)
  L1_2 = IsEntityAttachedToEntity
  L2_2 = A0_2
  L3_2 = GetPlayerPed
  L4_2 = -1
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  if false == L1_2 then
    L1_2 = DetachEntity
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = AttachEntityToEntity
    L2_2 = A0_2
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2 = L3_2(L4_2)
    L4_2 = GetPlayerPed
    L5_2 = -1
    L4_2 = L4_2(L5_2)
    L5_2 = -0.05
    L6_2 = 1.4
    L7_2 = -0.425
    L8_2 = 180.0
    L9_2 = 180.0
    L10_2 = 180.0
    L11_2 = 0.0
    L12_2 = false
    L13_2 = false
    L14_2 = true
    L15_2 = false
    L16_2 = 2
    L17_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L1_2 = SetVehicleMod
    L2_2 = A0_2
    L3_2 = 32
    L4_2 = 1
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = SetVehicleEngineOn
    L2_2 = A0_2
    L3_2 = 1
    L4_2 = 1
    L5_2 = 1
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = ClearPedTasksImmediately
    L2_2 = GetPlayerPed
    L3_2 = -1
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L2_2(L3_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    nearAmbo = false
  end
  while true do
    L1_2 = IsEntityAttachedToEntity
    L2_2 = A0_2
    L3_2 = GetPlayerPed
    L4_2 = -1
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L3_2(L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    if not L1_2 then
      break
    end
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 5
    L1_2(L2_2)
    L1_2 = IsControlJustPressed
    L2_2 = 0
    L3_2 = Config
    L3_2 = L3_2.Control
    L3_2 = L3_2.stretcher_placeStanding
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = nearAmbo
      if false == L1_2 then
        L1_2 = ClearPedTasksImmediately
        L2_2 = GetPlayerPed
        L3_2 = -1
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L2_2(L3_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L1_2 = SetVehicleMod
        L2_2 = A0_2
        L3_2 = 32
        L4_2 = 1
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = DetachEntity
        L2_2 = A0_2
        L3_2 = true
        L4_2 = true
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = ClearPedTasksImmediately
        L2_2 = GetPlayerPed
        L3_2 = -1
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L2_2(L3_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      end
    end
    L1_2 = IsControlJustPressed
    L2_2 = 0
    L3_2 = Config
    L3_2 = L3_2.Control
    L3_2 = L3_2.stretcher_place
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = nearAmbo
      if false == L1_2 then
        L1_2 = ClearPedTasksImmediately
        L2_2 = GetPlayerPed
        L3_2 = -1
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L2_2(L3_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L1_2 = SetVehicleMod
        L2_2 = A0_2
        L3_2 = 32
        L4_2 = 0
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = DetachEntity
        L2_2 = A0_2
        L3_2 = true
        L4_2 = true
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = ClearPedTasksImmediately
        L2_2 = GetPlayerPed
        L3_2 = -1
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L2_2(L3_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      end
    end
    L1_2 = IsEntityPlayingAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "anim@heists@box_carry@"
    L4_2 = "idle"
    L5_2 = 3
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    if not L1_2 then
      L1_2 = IsEntityAttachedToEntity
      L2_2 = A0_2
      L3_2 = GetPlayerPed
      L4_2 = -1
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L3_2(L4_2)
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      if L1_2 then
        L1_2 = TaskPlayAnim
        L2_2 = PlayerPedId
        L2_2 = L2_2()
        L3_2 = "anim@heists@box_carry@"
        L4_2 = "idle"
        L5_2 = 8.0
        L6_2 = 8.0
        L7_2 = -1
        L8_2 = 50
        L9_2 = 0
        L10_2 = false
        L11_2 = false
        L12_2 = false
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      end
    end
  end
end
holdStretcher = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = SetTextComponentFormat
  L2_2 = "STRING"
  L1_2(L2_2)
  L1_2 = AddTextComponentString
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = DisplayHelpTextFromStringLabel
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = -1
  L1_2(L2_2, L3_2, L4_2, L5_2)
end
hintToDisplay = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = SetNotificationTextEntry
  L2_2 = "STRING"
  L1_2(L2_2)
  L1_2 = AddTextComponentString
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = DrawNotification
  L2_2 = false
  L3_2 = false
  L1_2(L2_2, L3_2)
end
ShowNotification = L14_1
function L14_1(A0_2)
  local L1_2, L2_2
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = RequestAnimDict
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 1
    L1_2(L2_2)
  end
end
LoadAnim = L14_1
function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = World3dToScreen2d
  L4_2 = A0_2.x
  L5_2 = A0_2.y
  L6_2 = A0_2.z
  L6_2 = L6_2 + 1.0
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = table
  L6_2 = L6_2.unpack
  L7_2 = GetGameplayCamCoords
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2()
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L9_2 = SetTextScale
  L10_2 = 0.35
  L11_2 = 0.35
  L9_2(L10_2, L11_2)
  L9_2 = SetTextFont
  L10_2 = 4
  L9_2(L10_2)
  L9_2 = SetTextProportional
  L10_2 = 1
  L9_2(L10_2)
  L9_2 = SetTextColour
  L10_2 = 255
  L11_2 = 255
  L12_2 = 255
  L13_2 = 215
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = SetTextEntry
  L10_2 = "STRING"
  L9_2(L10_2)
  L9_2 = SetTextCentre
  L10_2 = 1
  L9_2(L10_2)
  L9_2 = AddTextComponentString
  L10_2 = A1_2
  L9_2(L10_2)
  L9_2 = DrawText
  L10_2 = L4_2
  L11_2 = L5_2
  L9_2(L10_2, L11_2)
  L9_2 = string
  L9_2 = L9_2.len
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2 / 370
  L10_2 = DrawRect
  L11_2 = L4_2
  L12_2 = L5_2 + 0.0125
  L13_2 = 0.015 + L9_2
  L14_2 = 0.03
  L15_2 = 41
  L16_2 = 11
  L17_2 = 41
  L18_2 = 68
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
end
DrawText3D = L14_1
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = GetHashKey
  L3_2 = "c5m-stretcher"
  L2_2 = L2_2(L3_2)
  L3_2 = GetClosestVehicle
  L4_2 = L1_2
  L5_2 = 5.0
  L6_2 = L2_2
  L7_2 = 70
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = DoesEntityExist
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = IsEntityAttachedToEntity
    L5_2 = L3_2
    L6_2 = L0_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      return
    end
  end
  L4_2 = RequestModel
  L5_2 = L2_2
  L4_2(L5_2)
  while true do
    L4_2 = HasModelLoaded
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      break
    end
    L4_2 = Wait
    L5_2 = 50
    L4_2(L5_2)
  end
  L4_2 = CreateVehicle
  L5_2 = L2_2
  L6_2 = L1_2
  L7_2 = GetEntityHeading
  L8_2 = L0_2
  L7_2 = L7_2(L8_2)
  L8_2 = true
  L9_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  while true do
    L5_2 = NetworkHasControlOfEntity
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      break
    end
    L5_2 = Wait
    L6_2 = 1
    L5_2(L6_2)
    L5_2 = NetworkRequestControlOfEntity
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L5_2 = SetVehicleCustomSecondaryColour
  L6_2 = L4_2
  L7_2 = 253
  L8_2 = 218
  L9_2 = 6
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = SetVehicleDirtLevel
  L6_2 = L4_2
  L7_2 = 0
  L5_2(L6_2, L7_2)
  L5_2 = SetVehicleModKit
  L6_2 = L4_2
  L7_2 = 0
  L5_2(L6_2, L7_2)
  L5_2 = SetVehicleMod
  L6_2 = L4_2
  L7_2 = 10
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = SetVehicleMod
  L6_2 = L4_2
  L7_2 = 0
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = SetVehicleEngineOn
  L6_2 = L4_2
  L7_2 = true
  L8_2 = true
  L9_2 = true
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = holdStretcher
  L6_2 = L4_2
  L5_2(L6_2)
end
spawnStretcher = L14_1
L14_1 = exports
L15_1 = "spawnStretcher"
L16_1 = spawnStretcher
L14_1(L15_1, L16_1)

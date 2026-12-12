Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.PostRender'
function PostRender()
{
	local @NULL Canvas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(MenuFont, none), __NFUN_114__(VMT, none)))
	{
		return;
	}
	// End:0x29
	if(AreAnyRootWindowsRunning())
	{
		CloseMenu();
	}
	Canvas.Style = 5;
	Canvas.Font = MenuFont;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
	TopLeft.X = GetLeftBound(Canvas);
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	bFoundButton = false;
	// End:0x1C9
	if(__NFUN_119__(VMT.Background, none))
	{
		BackgroundPos.X = __NFUN_171__(TopLeft.X, Canvas.ClipX);
		BackgroundPos.Y = __NFUN_171__(TopLeft.Y, Canvas.ClipY);
		Canvas.SetPos(BackgroundPos.X, BackgroundPos.Y);
		Canvas.__NFUN_466__(VMT.Background, CanvasDimensions.X, CanvasDimensions.Y, 0.0000000, 0.0000000, float(VMT.Background.USize), float(VMT.Background.VSize));
	}
	ItemButtonPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemButton.pos.X, CanvasDimensions.X));
	ItemButtonPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemButtonScrollCurOffset, CanvasDimensions.Y));
	ItemButtonTextPos.X = __NFUN_174__(ItemButtonPos.X, __NFUN_171__(ItemButton.TextOffset.X, CanvasDimensions.X));
	ItemButtonTextPos.Y = __NFUN_174__(ItemButtonPos.Y, __NFUN_171__(ItemButton.TextOffset.Y, CanvasDimensions.Y));
	ItemButtonIncrement = __NFUN_171__(ItemButtonOffset, CanvasDimensions.Y);
	SetCanvasFontScale(Canvas, ItemButton.TextScale);
	GetP2EUtils().SetDrawingRegion(Canvas, 0.0000000, __NFUN_171__(Canvas.ClipY, ItemButton.pos.Y), Canvas.ClipX, __NFUN_175__(Canvas.ClipY, __NFUN_171__(Canvas.ClipY, ItemButton.pos.Y)));
	i = 0;
	J0x350:

	// End:0x86C [Loop If]
	if(__NFUN_150__(i, VMT.ItemList.Length))
	{
		// End:0x544
		if(__NFUN_154__(i, DesiredItemButton))
		{
			// End:0x409
			if(__NFUN_130__(__NFUN_177__(__NFUN_174__(ItemButtonPos.Y, __NFUN_171__(__NFUN_171__(float(VMT.ItemButton.VSize), ItemButton.Scale.Y), CanvasScale)), Canvas.ClipY), __NFUN_177__(ItemButtonScrollOffset, ItemButtonScrollRange.Min)))
			{
				ItemButtonScrollOffset = __NFUN_246__(__NFUN_175__(ItemButtonScrollOffset, ItemButtonScrollIncrement), ItemButtonScrollRange.Min, ItemButtonScrollRange.Max);				
			}
			else
			{
				// End:0x45C
				if(__NFUN_130__(__NFUN_176__(ItemButtonPos.Y, float(0)), __NFUN_176__(ItemButtonScrollOffset, ItemButtonScrollRange.Max)))
				{
					ItemButtonScrollOffset = __NFUN_246__(__NFUN_174__(ItemButtonScrollOffset, ItemButtonScrollIncrement), ItemButtonScrollRange.Min, ItemButtonScrollRange.Max);					
				}
				else
				{
					// End:0x544
					if(__NFUN_130__(__NFUN_176__(__NFUN_186__(__NFUN_175__(ItemButtonScrollOffset, ItemButtonScrollCurOffset)), 0.0100000), __NFUN_129__(PlatformIsSteamDeck())))
					{
						SetMouseX = int(__NFUN_174__(ItemButtonPos.X, __NFUN_172__(__NFUN_171__(__NFUN_171__(float(VMT.ItemButton.USize), ItemButton.Scale.X), CanvasScale), 2.0000000)));
						SetMouseY = int(__NFUN_174__(__NFUN_174__(ItemButtonPos.Y, Canvas.OrgY), __NFUN_172__(__NFUN_171__(__NFUN_171__(float(VMT.ItemButton.VSize), ItemButton.Scale.Y), CanvasScale), 2.0000000)));
						MoveMouseTo(SetMouseX, SetMouseY);
						DesiredItemButton = -1;
					}
				}
			}
		}
		// End:0x595
		if(__NFUN_129__(CanAffordItem(VMT.ItemList[i])))
		{
			Canvas.DrawColor.A = byte(__NFUN_250__(1, __NFUN_145__(int(Canvas.DrawColor.A), 2)));
		}
		Canvas.SetPos(ItemButtonPos.X, ItemButtonPos.Y);
		DrawTextureClipped(Canvas, VMT.ItemButton, ItemButton.Scale, CanvasScale);
		// End:0x760
		if(__NFUN_129__(PlatformIsSteamDeck()))
		{
			// End:0x75D
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(ViewportOwner.WindowsMouseX, ItemButtonPos.X), __NFUN_177__(__NFUN_175__(ViewportOwner.WindowsMouseY, Canvas.OrgY), ItemButtonPos.Y)), __NFUN_176__(ViewportOwner.WindowsMouseX, __NFUN_174__(ItemButtonPos.X, __NFUN_171__(__NFUN_171__(float(VMT.ItemButton.USize), ItemButton.Scale.X), CanvasScale)))), __NFUN_176__(__NFUN_175__(ViewportOwner.WindowsMouseY, Canvas.OrgY), __NFUN_174__(ItemButtonPos.Y, __NFUN_171__(__NFUN_171__(float(VMT.ItemButton.VSize), ItemButton.Scale.Y), CanvasScale)))))
			{
				bFoundButton = true;
				SelectedItemButton = i;
				// End:0x735
				if(CanAffordItem(VMT.ItemList[i]))
				{
					Canvas.SetDrawColor(255, 0, 0, 255);					
				}
				else
				{
					Canvas.SetDrawColor(127, 0, 0, Canvas.DrawColor.A);
				}
			}			
		}
		else
		{
			// End:0x7E1
			if(__NFUN_154__(i, DesiredItemButton))
			{
				bFoundButton = true;
				SelectedItemButton = i;
				// End:0x7B9
				if(CanAffordItem(VMT.ItemList[i]))
				{
					Canvas.SetDrawColor(255, 0, 0, 255);					
				}
				else
				{
					Canvas.SetDrawColor(127, 0, 0, Canvas.DrawColor.A);
				}
			}
		}
		Canvas.SetPos(ItemButtonTextPos.X, ItemButtonTextPos.Y);
		Canvas.__NFUN_469__(VMT.ItemList[i].ItemName);
		Canvas.SetDrawColor(255, 255, 255, 255);
		__NFUN_184__(ItemButtonPos.Y, ItemButtonIncrement);
		__NFUN_184__(ItemButtonTextPos.Y, ItemButtonIncrement);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x350;
	}
	// End:0x882
	if(__NFUN_129__(bFoundButton))
	{
		SelectedItemButton = -1;
	}
	__NFUN_231__(__NFUN_168__("SelectedItemButton ", string(SelectedItemButton)));
	GetP2EUtils().UnsetDrawingRegion(Canvas);
	MoneyBoxPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(MoneyBox.pos.X, CanvasDimensions.X));
	MoneyBoxPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(MoneyBox.pos.Y, CanvasDimensions.Y));
	// End:0x9FE
	if(__NFUN_119__(VMT.MoneyBox, none))
	{
		MoneyBoxTextPos.X = __NFUN_174__(MoneyBoxPos.X, __NFUN_171__(MoneyBox.TextOffset.X, CanvasDimensions.X));
		MoneyBoxTextPos.Y = __NFUN_174__(MoneyBoxPos.Y, __NFUN_171__(MoneyBox.TextOffset.Y, CanvasDimensions.Y));
		Canvas.SetPos(MoneyBoxPos.X, MoneyBoxPos.Y);
		DrawTexture(Canvas, VMT.MoneyBox, MoneyBox.Scale, CanvasScale);
	}
	SetCanvasFontScale(Canvas, MoneyBox.TextScale);
	Canvas.SetPos(MoneyBoxTextPos.X, MoneyBoxTextPos.Y);
	// End:0xA62
	if(__NFUN_119__(MenuUserMoney, none))
	{
		Canvas.__NFUN_465__(string(int(MenuUserMoney.Amount)));		
	}
	else
	{
		Canvas.__NFUN_465__("0");
	}
	SetCanvasFontScale(Canvas, HelpBox.TextScale);
	HelpBoxPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(HelpBox.pos.X, CanvasDimensions.X));
	HelpBoxPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(HelpBox.pos.Y, CanvasDimensions.Y));
	HelpBoxTextPos.X = __NFUN_174__(HelpBoxPos.X, __NFUN_171__(HelpBox.TextOffset.X, CanvasDimensions.X));
	HelpBoxTextPos.Y = __NFUN_174__(HelpBoxPos.Y, __NFUN_171__(HelpBox.TextOffset.Y, CanvasDimensions.Y));
	Canvas.SetPos(HelpBoxPos.X, HelpBoxPos.Y);
	DrawTexture(Canvas, VMT.ItemButton, HelpBox.Scale, CanvasScale);
	i = 0;
	J0xBC0:

	// End:0xC79 [Loop If]
	if(__NFUN_150__(i, 2))
	{
		Canvas.SetPos(HelpBoxTextPos.X, HelpBoxTextPos.Y);
		// End:0xC32
		if(UWindowRootWindow(Master.BaseMenu).bUsingJoystick)
		{
			GetFontInfo().DrawText(Canvas, HintTextJoystick[i]);			
		}
		else
		{
			GetFontInfo().DrawText(Canvas, HintTextMouse[i]);
		}
		__NFUN_184__(HelpBoxTextPos.Y, __NFUN_171__(VendingHintOffset, CanvasDimensions.Y));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xBC0;
	}
	Canvas.SetDrawColor(255, 255, 255, 255);
	SetCanvasFontScale(Canvas, ExitButton.TextScale);
	ExitButtonPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ExitButton.pos.X, CanvasDimensions.X));
	ExitButtonPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ExitButton.pos.Y, CanvasDimensions.Y));
	ExitButtonTextPos.X = __NFUN_174__(ExitButtonPos.X, __NFUN_171__(ExitButton.TextOffset.X, CanvasDimensions.X));
	ExitButtonTextPos.Y = __NFUN_174__(ExitButtonPos.Y, __NFUN_171__(ExitButton.TextOffset.Y, CanvasDimensions.Y));
	// End:0xE5F
	if(__NFUN_154__(DesiredItemButton, -2))
	{
		SetMouseX = int(__NFUN_174__(ExitButtonPos.X, __NFUN_172__(__NFUN_171__(__NFUN_171__(float(VMT.ItemButton.USize), ItemButton.Scale.X), CanvasScale), 2.0000000)));
		SetMouseY = int(__NFUN_174__(__NFUN_174__(ExitButtonPos.Y, Canvas.OrgY), __NFUN_172__(__NFUN_171__(__NFUN_171__(float(VMT.ItemButton.VSize), ItemButton.Scale.Y), CanvasScale), 2.0000000)));
		MoveMouseTo(SetMouseX, SetMouseY);
		DesiredItemButton = -1;
	}
	// End:0xF4A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(ViewportOwner.WindowsMouseX, ExitButtonPos.X), __NFUN_177__(ViewportOwner.WindowsMouseY, ExitButtonPos.Y)), __NFUN_176__(ViewportOwner.WindowsMouseX, __NFUN_174__(ExitButtonPos.X, __NFUN_171__(__NFUN_171__(float(VMT.ItemButton.USize), ExitButton.Scale.X), CanvasScale)))), __NFUN_176__(ViewportOwner.WindowsMouseY, __NFUN_174__(ExitButtonPos.Y, __NFUN_171__(__NFUN_171__(float(VMT.ItemButton.VSize), ExitButton.Scale.Y), CanvasScale)))))
	{
		bExitButtonHighlighted = true;		
	}
	else
	{
		bExitButtonHighlighted = false;
	}
	Canvas.SetPos(ExitButtonPos.X, ExitButtonPos.Y);
	DrawTexture(Canvas, VMT.ItemButton, ExitButton.Scale, CanvasScale);
	// End:0xFBD
	if(bExitButtonHighlighted)
	{
		Canvas.SetDrawColor(255, 0, 0, 255);
	}
	Canvas.SetPos(ExitButtonTextPos.X, ExitButtonTextPos.Y);
	Canvas.__NFUN_465__("EXIT MENU");
	Canvas.SetDrawColor(255, 255, 255, 255);
	ItemInfoPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoBox.pos.X, CanvasDimensions.X));
	ItemInfoPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoBox.pos.Y, CanvasDimensions.Y));
	Canvas.SetPos(ItemInfoPos.X, ItemInfoPos.Y);
	DrawTexture(Canvas, VMT.ItemBox, ItemInfoBox.Scale, CanvasScale);
	// End:0x1248
	if(__NFUN_177__(VendingHintTime, 0.0000000))
	{
		HintPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(VendingHint.pos.X, CanvasDimensions.X));
		HintPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(VendingHint.pos.Y, CanvasDimensions.Y));
		SetCanvasFontScale(Canvas, VendingHint.Scale);
		i = 0;
		J0x118C:

		// End:0x1245 [Loop If]
		if(__NFUN_150__(i, 2))
		{
			Canvas.SetPos(HintPos.X, HintPos.Y);
			// End:0x11FE
			if(UWindowRootWindow(Master.BaseMenu).bUsingJoystick)
			{
				GetFontInfo().DrawText(Canvas, HintTextJoystick[i]);				
			}
			else
			{
				GetFontInfo().DrawText(Canvas, HintTextMouse[i]);
			}
			__NFUN_184__(HintPos.Y, __NFUN_171__(VendingHintOffset, CanvasDimensions.Y));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x118C;
		}		
	}
	else
	{
		// End:0x1E71
		if(__NFUN_155__(SelectedItemButton, -1))
		{
			// End:0x12C0
			if(__NFUN_114__(VMT.ItemList[SelectedItemButton].ItemIcon, none))
			{
				VMT.ItemList[SelectedItemButton].ItemIcon = Texture(VMT.ItemList[SelectedItemButton].ItemPickup.default.InventoryType.default.Texture);
			}
			ItemIconTexture = VMT.ItemList[SelectedItemButton].ItemIcon;
			// End:0x14DA
			if(__NFUN_119__(ItemIconTexture, none))
			{
				ItemIconPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoIcon.pos.X, CanvasDimensions.X));
				ItemIconPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoIcon.pos.Y, CanvasDimensions.Y));
				Canvas.SetPos(ItemIconPos.X, ItemIconPos.Y);
				// End:0x140C
				if(__NFUN_154__(__NFUN_145__(ItemIconTexture.VSize, ItemIconTexture.USize), 2))
				{
					Canvas.__NFUN_466__(ItemIconTexture, __NFUN_171__(64.0000000, CanvasScale), __NFUN_171__(128.0000000, CanvasScale), 0.0000000, 0.0000000, float(ItemIconTexture.USize), float(ItemIconTexture.VSize));					
				}
				else
				{
					// End:0x1487
					if(__NFUN_154__(__NFUN_145__(ItemIconTexture.USize, ItemIconTexture.VSize), 2))
					{
						Canvas.__NFUN_466__(ItemIconTexture, __NFUN_171__(256.0000000, CanvasScale), __NFUN_171__(128.0000000, CanvasScale), 0.0000000, 0.0000000, float(ItemIconTexture.USize), float(ItemIconTexture.VSize));						
					}
					else
					{
						Canvas.__NFUN_466__(ItemIconTexture, __NFUN_171__(128.0000000, CanvasScale), __NFUN_171__(128.0000000, CanvasScale), 0.0000000, 0.0000000, float(ItemIconTexture.USize), float(ItemIconTexture.VSize));
					}
				}
			}
			ItemNamePos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoName.pos.X, CanvasDimensions.X));
			ItemNamePos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoName.pos.Y, CanvasDimensions.Y));
			Canvas.SetPos(ItemNamePos.X, ItemNamePos.Y);
			SetCanvasFontScale(Canvas, ItemInfoName.Scale);
			Canvas.__NFUN_465__(VMT.ItemList[SelectedItemButton].ItemName);
			ItemDescPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoDescription.pos.X, CanvasDimensions.X));
			ItemDescPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoDescription.pos.Y, CanvasDimensions.Y));
			GetP2EUtils().SetDrawingRegion(Canvas, ItemDescPos.X, ItemDescPos.Y, __NFUN_175__(__NFUN_171__(Canvas.ClipX, __NFUN_171__(__NFUN_175__(float(1), ItemInfoDescription.pos.X), ItemInfoBox.Scale.X)), __NFUN_171__(Canvas.ClipX, ItemInfoDescription.pos.X)), Canvas.ClipY);
			ItemDescPos.X = 0.0000000;
			ItemDescPos.Y = 0.0000000;
			SetCanvasFontScale(Canvas, ItemInfoDescription.Scale);
			Copy = VMT.ItemList[SelectedItemButton].ItemDescription;
			J0x1720:

			// End:0x17E5 [Loop If]
			if(GetP2EUtils().EatString(Copy, "\\n", S))
			{
				// End:0x1773
				if(__NFUN_122__(S, ""))
				{
					Canvas.__NFUN_464__("A", TS.X, TS.Y);					
				}
				else
				{
					Canvas.__NFUN_464__(S, TS.X, TS.Y);
				}
				Canvas.SetPos(ItemDescPos.X, ItemDescPos.Y);
				Canvas.__NFUN_465__(S);
				__NFUN_184__(ItemDescPos.Y, TS.Y);
				// [Loop Continue]
				goto J0x1720;
			}
			GetP2EUtils().UnsetDrawingRegion(Canvas);
			ItemClass = VMT.ItemList[SelectedItemButton].ItemPickup;
			// End:0x1E71
			if(__NFUN_119__(ItemClass, none))
			{
				item = MenuUser.FindInventoryType(ItemClass.default.InventoryType);
				ItemBuyPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoBuy.pos.X, CanvasDimensions.X));
				ItemBuyPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipX), __NFUN_171__(ItemInfoBuy.pos.Y, CanvasDimensions.Y));
				Canvas.SetPos(ItemBuyPos.X, ItemBuyPos.Y);
				SetCanvasFontScale(Canvas, ItemInfoBuy.Scale);
				// End:0x1AD4
				if(__NFUN_130__(__NFUN_258__(ItemClass, Class'Engine.WeaponPickup'), __NFUN_129__(VMT.ItemList[SelectedItemButton].bWeaponIsAlsoAmmo)))
				{
					Canvas.__NFUN_465__(__NFUN_112__("Price: $", string(VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemPrice)));
					ItemInvPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoInv.pos.X, CanvasDimensions.X));
					ItemInvPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoInv.pos.Y, CanvasDimensions.Y));
					Canvas.SetPos(ItemInvPos.X, ItemInvPos.Y);
					SetCanvasFontScale(Canvas, ItemInfoSell.Scale);
					// End:0x1A61
					if(__NFUN_114__(item, none))
					{
						Canvas.__NFUN_465__("Weapon is currently not owned");						
					}
					else
					{
						// End:0x1AD1
						if(__NFUN_130__(__NFUN_119__(Weapon(item), none), __NFUN_119__(Weapon(item).AmmoType, none)))
						{
							Canvas.__NFUN_465__(__NFUN_112__("Ammo currently loaded: ", string(Weapon(item).AmmoType.AmmoAmount)));
						}
					}					
				}
				else
				{
					Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(string(VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemAmount), " for $"), string(VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemPrice)));
					ItemInvPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoInv.pos.X, CanvasDimensions.X));
					ItemInvPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoInv.pos.Y, CanvasDimensions.Y));
					Canvas.SetPos(ItemInvPos.X, ItemInvPos.Y);
					SetCanvasFontScale(Canvas, ItemInfoInv.Scale);
					// End:0x1C12
					if(__NFUN_114__(item, none))
					{
						Canvas.__NFUN_465__("0 in inventory");						
					}
					else
					{
						// End:0x1C57
						if(__NFUN_119__(Ammunition(item), none))
						{
							Canvas.__NFUN_465__(__NFUN_112__(string(Ammunition(item).AmmoAmount), " in inventory"));							
						}
						else
						{
							// End:0x1C9E
							if(__NFUN_119__(P2PowerupInv(item), none))
							{
								Canvas.__NFUN_465__(__NFUN_112__(string(int(P2PowerupInv(item).Amount)), " in inventory"));								
							}
							else
							{
								// End:0x1D04
								if(__NFUN_130__(__NFUN_119__(Weapon(item), none), __NFUN_119__(Weapon(item).AmmoType, none)))
								{
									Canvas.__NFUN_465__(__NFUN_112__(string(Weapon(item).AmmoType.AmmoAmount), " in inventory"));
								}
							}
						}
					}
				}
				// End:0x1E71
				if(__NFUN_155__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 0))
				{
					ItemInvPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(ItemInfoQuantity.pos.X, CanvasDimensions.X));
					ItemInvPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(ItemInfoQuantity.pos.Y, CanvasDimensions.Y));
					Canvas.SetPos(ItemInvPos.X, ItemInvPos.Y);
					SetCanvasFontScale(Canvas, ItemInfoInv.Scale);
					// End:0x1E3A
					if(__NFUN_155__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 255))
					{
						Canvas.__NFUN_465__(__NFUN_168__(string(VMT.ItemList[SelectedItemButton].QuantityAvailable), " in stock"));						
					}
					else
					{
						// End:0x1E71
						if(__NFUN_155__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 0))
						{
							Canvas.__NFUN_465__("SOLD OUT");
						}
					}
				}
			}
		}
	}
	// End:0x1EE5
	if(__NFUN_130__(__NFUN_119__(CursorTexture, none), __NFUN_129__(UWindowRootWindow(Master.BaseMenu).bUsingJoystick)))
	{
		Canvas.SetPos(ViewportOwner.WindowsMouseX, ViewportOwner.WindowsMouseY);
		DrawTexture(Canvas, CursorTexture, CursorDrawScale, CanvasScale);
	}
	ResetCanvasFontScale(Canvas);
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.DrawWeaponBox'
simulated function DrawWeaponBox()
{
	local @NULL Canvas;

	CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	AmmoPos.X = __NFUN_174__(pos.X, __NFUN_171__(WeaponBarAmmoOffset.X, CanvasDimensions.X));
	AmmoPos.Y = __NFUN_174__(pos.Y, __NFUN_171__(WeaponBarAmmoOffset.Y, CanvasDimensions.Y));
	IconPos.X = __NFUN_174__(pos.X, __NFUN_171__(WeaponBarIconOffset.X, CanvasDimensions.X));
	IconPos.Y = __NFUN_174__(pos.Y, __NFUN_171__(WeaponBarIconOffset.Y, CanvasDimensions.Y));
	WideIconPos.X = __NFUN_174__(pos.X, __NFUN_171__(WeaponBarIconWideOffset.X, CanvasDimensions.X));
	WideIconPos.Y = __NFUN_174__(pos.Y, __NFUN_171__(WeaponBarIconWideOffset.Y, CanvasDimensions.Y));
	// End:0x20E
	if(__NFUN_119__(WeaponBoxTexture, none))
	{
		Canvas.SetDrawColor(255, 255, 255, 255);
		Canvas.SetPos(pos.X, pos.Y);
		BoxScale.X = __NFUN_171__(WeaponBarScale.X, __NFUN_174__(1.0000000, ScaleOffset));
		BoxScale.Y = __NFUN_171__(WeaponBarScale.Y, __NFUN_174__(1.0000000, ScaleOffset));
		DrawTexture(Canvas, WeaponBoxTexture, BoxScale, CanvasScale);
	}
	// End:0x26D
	if(__NFUN_130__(__NFUN_154__(WeaponSlots[Slot].WeaponList.Length, 0), __NFUN_119__(WeaponSlots[Slot].EmptySlotTexture, none)))
	{
		Canvas.SetDrawColor(16, 16, 16, 255);
		Icon = WeaponSlots[Slot].EmptySlotTexture;		
	}
	else
	{
		// End:0x39E
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(WeaponSlots[Slot].WeaponList[Index], none), __NFUN_119__(WeaponSlots[Slot].WeaponList[Index].AmmoType, none)), __NFUN_119__(WeaponSlots[Slot].WeaponList[Index].AmmoType.Texture, none)))
		{
			// End:0x354
			if(__NFUN_130__(__NFUN_154__(WeaponSlots[Slot].WeaponList[Index].AmmoType.AmmoAmount, 0), __NFUN_114__(InfiniteAmmoInv(WeaponSlots[Slot].WeaponList[Index].AmmoType), none)))
			{
				Canvas.SetDrawColor(128, 128, 128, 255);				
			}
			else
			{
				Canvas.SetDrawColor(255, 255, 255, 255);
			}
			Icon = Texture(WeaponSlots[Slot].WeaponList[Index].AmmoType.Texture);
		}
	}
	// End:0x50B
	if(__NFUN_119__(Icon, none))
	{
		bIsWideIcon = __NFUN_154__(__NFUN_145__(Icon.USize, Icon.VSize), 2);
		bIsTallIcon = __NFUN_154__(__NFUN_145__(Icon.VSize, Icon.USize), 2);
		// End:0x42A
		if(bIsWideIcon)
		{
			Canvas.SetPos(WideIconPos.X, WideIconPos.Y);			
		}
		else
		{
			Canvas.SetPos(IconPos.X, IconPos.Y);
		}
		// End:0x4AB
		if(bIsTallIcon)
		{
			IconScale.X = __NFUN_171__(__NFUN_172__(WeaponBarIconScale.X, float(2)), __NFUN_174__(1.0000000, ScaleOffset));
			IconScale.Y = __NFUN_171__(__NFUN_172__(WeaponBarIconScale.Y, float(2)), __NFUN_174__(1.0000000, ScaleOffset));			
		}
		else
		{
			IconScale.X = __NFUN_171__(WeaponBarIconScale.X, __NFUN_174__(1.0000000, ScaleOffset));
			IconScale.Y = __NFUN_171__(WeaponBarIconScale.Y, __NFUN_174__(1.0000000, ScaleOffset));
		}
		DrawTexture(Canvas, Icon, IconScale, CanvasScale);
	}
	// End:0x613
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(WeaponSlots[Slot].WeaponList.Length, 0), __NFUN_119__(WeaponSlots[Slot].WeaponList[Index], none)), __NFUN_119__(WeaponSlots[Slot].WeaponList[Index].AmmoType, none)), __NFUN_114__(InfiniteAmmoInv(WeaponSlots[Slot].WeaponList[Index].AmmoType), none)))
	{
		Canvas.SetPos(AmmoPos.X, AmmoPos.Y);
		Canvas.SetDrawColor(255, 0, 0, 255);
		SetCanvasFontScale(Canvas, WeaponBarAmmoScale);
		Canvas.__NFUN_465__(string(WeaponSlots[Slot].WeaponList[Index].AmmoType.AmmoAmount));
	}
	return;
}

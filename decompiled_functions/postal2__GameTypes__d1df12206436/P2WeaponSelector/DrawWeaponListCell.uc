Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawWeaponListCell'
function DrawWeaponListCell()
{
	local @NULL C;

	W = WeaponGroups[GroupIdx].WList[ListIdx];
	GetP2EUtils().SetPos(C, CurPos.X, CurPos.Y);
	C.DrawColor = GroupCellColor;
	C.__NFUN_468__(GroupCellTex, CurGroupCellSize.X, CurGroupCellSize.Y, 0.0000000, 0.0000000, float(GroupCellTex.USize), float(GroupCellTex.VSize));
	C.DrawColor = NormalWeaponElementColor;
	// End:0x1DD
	if(__NFUN_132__(__NFUN_132__(__NFUN_154__(SelectedWListIndex, ListIdx), __NFUN_129__(W.HasAmmo())), __NFUN_129__(ValidHandsWeapon(W.Class))))
	{
		GetP2EUtils().SetPos(C, CurPos.X, CurPos.Y);
		// End:0x14B
		if(__NFUN_154__(SelectedWListIndex, ListIdx))
		{
			C.DrawColor = SelectedWeaponElementColor;			
		}
		else
		{
			// End:0x18E
			if(__NFUN_132__(__NFUN_129__(W.HasAmmo()), __NFUN_129__(ValidHandsWeapon(W.Class))))
			{
				C.DrawColor = NoAmmoWeaponColor;
			}
		}
		C.__NFUN_468__(SelectedGroupCellTex, CurGroupCellSize.X, CurGroupCellSize.Y, 0.0000000, 0.0000000, float(SelectedGroupCellTex.USize), float(SelectedGroupCellTex.VSize));
	}
	C.DrawColor = NormalWeaponElementColor;
	// End:0x238
	if(__NFUN_130__(__NFUN_119__(P2Weapon(W), none), __NFUN_119__(P2Weapon(W).OverrideHUDIcon, none)))
	{
		IconTex = P2Weapon(W).OverrideHUDIcon;		
	}
	else
	{
		// End:0x28D
		if(__NFUN_130__(__NFUN_119__(W.AmmoType, none), __NFUN_119__(W.AmmoType.Texture, none)))
		{
			IconTex = Texture(W.AmmoType.Texture);
		}
	}
	// End:0x444
	if(__NFUN_119__(IconTex, none))
	{
		// End:0x2DD
		if(__NFUN_177__(float(IconTex.USize), float(IconTex.VSize)))
		{
			IconScaleFact = __NFUN_172__(512.0000000, float(IconTex.VSize));			
		}
		else
		{
			IconScaleFact = __NFUN_172__(512.0000000, float(IconTex.USize));
		}
		iconsize.X = __NFUN_171__(__NFUN_171__(__NFUN_171__(float(IconTex.USize), IconScaleFact), WeaponListIconScale), CanvasScale);
		iconsize.Y = __NFUN_171__(__NFUN_171__(__NFUN_171__(float(IconTex.VSize), IconScaleFact), WeaponListIconScale), CanvasScale);
		IconPos.X = __NFUN_174__(CurPos.X, __NFUN_175__(__NFUN_172__(CurGroupCellSize.X, float(2)), __NFUN_172__(iconsize.X, float(2))));
		IconPos.Y = __NFUN_174__(CurPos.Y, __NFUN_175__(__NFUN_172__(CurGroupCellSize.Y, float(2)), __NFUN_172__(iconsize.Y, float(2))));
		GetP2EUtils().SetPos(C, IconPos.X, IconPos.Y);
		C.__NFUN_468__(IconTex, iconsize.X, iconsize.Y, 0.0000000, 0.0000000, float(IconTex.USize), float(IconTex.VSize));
	}
	AmmoPct = GetP2EUtils().GetAmmoPercent(W);
	// End:0x4BD
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(W.AmmoType, none), __NFUN_119__(P2AmmoInv(W.AmmoType), none)), __NFUN_129__(P2AmmoInv(W.AmmoType).bShowAmmoOnHud)))
	{
		AmmoPct = -1.0000000;
	}
	// End:0x616
	if(__NFUN_181__(AmmoPct, -1.0000000))
	{
		AmmoBarPos.X = CurPos.X;
		AmmoBarPos.Y = __NFUN_174__(CurPos.Y, __NFUN_175__(CurGroupCellSize.Y, __NFUN_171__(CurGroupCellSize.Y, AmmoBarHeightFact)));
		GetP2EUtils().SetPos(C, AmmoBarPos.X, AmmoBarPos.Y);
		C.DrawColor = AmmoBarBGColor;
		C.__NFUN_468__(Texture'Engine.WhiteSquareTexture', CurGroupCellSize.X, __NFUN_171__(CurGroupCellSize.Y, AmmoBarHeightFact), 0.0000000, 0.0000000, 16.0000000, 16.0000000);
		GetP2EUtils().SetPos(C, AmmoBarPos.X, AmmoBarPos.Y);
		C.DrawColor = AmmoBarColor;
		C.__NFUN_468__(Texture'Engine.WhiteSquareTexture', __NFUN_171__(CurGroupCellSize.X, AmmoPct), __NFUN_171__(CurGroupCellSize.Y, AmmoBarHeightFact), 0.0000000, 0.0000000, 16.0000000, 16.0000000);
	}
	return;
}

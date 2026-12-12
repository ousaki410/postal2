Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawWeapon'
simulated function DrawWeapon()
{
	local @NULL Canvas;

	// End:0x815
	if(__NFUN_130__(__NFUN_119__(PawnOwner.Weapon, none), __NFUN_119__(P2AmmoInv(PawnOwner.Weapon.AmmoType), none)))
	{
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		UseTex = Texture(SectionBackground[2]);
		backgroundPosX = __NFUN_175__(__NFUN_171__(IconPos[WeapIndex].X, Canvas.ClipX), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 2))));
		backgroundPosY = __NFUN_175__(__NFUN_171__(__NFUN_174__(IconPos[WeapIndex].Y, 0.0220000), CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.VSize, 2))));
		Canvas.SetPos(backgroundPosX, backgroundPosY);
		Canvas.DrawIcon(Texture(SectionBackground[2]), Scale);
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		// End:0x1B5
		if(__NFUN_130__(__NFUN_119__(P2Weapon(PawnOwner.Weapon), none), __NFUN_119__(P2Weapon(PawnOwner.Weapon).OverrideHUDIcon, none)))
		{
			UseTex = P2Weapon(PawnOwner.Weapon).OverrideHUDIcon;			
		}
		else
		{
			UseTex = Texture(PawnOwner.Weapon.AmmoType.Texture);
		}
		// End:0x2D8
		if(__NFUN_119__(UseTex, none))
		{
			UseScale = __NFUN_172__(64.0000000, float(UseTex.VSize));
			Canvas.SetPos(__NFUN_174__(backgroundPosX, __NFUN_175__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).USize), Scale), float(2)), __NFUN_171__(__NFUN_171__(float(__NFUN_145__(UseTex.USize, 2)), UseScale), Scale))), __NFUN_174__(backgroundPosY, __NFUN_175__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).VSize), Scale), 2.5000000), __NFUN_171__(__NFUN_171__(float(__NFUN_145__(UseTex.VSize, 2)), UseScale), Scale))));
			Canvas.DrawIcon(UseTex, __NFUN_171__(UseScale, Scale));
		}
		// End:0x54D
		if(P2AmmoInv(PawnOwner.Weapon.AmmoType).bShowAmmoOnHud)
		{
			// End:0x38D
			if(P2AmmoInv(PawnOwner.Weapon.AmmoType).bShowAmmoAsPercent)
			{
				str1 = __NFUN_112__(__NFUN_112__("", string(int(__NFUN_172__(__NFUN_171__(100.0000000, float(PawnOwner.Weapon.AmmoType.AmmoAmount)), float(PawnOwner.Weapon.AmmoType.MaxAmmo))))), "%");				
			}
			else
			{
				// End:0x440
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(PawnOwner.Weapon), none), __NFUN_155__(int(P2Weapon(PawnOwner.Weapon).default.ReloadCount), 0)), __NFUN_129__(P2Weapon(PawnOwner.Weapon).bHideReloadCount)))
				{
					str1 = __NFUN_112__(__NFUN_112__(string(P2Weapon(PawnOwner.Weapon).ReloadCount), "/"), string(PawnOwner.Weapon.AmmoType.AmmoAmount));					
				}
				else
				{
					str1 = __NFUN_112__("", string(PawnOwner.Weapon.AmmoType.AmmoAmount));
					// End:0x4C9
					if(P2AmmoInv(PawnOwner.Weapon.AmmoType).bShowMaxAmmoOnHud)
					{
						str1 = __NFUN_112__(__NFUN_112__(str1, "/"), string(PawnOwner.Weapon.AmmoType.MaxAmmo));
					}
				}
			}
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).USize), Scale), 1.2500000)), __NFUN_174__(backgroundPosY, __NFUN_174__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).VSize), Scale), 1.5000000), 0.0400000)), str1, 2,, 1);
		}
		myweap = P2Weapon(PawnOwner.Weapon);
		// End:0x589
		if(__NFUN_119__(myweap, none))
		{
			str1 = myweap.GetFiringMode();			
		}
		else
		{
			str1 = "";
		}
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).USize), Scale), 1.2500000)), __NFUN_174__(backgroundPosY, __NFUN_174__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[2]).VSize), Scale), 2.0000000), 0.0400000)), __NFUN_112__("", str1), 1,, 1);
		myweap = P2Weapon(PawnOwner.Weapon);
		// End:0x815
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(myweap, none), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfo(Level.Game).AllowInventoryHints()))
		{
			// End:0x815
			if(__NFUN_132__(__NFUN_177__(WeapHintDeathTime, Level.TimeSeconds), __NFUN_180__(WeapHintDeathTime, -1.0000000)))
			{
				UseTex = Texture(SectionBackground[2]);
				// End:0x72A
				if(__NFUN_123__(WeapHint1, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[WeapIndex].Y, WeapTextPos[0].Y), CanvasHeight), WeapHint1, 0, true, 1);
				}
				// End:0x79F
				if(__NFUN_123__(WeapHint2, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[WeapIndex].Y, WeapTextPos[1].Y), CanvasHeight), WeapHint2, 0, true, 1);
				}
				// End:0x815
				if(__NFUN_123__(WeapHint3, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[WeapIndex].Y, WeapTextPos[2].Y), CanvasHeight), WeapHint3, 0, true, 1);
				}
			}
		}
	}
	return;
}

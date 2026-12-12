Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawInventory'
simulated function DrawInventory()
{
	local @NULL Canvas;

	Canvas.Style = 2;
	Canvas.DrawColor = DefaultIconColor;
	UseTex = Texture(SectionBackground[0]);
	backgroundPosX = __NFUN_175__(__NFUN_171__(IconPos[InvIndex].X, Canvas.ClipX), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 2))));
	backgroundPosY = __NFUN_175__(__NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, 0.0220000), CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.VSize, 2))));
	Canvas.SetPos(backgroundPosX, backgroundPosY);
	Canvas.DrawIcon(Texture(SectionBackground[0]), Scale);
	// End:0x123
	foreach PawnOwner.__NFUN_307__(Class'Engine.UseTrigger', UseT)
	{
		// End:0x122
		if(UseT.bInitiallyActive)
		{
			// End:0x123
			break;
		}		
	}	
	CurrentItem = P2PowerupInv(PawnOwner.SelectedItem);
	// End:0x8AC
	if(__NFUN_132__(__NFUN_119__(CurrentItem, none), __NFUN_119__(UseT, none)))
	{
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		// End:0x1DE
		if(__NFUN_119__(UseT, none))
		{
			UseTex = UseT.HUDIcon;
			UseScale = __NFUN_172__(64.0000000, float(UseTex.VSize));
			useoff = __NFUN_169__(__NFUN_175__(__NFUN_171__(float(UseTex.USize), UseScale), float(64)));			
		}
		else
		{
			UseTex = Texture(CurrentItem.Icon);
			UseScale = __NFUN_172__(64.0000000, float(UseTex.VSize));
			useoff = __NFUN_169__(__NFUN_175__(__NFUN_171__(float(UseTex.USize), UseScale), float(64)));
		}
		Canvas.SetPos(__NFUN_174__(__NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[0]).USize), Scale), float(4))), useoff), __NFUN_174__(__NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[0]).VSize), Scale), float(8))), __NFUN_171__(CurrentItem.IconOffsetY, float(UseTex.VSize))));
		Canvas.DrawIcon(UseTex, __NFUN_171__(UseScale, Scale));
		// End:0x3ED
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(UseT, none), CurrentItem.bDisplayAmount), __NFUN_177__(CurrentItem.Amount, float(1))))
		{
			// End:0x351
			if(__NFUN_129__(CurrentItem.bDisplayAsFloat))
			{
				Str = __NFUN_112__("", string(int(CurrentItem.Amount)));				
			}
			else
			{
				Str = __NFUN_112__("", string(CurrentItem.Amount));
			}
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[0]).USize), Scale), 1.2500000)), __NFUN_174__(backgroundPosY, __NFUN_174__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[0]).VSize), Scale), 1.5000000), 0.0400000)), Str, 2,, 1);
		}
		// End:0x482
		if(__NFUN_119__(UseT, none))
		{
			// End:0x47F
			if(__NFUN_123__(UseT.Message, ""))
			{
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[0].Y), CanvasHeight), UseT.Message, 0, true, 1);
			}			
		}
		else
		{
			// End:0x5BB
			if(__NFUN_132__(OurPlayer.GetBriberyHints(str1, str2), OurPlayer.GetSellItemHints(str1, str2)))
			{
				UseTex = Texture(SectionBackground[0]);
				// End:0x543
				if(__NFUN_123__(str1, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[0].Y), CanvasHeight), str1, 0, true, 1);
				}
				// End:0x5B8
				if(__NFUN_123__(str2, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[1].Y), CanvasHeight), str2, 0, true, 1);
				}				
			}
			else
			{
				// End:0x8AC
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfo(Level.Game).AllowInventoryHints()))
				{
					// End:0x711
					if(OurPlayer.GetMuggerHints(str1, str2))
					{
						UseTex = Texture(SectionBackground[0]);
						// End:0x699
						if(__NFUN_123__(str1, ""))
						{
							MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[0].Y), CanvasHeight), str1, 0, true, 1);
						}
						// End:0x70E
						if(__NFUN_123__(str2, ""))
						{
							MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[1].Y), CanvasHeight), str2, 0, true, 1);
						}						
					}
					else
					{
						// End:0x8AC
						if(__NFUN_132__(__NFUN_177__(InvHintDeathTime, Level.TimeSeconds), __NFUN_180__(InvHintDeathTime, -1.0000000)))
						{
							UseTex = Texture(SectionBackground[0]);
							// End:0x7C1
							if(__NFUN_123__(InvHint1, ""))
							{
								MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[0].Y), CanvasHeight), InvHint1, 0, true, 1);
							}
							// End:0x836
							if(__NFUN_123__(InvHint2, ""))
							{
								MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[1].Y), CanvasHeight), InvHint2, 0, true, 1);
							}
							// End:0x8AC
							if(__NFUN_123__(InvHint3, ""))
							{
								MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[InvIndex].Y, InvTextPos[2].Y), CanvasHeight), InvHint3, 0, true, 1);
							}
						}
					}
				}
			}
		}
	}
	return;
}

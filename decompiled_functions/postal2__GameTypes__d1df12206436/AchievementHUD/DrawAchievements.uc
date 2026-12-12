Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AchievementHUD.DrawAchievements'
function DrawAchievements()
{
	local @NULL Canvas;

	// End:0x2C8
	if(__NFUN_123__(AchName, ""))
	{
		PosX = __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.0200000, CanvasWidth));
		// End:0x85
		if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, AchTimeStart), 0.2500000))
		{
			PosY = __NFUN_175__(CanvasHeight, __NFUN_172__(__NFUN_171__(__NFUN_175__(CanvasHeight, __NFUN_171__(0.8300000, CanvasHeight)), __NFUN_175__(Level.TimeSeconds, AchTimeStart)), 0.2500000));			
		}
		else
		{
			// End:0x100
			if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, AchTimeStart), __NFUN_174__(5.0000000, 0.2500000)))
			{
				PosY = __NFUN_175__(CanvasHeight, __NFUN_172__(__NFUN_171__(__NFUN_175__(CanvasHeight, __NFUN_171__(0.8300000, CanvasHeight)), __NFUN_175__(__NFUN_174__(5.0000000, __NFUN_171__(float(2), 0.2500000)), __NFUN_175__(Level.TimeSeconds, AchTimeStart))), 0.2500000));				
			}
			else
			{
				// End:0x139
				if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, AchTimeStart), __NFUN_174__(5.0000000, __NFUN_171__(float(2), 0.2500000))))
				{
					AchName = "";
					return;					
				}
				else
				{
					PosY = __NFUN_171__(0.8300000, CanvasHeight);
				}
			}
		}
		Scale = __NFUN_172__(__NFUN_171__(0.1500000, CanvasHeight), float(AchIcon.USize));
		Canvas.Style = 1;
		Canvas.DrawColor = DefaultIconColor;
		Canvas.SetPos(PosX, PosY);
		Canvas.DrawIcon(AchIcon, Scale);
		__NFUN_184__(PosX, __NFUN_174__(__NFUN_171__(float(AchIcon.USize), Scale), __NFUN_171__(0.0200000, CanvasWidth)));
		MyFont.DrawTextEx(Canvas, CanvasWidth, PosX, PosY, UnlockMsg, 2, false, 0, MyFont.default.TextColor);
		__NFUN_184__(PosY, __NFUN_171__(0.0400000, CanvasHeight));
		MyFont.DrawTextEx(Canvas, CanvasWidth, PosX, PosY, AchName, 1, true, 0, WhiteColor);
		__NFUN_184__(PosY, __NFUN_171__(0.0400000, CanvasHeight));
		MyFont.DrawTextEx(Canvas, CanvasWidth, PosX, PosY, AchDesc, 1, true, 0, WhiteColor);
		__NFUN_184__(PosY, __NFUN_171__(0.0400000, CanvasHeight));
	}
	return;
}

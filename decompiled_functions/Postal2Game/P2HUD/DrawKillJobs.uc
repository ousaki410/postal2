Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawKillJobs'
function DrawKillJobs()
{
	local @NULL Canvas;

	useUltraWideOffsetX = 0.0000000;
	idx = 0;
	J0x12:

	// End:0x575 [Loop If]
	if(__NFUN_150__(idx, OurPlayer.KillJobs.Length))
	{
		OurPlayer.GetKillJobValues(idx, usecount, UseMax, bPercentageDisplay);
		// End:0x1FE
		if(__NFUN_130__(OurPlayer.KillJobs[idx].bWillow, __NFUN_129__(OurPlayer.ForceOldBossHealthMeter(idx))))
		{
			// End:0xBD
			if(OurPlayer.DebugEnabled())
			{
				Str = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("(", string(usecount)), "/"), string(UseMax)), ")");
			}
			backgroundPosX = __NFUN_172__(CanvasWidth, float(2));
			backgroundPosY = __NFUN_171__(__NFUN_174__(__NFUN_174__(KillPos.Y, -0.0610000), __NFUN_171__(KillOffset.Y, float(idx))), CanvasHeight);
			BarLength = __NFUN_172__(CanvasWidth, 2.5000000);
			BarHeight = __NFUN_172__(CanvasHeight, 70.0000000);
			DrawPercBarDebug(Canvas, backgroundPosX, backgroundPosY, BarLength, BarHeight, 1.0000000, RedColor, __NFUN_172__(float(usecount), float(UseMax)), true);
			MyFont.TextColor = WhiteColor;
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_175__(__NFUN_174__(backgroundPosX, __NFUN_172__(CanvasWidth, float(200))), __NFUN_172__(BarLength, float(2))), __NFUN_174__(backgroundPosY, __NFUN_172__(BarHeight, float(10))), __NFUN_168__(OurPlayer.KillJobs[idx].WillowText, Str), 0);
			MyFont.TextColor = MyFont.default.TextColor;
			// [Explicit Continue]
			goto J0x56B;
		}
		backgroundPosX = __NFUN_174__(UltraWideOffsetX, __NFUN_171__(__NFUN_174__(__NFUN_174__(KillPos.X, HudBackgroundXOffset), __NFUN_171__(KillOffset.X, float(idx))), CanvasWidth));
		backgroundPosY = __NFUN_171__(__NFUN_174__(__NFUN_174__(KillPos.Y, -0.0610000), __NFUN_171__(KillOffset.Y, float(idx))), CanvasHeight);
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		Canvas.SetPos(backgroundPosX, backgroundPosY);
		Canvas.DrawIcon(KillBkgd, Scale);
		UseScale = __NFUN_172__(64.0000000, float(OurPlayer.KillJobs[idx].HUDIcon.VSize));
		Canvas.SetPos(__NFUN_174__(__NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(KillBkgd.USize), Scale), float(4))), __NFUN_171__(__NFUN_171__(__NFUN_171__(OurPlayer.KillJobs[idx].ShakeKillTime, __NFUN_175__(__NFUN_195__(), 0.5000000)), 0.0100000), CanvasWidth)), __NFUN_174__(__NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(KillBkgd.VSize), Scale), float(8))), __NFUN_171__(__NFUN_171__(__NFUN_171__(OurPlayer.KillJobs[idx].ShakeKillTime, __NFUN_175__(__NFUN_195__(), 0.5000000)), 0.0100000), CanvasHeight)));
		Canvas.DrawIcon(OurPlayer.KillJobs[idx].HUDIcon, __NFUN_171__(UseScale, Scale));
		// End:0x48B
		if(__NFUN_154__(bPercentageDisplay, 1))
		{
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(__NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(KillBkgd.USize), Scale), 1.5000000)), 0.0020000), __NFUN_174__(__NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(KillBkgd.VSize), Scale), 1.5000000)), 0.0400000), __NFUN_112__(__NFUN_112__("", string(int(__NFUN_172__(__NFUN_171__(100.0000000, float(usecount)), float(UseMax))))), "%"), 2);
			// [Explicit Continue]
			goto J0x56B;
		}
		// End:0x4D4
		if(__NFUN_130__(__NFUN_119__(OurPlayer.KillJobs[idx].BossPawn, none), __NFUN_129__(OurPlayer.DebugEnabled())))
		{
			Str = __NFUN_112__("", string(usecount));			
		}
		else
		{
			Str = __NFUN_112__(__NFUN_112__(__NFUN_112__("", string(usecount)), "/"), string(UseMax));
		}
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(__NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(KillBkgd.USize), Scale), 1.5000000)), 0.0020000), __NFUN_174__(__NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(KillBkgd.VSize), Scale), 1.5000000)), 0.0400000), Str, 2);
		J0x56B:

		__NFUN_165__(idx);
		// [Loop Continue]
		goto J0x12;
	}
	return;
}

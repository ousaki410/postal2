Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawDeadMessage'
simulated function DrawDeadMessage()
{
	local @NULL Canvas;

	// End:0xB4
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), Level.IsDemoBuild()))
	{
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8500000, CanvasHeight), DeadDemoMessage1, 2, false, 2);
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8900000, CanvasHeight), DeadDemoMessage2, 2, false, 2);		
	}
	else
	{
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8500000, CanvasHeight), DeadMessage1, 2, false, 2);
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8900000, CanvasHeight), DeadMessage2, 2, false, 2);
	}
	// End:0x2A4
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), OurPlayer.GetDeathHints(strs)))
	{
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, 180);
		Canvas.__NFUN_466__(BlackBox, float(Canvas.SizeX), __NFUN_171__(float(Canvas.SizeY), __NFUN_174__(__NFUN_174__(0.0500000, __NFUN_171__(0.0350000, float(strs.Length))), 0.0100000)), 0.0000000, 0.0000000, float(BlackBox.USize), float(BlackBox.VSize));
		UseY = 0.0500000;
		i = 0;
		J0x237:

		// End:0x2A4 [Loop If]
		if(__NFUN_150__(i, strs.Length))
		{
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(UseY, CanvasHeight), strs[i], 1, false, 2);
			__NFUN_184__(UseY, 0.0350000);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x237;
		}
	}
	return;
}

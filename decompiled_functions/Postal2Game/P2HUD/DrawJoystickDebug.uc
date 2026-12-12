Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawJoystickDebug'
simulated function DrawJoystickDebug()
{
	local @NULL Canvas;

	SaveColor = Canvas.DrawColor;
	UseColor.A = 255;
	UseColor.R = 255;
	UseColor.G = 255;
	UseColor.B = 255;
	// End:0xBA
	if(__NFUN_181__(OurPlayer.OldaTurn, float(0)))
	{
		DrawPercBarDebug(Canvas, 20.0000000, 50.0000000, __NFUN_172__(__NFUN_186__(OurPlayer.OldaTurn), float(10)), 30.0000000, 1.0000000, UseColor, __NFUN_172__(__NFUN_186__(OurPlayer.UseaTurn), __NFUN_186__(OurPlayer.OldaTurn)));
	}
	// End:0x12C
	if(__NFUN_181__(OurPlayer.OldaLookUp, float(0)))
	{
		DrawPercBarDebug(Canvas, 20.0000000, 90.0000000, __NFUN_172__(__NFUN_186__(OurPlayer.OldaLookUp), float(10)), 30.0000000, 1.0000000, UseColor, __NFUN_172__(__NFUN_186__(OurPlayer.UseaLookUp), __NFUN_186__(OurPlayer.OldaLookUp)));
	}
	return;
}

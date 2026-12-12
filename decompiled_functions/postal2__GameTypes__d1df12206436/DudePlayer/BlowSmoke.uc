Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.BlowSmoke'
simulated function BlowSmoke()
{
	local @NULL smokecolor;

	// End:0x6A
	if(bBehindView)
	{
		UseLoc = P2MoCapPawn(Pawn).myHead.Location;
		userot = P2MoCapPawn(Pawn).myHead.Rotation;
		useoffset = __NFUN_175__(Pawn.EyeHeight, float(8));		
	}
	else
	{
		UseLoc = ViewTarget.Location;
		userot = ViewTarget.Rotation;
		useoffset = 0.0000000;
		CalcFirstPersonView(UseLoc, userot);
	}
	smokeff = __NFUN_278__(Class'FX.PipeSmokeFPS', Pawn,, UseLoc, userot);
	smokeff.SetDirection(Pawn.Velocity, useoffset);
	smokeff.TintIt(smokecolor);
	return;
}

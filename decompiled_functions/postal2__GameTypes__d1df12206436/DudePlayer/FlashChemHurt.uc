Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.FlashChemHurt'
function FlashChemHurt()
{
	local @NULL cheme;

	// End:0x8E
	if(__NFUN_129__(bBehindView))
	{
		UseLoc = ViewTarget.Location;
		userot = ViewTarget.Rotation;
		useoffset = 0.0000000;
		CalcFirstPersonView(UseLoc, userot);
		cheme = __NFUN_278__(Class'FX.ChemHurtEmitter', MyPawn,, UseLoc, userot);
		cheme.SetDirection(Pawn.Velocity, 0.0000000);
	}
	return;
}

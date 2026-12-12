Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	MyPawn = MonsterBitch(aPawn);
	// End:0x54
	if(__NFUN_114__(MyPawn, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "does not have a MonsterBitch pawn!"));		
	}
	else
	{
		MyPawn.__NFUN_3970__(0);
		Origin = MyPawn.Location;
		DesiredRotation = MyPawn.Rotation;
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.DervishAttach.EndState'
function EndState()
{
	// End:0x25
	if(__NFUN_119__(AttachPawn, none))
	{
		MyPawn.__NFUN_267__(AttachPawn.Location);
	}
	// End:0x70
	if(__NFUN_130__(AttachPawn.IsPlayerPawn(), __NFUN_119__(P2Player(AttachPawn.Controller), none)))
	{
		P2Player(AttachPawn.Controller).AttachedCat = none;
	}
	AttachPawn = none;
	CatPawn(MyPawn).StopAttachDervish();
	SetAttacker(none);
	return;
}

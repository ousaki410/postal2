Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NowServingBoard.Touch'
event Touch()
{
	local @NULL Other;

	super(Actor).Touch(Other);
	// End:0x7C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
	{
		DudeWaiting = Pawn(Other);
		Instigator = Pawn(Other);
		UpdateTimer();
	}
	return;
}

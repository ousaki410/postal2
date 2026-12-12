Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.RememberEndTarget'
function RememberEndTarget()
{
	// End:0x19
	if(__NFUN_119__(EndGoal, none))
	{
		OldEndGoal = EndGoal;		
	}
	else
	{
		OldEndGoal = none;
		OldEndPoint = endpoint;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(Pawn), " end goal "), string(EndGoal)), " old goal "), string(OldEndGoal)));
	return;
}

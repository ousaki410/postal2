Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.AddDeadBody'
function AddDeadBody()
{
	local @NULL NewBody;

	// End:0x7F
	if(__NFUN_130__(__NFUN_119__(NewBody, none), __NFUN_129__(NewBody.bDeleteMe)))
	{
		// End:0x45
		if(__NFUN_114__(BodiesListStart, none))
		{
			BodiesListStart = NewBody;
			BodiesListEnd = NewBody;			
		}
		else
		{
			NewBody.MyNextDead = BodiesListStart;
			BodiesListStart.MyPrevDead = NewBody;
			BodiesListStart = NewBody;
		}
		__NFUN_165__(BodiesTotal);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DestroyHeadBoltons'
function DestroyHeadBoltons()
{
	local int i;

	// End:0x9C
	if(__NFUN_119__(myHead, none))
	{
		i = 0;
		J0x12:

		// End:0x9C [Loop If]
		if(__NFUN_150__(i, 8))
		{
			// End:0x92
			if(__NFUN_130__(__NFUN_119__(Boltons[i].part, none), Boltons[i].bAttachToHead))
			{
				myHead.DetachFromBone(Boltons[i].part);
				Boltons[i].part.__NFUN_279__();
				Boltons[i].part = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
	}
	return;
}

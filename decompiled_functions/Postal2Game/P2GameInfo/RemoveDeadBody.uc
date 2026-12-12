Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.RemoveDeadBody'
function RemoveDeadBody()
{
	local @NULL NewBody;

	// End:0x1D8
	if(__NFUN_119__(NewBody, none))
	{
		curone = BodiesListStart;
		J0x16:

		// End:0x49 [Loop If]
		if(__NFUN_130__(__NFUN_119__(curone, none), __NFUN_119__(curone, NewBody)))
		{
			curone = curone.MyNextDead;
			// [Loop Continue]
			goto J0x16;
		}
		// End:0x1D8
		if(__NFUN_114__(curone, NewBody))
		{
			// End:0xE7
			if(__NFUN_130__(__NFUN_114__(curone.MyPrevDead, none), __NFUN_114__(curone.MyNextDead, none)))
			{
				BodiesListStart = none;
				BodiesListEnd = none;
				// End:0xE4
				if(__NFUN_151__(BodiesTotal, 1))
				{
					__NFUN_232__(__NFUN_112__(" thought it was end of list, but has more bodies, last one: ", string(NewBody)));
				}				
			}
			else
			{
				// End:0x124
				if(__NFUN_119__(curone.MyPrevDead, none))
				{
					curone.MyPrevDead.MyNextDead = curone.MyNextDead;					
				}
				else
				{
					// End:0x15C
					if(__NFUN_119__(curone.MyNextDead, none))
					{
						BodiesListStart = curone.MyNextDead;
						BodiesListStart.MyPrevDead = none;
					}
				}
				// End:0x199
				if(__NFUN_119__(curone.MyNextDead, none))
				{
					curone.MyNextDead.MyPrevDead = curone.MyPrevDead;					
				}
				else
				{
					// End:0x1D1
					if(__NFUN_119__(curone.MyPrevDead, none))
					{
						BodiesListEnd = curone.MyPrevDead;
						BodiesListEnd.MyNextDead = none;
					}
				}
			}
			__NFUN_166__(BodiesTotal);
		}
	}
	return;
}

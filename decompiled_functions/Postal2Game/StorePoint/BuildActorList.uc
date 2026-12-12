Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.StorePoint.BuildActorList'
function BuildActorList()
{
	local array<@NULL> CheckList;

	// End:0x15F
	if(__NFUN_255__(UseTag, 'None'))
	{
		i = 0;
		// End:0xFF
		foreach __NFUN_304__(Class'Engine.Actor', CheckA, UseTag)
		{
			// End:0xFE
			if(__NFUN_130__(__NFUN_119__(CheckA, self), __NFUN_129__(CheckA.bDeleteMe)))
			{
				// End:0xBA
				if(__NFUN_150__(i, MaxActors))
				{
					Dist = __NFUN_225__(__NFUN_216__(CheckA.Location, Location));
					CheckList.Insert(i, 1);
					CheckList[i].LinkActor = CheckA;
					CheckList[i].Dist = Dist;
					__NFUN_165__(i);
					// End:0xFE
					continue;
				}
				__NFUN_231__(__NFUN_112__(string(self), " ERROR: StorePoint: Tried to add too many actors to list"));
				// End:0xFF
				break;
			}			
		}		
		// End:0x13E
		if(__NFUN_154__(i, 0))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: could not match with tag "), string(UseTag)));
		}
		// End:0x15C
		if(__NFUN_151__(CheckList.Length, 0))
		{
			InitMe = CheckList[0].LinkActor;
		}		
	}
	else
	{
		LinkToActor = none;
	}
	return;
}

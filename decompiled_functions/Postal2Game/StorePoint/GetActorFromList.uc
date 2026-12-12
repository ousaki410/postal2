Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.StorePoint.GetActorFromList'
function GetActorFromList()
{
	local @NULL personc;

	startIndex = __NFUN_167__(CheckList.Length);
	pickIndex = startIndex;
	Count = 0;
	// End:0xE1
	if(__NFUN_119__(personc, none))
	{
		J0x2B:

		// End:0xE1 [Loop If]
		if(__NFUN_130__(__NFUN_129__(bChoiceValid), __NFUN_150__(Count, CheckList.Length)))
		{
			CheckP = InterestPoint(CheckList[pickIndex].LinkActor);
			// End:0xCF
			if(__NFUN_119__(CheckP, none))
			{
				// End:0xC4
				if(__NFUN_129__(CheckP.CheckToAllow(personc.MyPawn, personc.MyPawn, personc)))
				{
					__NFUN_165__(pickIndex);
					// End:0xC1
					if(__NFUN_153__(pickIndex, CheckList.Length))
					{
						pickIndex = 0;
					}					
				}
				else
				{
					bChoiceValid = true;
				}
				// [Explicit Continue]
				goto J0xD7;
			}
			bChoiceValid = true;
			J0xD7:

			__NFUN_165__(Count);
			// [Loop Continue]
			goto J0x2B;
		}
	}
	// End:0xFE
	if(bChoiceValid)
	{
		return CheckList[pickIndex].LinkActor;		
	}
	else
	{
		return none;
	}
	return;
}

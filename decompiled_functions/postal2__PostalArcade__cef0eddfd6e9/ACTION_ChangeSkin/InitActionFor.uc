Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_ChangeSkin.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x43
	if(__NFUN_132__(__NFUN_255__(ActorTag, 'None'), __NFUN_255__(ActorTag, 'None')))
	{
		// End:0x42
		foreach C.__NFUN_304__(Class'Engine.Actor', Other, ActorTag)
		{
			// End:0x42
			break;			
		}		
	}
	// End:0x10C
	if(__NFUN_114__(Other, none))
	{
		i = 0;
		J0x55:

		// End:0x98 [Loop If]
		if(__NFUN_150__(i, NewBodySkins.Length))
		{
			C.Pawn.Skins[i] = NewBodySkins[i];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x55;
		}
		// End:0x109
		if(__NFUN_119__(P2MoCapPawn(C.Pawn), none))
		{
			i = 0;
			J0xB8:

			// End:0x109 [Loop If]
			if(__NFUN_150__(i, NewHeadSkins.Length))
			{
				P2MoCapPawn(C.Pawn).myHead.Skins[i] = NewHeadSkins[i];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xB8;
			}
		}		
	}
	else
	{
		i = 0;
		J0x113:

		// End:0x14D [Loop If]
		if(__NFUN_150__(i, NewActorSkins.Length))
		{
			Other.Skins[i] = NewActorSkins[i];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x113;
		}
	}
	return false;
	return;
}

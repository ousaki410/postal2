Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.WitchDoctor'
exec function WitchDoctor()
{
	local @NULL P;

	// End:0x1B
	if(__NFUN_129__(RecordCheater("WitchDoctor", true)))
	{
		return;
	}
	// End:0x1D5
	foreach Outer.__NFUN_313__(Class'Postal2Game.P2MoCapPawn', P)
	{
		// End:0x1D4
		if(__NFUN_119__(P.myHead, none))
		{
			// End:0x85
			if(__NFUN_178__(P.myHead.DrawScale, __NFUN_172__(P.myHead.default.DrawScale, 2.0000000)))
			{				
				return;
			}
			P.myHead.SetDrawScale(__NFUN_172__(P.myHead.DrawScale, 2.0000000));
			P.myHead.__NFUN_283__(__NFUN_172__(P.myHead.CollisionRadius, 2.0000000), __NFUN_172__(P.myHead.CollisionHeight, 2.0000000));
			i = 0;
			J0x113:

			// End:0x1D4 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x1CA
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.Boltons[i].bInActive), P.Boltons[i].bAttachToHead), __NFUN_119__(P.Boltons[i].part, none)))
				{
					P.Boltons[i].part.SetDrawScale(__NFUN_172__(P.Boltons[i].part.DrawScale, 2.0000000));
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x113;
			}
		}		
	}	
	return;
}

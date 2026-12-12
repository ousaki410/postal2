Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.EgoBoost'
exec function EgoBoost()
{
	local @NULL P;

	// End:0x18
	if(__NFUN_129__(RecordCheater("EgoBoost", true)))
	{
		return;
	}
	// End:0x1D8
	foreach Outer.__NFUN_313__(Class'Postal2Game.P2MoCapPawn', P)
	{
		// End:0x1D7
		if(__NFUN_119__(P.myHead, none))
		{
			// End:0x88
			if(__NFUN_179__(P.myHead.DrawScale, __NFUN_171__(__NFUN_171__(P.myHead.default.DrawScale, 2.0000000), float(5))))
			{				
				return;
			}
			P.myHead.SetDrawScale(__NFUN_171__(P.myHead.DrawScale, 2.0000000));
			P.myHead.__NFUN_283__(__NFUN_171__(P.myHead.CollisionRadius, 2.0000000), __NFUN_171__(P.myHead.CollisionHeight, 2.0000000));
			i = 0;
			J0x116:

			// End:0x1D7 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x1CD
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.Boltons[i].bInActive), P.Boltons[i].bAttachToHead), __NFUN_119__(P.Boltons[i].part, none)))
				{
					P.Boltons[i].part.SetDrawScale(__NFUN_171__(P.Boltons[i].part.DrawScale, 2.0000000));
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x116;
			}
		}		
	}	
	return;
}

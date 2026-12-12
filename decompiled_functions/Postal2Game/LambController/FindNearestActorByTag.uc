Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.FindNearestActorByTag'
function FindNearestActorByTag()
{
	local name UseTag;

	// End:0xCE
	if(__NFUN_255__(UseTag, 'None'))
	{
		Dist = 100000.0000000;
		keepdist = Dist;
		// End:0xC7
		foreach __NFUN_304__(Class'Engine.Actor', CheckA, UseTag)
		{
			// End:0xC6
			if(__NFUN_130__(__NFUN_129__(CheckA.bDeleteMe), __NFUN_132__(__NFUN_114__(Pawn(CheckA), none), __NFUN_151__(Pawn(CheckA).Health, 0))))
			{
				Dist = __NFUN_225__(__NFUN_216__(CheckA.Location, Pawn.Location));
				// End:0xC6
				if(__NFUN_176__(Dist, keepdist))
				{
					LastValid = CheckA;
					Dist = keepdist;
				}
			}			
		}		
		return LastValid;
	}
	return none;
	return;
}

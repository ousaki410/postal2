Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.FindBodyPart'
function FindBodyPart()
{
	local @NULL HitPoint;

	// End:0xC2
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIsDeathCrawling), __NFUN_129__(bIsKnockedOut)), __NFUN_155__(int(Physics), int(14))))
	{
		bratio = __NFUN_172__(__NFUN_175__(HitPoint.Z, Location.Z), CollisionHeight);
		// End:0x65
		if(__NFUN_177__(bratio, 0.7500000))
		{
			return 'MALE01 head';			
		}
		else
		{
			// End:0x7D
			if(__NFUN_177__(bratio, 0.2500000))
			{
				return 'MALE01 spine2';				
			}
			else
			{
				// End:0x95
				if(__NFUN_177__(bratio, 0.0000000))
				{
					return 'MALE01 pelvis';					
				}
				else
				{
					// End:0xAD
					if(__NFUN_177__(bratio, -0.2500000))
					{
						return 'MALE01 r calf';						
					}
					else
					{
						// End:0xC2
						if(__NFUN_177__(bratio, -0.5000000))
						{
							return 'MALE01 r foot';
						}
					}
				}
			}
		}
	}
	return;
}

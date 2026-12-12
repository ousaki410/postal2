Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LookAroundWithHead'
function LookAroundWithHead()
{
	local float randcheck;

	// End:0x5E
	if(__NFUN_176__(randcheck, rightfreq))
	{
		randblend = __NFUN_174__(__NFUN_172__(__NFUN_195__(), float(2)), 0.3000000);
		randtime = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_195__(), float(3)));
		MyPawn.PlayTurnHeadRightAnim(__NFUN_171__(randtime, speedfactor), randblend);
		return true;		
	}
	else
	{
		// End:0xBC
		if(__NFUN_176__(randcheck, leftfreq))
		{
			randblend = __NFUN_174__(__NFUN_172__(__NFUN_195__(), float(2)), 0.3000000);
			randtime = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_195__(), float(3)));
			MyPawn.PlayTurnHeadLeftAnim(__NFUN_171__(randtime, speedfactor), randblend);
			return true;			
		}
		else
		{
			// End:0x11A
			if(__NFUN_176__(randcheck, downfreq))
			{
				randblend = __NFUN_174__(__NFUN_172__(__NFUN_195__(), float(2)), 0.3000000);
				randtime = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_195__(), float(3)));
				MyPawn.PlayTurnHeadDownAnim(__NFUN_171__(randtime, speedfactor), randblend);
				return true;				
			}
			else
			{
				// End:0x175
				if(__NFUN_176__(randcheck, upfreq))
				{
					randblend = __NFUN_174__(__NFUN_172__(__NFUN_195__(), float(2)), 0.3000000);
					randtime = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_195__(), float(3)));
					MyPawn.PlayTurnHeadUpAnim(__NFUN_171__(randtime, speedfactor), randblend);
					return true;
				}
			}
		}
	}
	return false;
	return;
}

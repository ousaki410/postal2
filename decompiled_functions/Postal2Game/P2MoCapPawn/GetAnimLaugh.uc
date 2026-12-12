Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimLaugh'
simulated function GetAnimLaugh()
{
	local name ReturnValue;

	// End:0x78
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(P2GameInfoSingle(Level.Game).GetClassicAnimations())))
	{
		Seed = __NFUN_167__(3);
		// End:0x5B
		if(__NFUN_154__(Seed, 0))
		{
			return 's_laugh';			
		}
		else
		{
			// End:0x6F
			if(__NFUN_154__(Seed, 1))
			{
				return 'pl_laugh2';				
			}
			else
			{
				return 'pl_laugh3';
			}
		}		
	}
	else
	{
		return 's_laugh';
	}
	return;
}

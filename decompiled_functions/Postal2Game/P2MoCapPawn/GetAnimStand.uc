Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimStand'
simulated function GetAnimStand()
{
	local name ReturnValue;

	// End:0x18
	if(__NFUN_255__(SpecialHoldStandAnim, 'None'))
	{
		return SpecialHoldStandAnim;		
	}
	else
	{
		// End:0x27
		if(bNoExtendedAnims)
		{
			return 'holding_idle';
		}
	}
	// End:0x4B
	if(__NFUN_130__(bIsFeminine, __NFUN_154__(int(mood), int(0))))
	{
		return 'sf_base1';		
	}
	else
	{
		return 's_base1';
	}
	return;
}

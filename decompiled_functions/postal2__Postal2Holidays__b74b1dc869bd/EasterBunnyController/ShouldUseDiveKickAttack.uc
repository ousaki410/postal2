Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.ShouldUseDiveKickAttack'
function ShouldUseDiveKickAttack()
{
	local bool ReturnValue;

	bOnTopOfSomething = false;
	// End:0x3B
	foreach __NFUN_304__(Class'Postal2Holidays.OnTopVolume', OnTopVolume)
	{
		// End:0x3A
		if(PostalDude.IsInVolume(OnTopVolume))
		{
			bOnTopOfSomething = true;
			// End:0x3B
			break;
		}		
	}	
	bNextToTheDude = Pawn.IsInVolume(OnTopVolume);
	return __NFUN_130__(__NFUN_130__(bOnTopOfSomething, __NFUN_129__(bNextToTheDude)), IsDiveAttackClear());
	return;
}

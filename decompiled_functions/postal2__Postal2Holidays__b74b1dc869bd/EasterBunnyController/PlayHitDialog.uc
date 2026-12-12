Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.PlayHitDialog'
function PlayHitDialog()
{
	local int i;

	i = __NFUN_167__(HitSounds.Length);
	// End:0x73
	if(__NFUN_130__(__NFUN_130__(bPlayHitSound, __NFUN_132__(__NFUN_281__('Idle'), __NFUN_281__('MoveTowardPlayer'))), __NFUN_119__(HitSounds[i], none)))
	{
		Pawn.__NFUN_264__(HitSounds[i], 5, 1.0000000, false, 300.0000000);
		DisableHitDialog(HitSoundInterval);
	}
	return;
}

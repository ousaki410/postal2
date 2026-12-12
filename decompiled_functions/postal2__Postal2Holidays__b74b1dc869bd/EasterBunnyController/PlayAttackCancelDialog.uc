Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.PlayAttackCancelDialog'
function PlayAttackCancelDialog()
{
	local int i;

	// End:0x66
	if(__NFUN_176__(__NFUN_195__(), AttackCancelDialogChance))
	{
		i = __NFUN_167__(AttackCancelSounds.Length);
		// End:0x66
		if(__NFUN_119__(AttackCancelSounds[i], none))
		{
			Pawn.__NFUN_264__(AttackCancelSounds[i], 5, 1.0000000, false, 300.0000000);
			DisableHitDialog(GetSoundDuration(AttackCancelSounds[i]));
		}
	}
	return;
}

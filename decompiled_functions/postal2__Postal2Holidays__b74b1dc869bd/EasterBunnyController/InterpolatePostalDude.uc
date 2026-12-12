Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.InterpolatePostalDude'
function InterpolatePostalDude()
{
	local float UppercutTime;

	UppercutTime = FinisherAttack.UppercutTime;
	UppercutHeight.Z = GetFinisherJumpHeight();
	FinisherElapsedTime = 0.0000000;
	FinisherFinishTime = __NFUN_174__(__NFUN_175__(UppercutTime, __NFUN_171__(UppercutTime, FinisherUppercutPct)), FinisherAttack.JumpTime);
	FinisherUppercutStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, FinisherUppercutStartOffset));
	FinisherUppercutEnd = __NFUN_215__(FinisherUppercutStart, UppercutHeight);
	bFinisherInterp = true;
	PostalDude.__NFUN_3970__(4);
	PostalDude.TakeDamage(int(FinisherAttack.UppercutDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), FinisherAttack.UppercutDamageType);
	// End:0x11F
	if(__NFUN_119__(FinisherHitSound, none))
	{
		PostalDude.__NFUN_264__(FinisherHitSound, 2, 1.0000000, false, 300.0000000);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidDripFeeder.FinishingUp.ShrinkSize'
function ShrinkSize()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x193 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		__NFUN_182__(Emitters[i].StartSizeRange.X.Min, DampenEffects);
		__NFUN_182__(Emitters[i].StartSizeRange.X.Max, DampenEffects);
		__NFUN_182__(Emitters[i].StartSizeRange.Y.Min, DampenEffects);
		__NFUN_182__(Emitters[i].StartSizeRange.Y.Max, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Min, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Max, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Min, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Max, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Min, DampenEffects);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Max, DampenEffects);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x1CA
	if(__NFUN_176__(Emitters[0].StartSizeRange.X.Max, 0.1000000))
	{
		SeverLinks(0.0000000, false);
		__NFUN_113__('Dying');
	}
	return;
}

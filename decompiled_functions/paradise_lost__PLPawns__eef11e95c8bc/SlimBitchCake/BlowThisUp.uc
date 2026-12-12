Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchCake.BlowThisUp'
function BlowThisUp()
{
	local int Damage;

	// End:0x67
	if(__NFUN_119__(BreakEffectClass, none))
	{
		i = 0;
		J0x12:

		// End:0x67 [Loop If]
		if(__NFUN_150__(i, AdditionalEmitterOffsets.Length))
		{
			SpawnOffset = Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, AdditionalEmitterOffsets[i]);
			__NFUN_278__(BreakEffectClass,,, __NFUN_215__(Location, SpawnOffset));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
	}
	super.BlowThisUp(Damage, HitLocation, Momentum);
	return;
}

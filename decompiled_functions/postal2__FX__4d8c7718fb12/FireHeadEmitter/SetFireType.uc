Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireHeadEmitter.SetFireType'
function SetFireType()
{
	local bool bNapalm;

	bIsNapalm = bNapalm;
	// End:0xEC
	if(__NFUN_151__(Emitters.Length, 0))
	{
		Count = Emitters[0].MaxParticles;
		Count = P2GameInfo(Level.Game).ModifyByFireDetail(Count);
		SuperSpriteEmitter(Emitters[0]).SetMaxParticles(Count);
		Count = Emitters[1].MaxParticles;
		Count = P2GameInfo(Level.Game).ModifyBySmokeDetail(Count);
		// End:0xD9
		if(__NFUN_155__(Count, 0))
		{
			SuperSpriteEmitter(Emitters[1]).SetMaxParticles(Count);			
		}
		else
		{
			Emitters[1].Disabled = true;
		}
	}
	// End:0x1E8
	if(bIsNapalm)
	{
		// End:0x1DD
		if(__NFUN_151__(Emitters.Length, 0))
		{
			__NFUN_182__(Emitters[0].StartVelocityRange.X.Max, NapalmSpeedRatio);
			__NFUN_182__(Emitters[0].StartVelocityRange.X.Min, NapalmSpeedRatio);
			__NFUN_182__(Emitters[0].StartVelocityRange.Y.Max, NapalmSpeedRatio);
			__NFUN_182__(Emitters[0].StartVelocityRange.Y.Min, NapalmSpeedRatio);
			__NFUN_182__(Emitters[0].StartVelocityRange.Z.Max, NapalmSpeedRatio);
			__NFUN_182__(Emitters[0].StartVelocityRange.Z.Min, NapalmSpeedRatio);
			Emitters[0].Texture = NapalmTexture;
		}
		MyDamageType = Class'BaseFX.NapalmDamage';
	}
	return;
}

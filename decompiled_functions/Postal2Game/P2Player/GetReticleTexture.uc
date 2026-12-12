Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.GetReticleTexture'
simulated function GetReticleTexture()
{
	local @NULL ReturnValue;

	// End:0x4D
	if(bEnableReticle)
	{
		// End:0x27
		if(__NFUN_130__(__NFUN_119__(CustomReticle, none), __NFUN_129__(bNoCustomCrosshairs)))
		{
			return CustomReticle;
		}
		// End:0x41
		if(__NFUN_154__(ReticleGroup, 0))
		{
			return Reticles[ReticleNum];			
		}
		else
		{
			return NewReticles[ReticleNum];
		}
	}
	return none;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.UpdateLineEnd'
function UpdateLineEnd()
{
	local @NULL pos;

	CheckToSpawnParticles(pos);
	// End:0x66
	if(__NFUN_119__(Dripper, none))
	{
		// End:0x53
		if(__NFUN_119__(Dripper.Emitters[0], none))
		{
			SuperSpriteEmitter(Dripper.Emitters[0]).LineEnd = pos;			
		}
		else
		{
			Dripper.__NFUN_279__();
			Dripper = none;
		}
	}
	return;
}

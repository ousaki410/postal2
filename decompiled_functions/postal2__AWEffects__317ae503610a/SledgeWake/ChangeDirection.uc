Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.SledgeWake.ChangeDirection'
function ChangeDirection()
{
	local @NULL newnormal;

	// End:0x39
	if(__NFUN_151__(Emitters.Length, 0))
	{
		// End:0x39
		if(__NFUN_119__(SpriteEmitter(Emitters[0]), none))
		{
			SpriteEmitter(Emitters[0]).ProjectionNormal = newnormal;
		}
	}
	return;
}

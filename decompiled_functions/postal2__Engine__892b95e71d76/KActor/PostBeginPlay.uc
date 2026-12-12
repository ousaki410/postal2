Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.KActor.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	bStasis = true;
	// End:0x27
	if(__NFUN_150__(ImpactSounds.Length, 1))
	{
		ImpactSounds.Insert(ImpactSounds.Length, 1);
	}
	// End:0x6E
	if(__NFUN_114__(ImpactSounds[0], none))
	{
		ImpactSounds[0] = Sound(DynamicLoadObject("MiscSounds.Props.woodhitsground1", Class'Engine.Sound'));
	}
	// End:0x89
	if(__NFUN_150__(ImpactSounds.Length, 2))
	{
		ImpactSounds.Insert(ImpactSounds.Length, 2);
	}
	// End:0xD3
	if(__NFUN_114__(ImpactSounds[1], none))
	{
		ImpactSounds[1] = Sound(DynamicLoadObject("MiscSounds.Props.plastichitsground2", Class'Engine.Sound'));
	}
	return;
}

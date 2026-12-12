Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.MaterialSwitch.Trigger'
function Trigger()
{
	local @NULL Other;

	__NFUN_165__(Current);
	// End:0x1E
	if(__NFUN_153__(Current, Materials.Length))
	{
		Current = 0;
	}
	Material = Materials[Current];
	// End:0x53
	if(__NFUN_119__(Material, none))
	{
		Material.Trigger(Other, EventInstigator);
	}
	// End:0x77
	if(__NFUN_119__(FallbackMaterial, none))
	{
		FallbackMaterial.Trigger(Other, EventInstigator);
	}
	return;
}

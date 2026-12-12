Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.RawMaterialFactory.CreateMaterial'
function CreateMaterial()
{
	local @NULL InOuter;

	// End:0x0D
	if(__NFUN_114__(MaterialClass, none))
	{
		return none;
	}
	return new (InOuter, InName, __NFUN_146__(4, 524288)) MaterialClass;
	return;
}

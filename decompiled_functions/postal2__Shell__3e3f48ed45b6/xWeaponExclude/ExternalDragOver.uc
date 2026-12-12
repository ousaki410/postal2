Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xWeaponExclude.ExternalDragOver'
function ExternalDragOver()
{
	local @NULL ExternalControl;

	// End:0x2C
	if(__NFUN_132__(__NFUN_119__(ExternalControl.OwnerWindow, OwnerWindow), __NFUN_114__(UMenuMutatorInclude(ExternalControl), none)))
	{
		return false;
	}
	// End:0x4C
	if(super(UWindowListBox).ExternalDragOver(ExternalControl, X, Y))
	{
		Sort();
		return true;
	}
	return false;
	return;
}

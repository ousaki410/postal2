Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalUseUpInventory.ValidClass'
function ValidClass()
{
	local Class UseClass;

	CheckClass = Class<Object>(DynamicLoadObject(string(InvClassName), Class'Core.Class'));
	// End:0x4B
	if(__NFUN_132__(__NFUN_114__(UseClass, CheckClass), __NFUN_130__(bAllowSubclass, __NFUN_258__(UseClass, CheckClass))))
	{
		return true;
	}
	return false;
	return;
}

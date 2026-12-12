Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.GetNextItemPosY'
function GetNextItemPosY()
{
	local float ReturnValue;

	// End:0x1F
	if(__NFUN_154__(MenuItems.Length, 0))
	{
		return __NFUN_175__(MenuHeight, __NFUN_171__(float(3), ItemHeight));
	}
	return __NFUN_174__(MenuItems[__NFUN_147__(MenuItems.Length, 1)].PosY, MenuItems[__NFUN_147__(MenuItems.Length, 1)].Height);
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.ZoomIn'
simulated function ZoomIn()
{
	// End:0x12
	if(__NFUN_155__(int(CurrentCommand), int(0)))
	{
		return;
	}
	__NFUN_166__(CommandMenuIndex);
	// End:0x33
	if(__NFUN_150__(CommandMenuIndex, 0))
	{
		CommandMenuIndex = __NFUN_147__(CommandList.Length, 1);
	}
	return;
}

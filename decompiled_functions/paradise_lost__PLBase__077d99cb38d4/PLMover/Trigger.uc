Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLMover.Trigger'
function Trigger()
{
	local @NULL Other;

	Player = GetPlayer();
	// End:0x2A
	if(__NFUN_129__(IsRider(Player)))
	{
		AddRider(Player);		
	}
	else
	{
		RemoveRider(Player);
	}
	return;
}

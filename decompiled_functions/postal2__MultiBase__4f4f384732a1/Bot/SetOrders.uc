Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetOrders'
function SetOrders()
{
	local name NewOrders;

	// End:0x2C
	if(__NFUN_119__(PlayerReplicationInfo.Team, OrderGiver.PlayerReplicationInfo.Team))
	{
		return;
	}
	Aggressiveness = BaseAggressiveness;
	// End:0x61
	if(__NFUN_132__(__NFUN_254__(NewOrders, 'hold'), __NFUN_254__(NewOrders, 'Follow')))
	{
		__NFUN_184__(Aggressiveness, float(1));
	}
	SendMessage(OrderGiver.PlayerReplicationInfo, 'ACK', 0, 5.0000000, 'Team');
	MpTeamInfo(PlayerReplicationInfo.Team).AI.SetOrders(self, NewOrders, OrderGiver);
	WhatToDoNext();
	return;
}

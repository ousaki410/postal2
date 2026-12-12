Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.FollowDualWieldUse'
function FollowDualWieldUse()
{
	local float TimePassed;

	// End:0x0F
	if(__NFUN_180__(DualWieldUseTime, float(0)))
	{
		return;
	}
	__NFUN_185__(DualWieldUseTime, TimePassed);
	// End:0x3E
	if(__NFUN_178__(DualWieldUseTime, float(0)))
	{
		DualWieldUseTime = 0.0000000;
		SetupDualWielding(0.0000000);
	}
	return;
}

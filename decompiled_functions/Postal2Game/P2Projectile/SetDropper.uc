Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Projectile.SetDropper'
function SetDropper()
{
	local @NULL NewP;

	// End:0x1F
	if(__NFUN_119__(NewP, none))
	{
		Dropper = Instigator.Controller;
	}
	// End:0x85
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Dropper, none), __NFUN_119__(Dropper.PlayerReplicationInfo, none)), __NFUN_119__(Dropper.PlayerReplicationInfo.Team, none)))
	{
		TeamIndex = Dropper.PlayerReplicationInfo.Team.TeamIndex;
	}
	return;
}

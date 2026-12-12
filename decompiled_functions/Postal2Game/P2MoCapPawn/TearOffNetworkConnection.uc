Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.TearOffNetworkConnection'
simulated function TearOffNetworkConnection()
{
	local Class DamageType;

	// End:0x37
	if(__NFUN_130__(__NFUN_154__(int(Role), int(ROLE_Authority)), __NFUN_119__(P2Player(Controller), none)))
	{
		P2Player(Controller).MyPawn = none;
	}
	bTearOff = true;
	bReplicateMovement = false;
	// End:0x66
	if(__NFUN_119__(myHead, none))
	{
		myHead.TearOffNetworkConnection(DamageType);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.Colemen.SetAnimWalking'
simulated function SetAnimWalking()
{
	super(P2MoCapPawn).SetAnimWalking();
	// End:0x24
	if(__NFUN_254__(MovementAnims[0], 's_walk4'))
	{
		MovementAnims[0] = 's_walk1';
	}
	// End:0x42
	if(__NFUN_254__(MovementAnims[1], 's_walk4'))
	{
		MovementAnims[1] = 's_walk1';
	}
	// End:0x62
	if(__NFUN_254__(MovementAnims[2], 's_walk4'))
	{
		MovementAnims[2] = 's_walk1';
	}
	// End:0x82
	if(__NFUN_254__(MovementAnims[3], 's_walk4'))
	{
		MovementAnims[3] = 's_walk1';
	}
	return;
}

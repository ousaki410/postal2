Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACurePawn.SetAnimStanding'
simulated function SetAnimStanding()
{
	local float AnimRate;

	AnimRate = __NFUN_174__(1.0000000, __NFUN_172__(__NFUN_175__(__NFUN_195__(), 0.5000000), 10.0000000));
	SoundPitch = byte(__NFUN_171__(float(64), AnimRate));
	LoopIfNeeded(GetAnimStand(), AnimRate);
	return;
}

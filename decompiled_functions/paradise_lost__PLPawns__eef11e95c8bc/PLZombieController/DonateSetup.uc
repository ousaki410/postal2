Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.DonateSetup'
function DonateSetup()
{
	local @NULL Talker;

	// End:0x103
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ZPawn.Physics), int(1)), __NFUN_119__(Attacker, Talker)), __NFUN_114__(FPSPawn(Talker).MyBodyFire, none)), __NFUN_129__(ZPawn.bMissingLimbs)))
	{
		bPreserveMotionValues = true;
		Focus = Talker;
		p2p = P2Player(Talker.Controller);
		// End:0xBD
		if(__NFUN_119__(p2p, none))
		{
			CurrentFloat = p2p.SayTime;
			p2p.InterestPawn = ZPawn;			
		}
		else
		{
			PrintStateError(__NFUN_112__(" Talker was bad in DonateSetup! ", string(Talker)));
			return;
		}
		GotoStateSave('CheckToDonate');
		StateChange = 1;
	}
	return;
}

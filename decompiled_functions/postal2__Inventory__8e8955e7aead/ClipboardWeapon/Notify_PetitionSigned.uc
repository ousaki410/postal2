Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClipboardWeapon.Notify_PetitionSigned'
simulated function Notify_PetitionSigned()
{
	local @NULL p2p;

	// End:0x24
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
	}
	// End:0x97
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.InterestPawn, none)), __NFUN_119__(PersonController(p2p.InterestPawn.Controller), none)))
	{
		PersonController(p2p.InterestPawn.Controller).CheckTalkerAttention(StateChange);		
	}
	else
	{
		StateChange = 1;
	}
	// End:0xE4
	if(__NFUN_154__(int(StateChange), 0))
	{
		Instigator.PlayOwnedSound(WritingSound, 1, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
		AskingState = 3;		
	}
	else
	{
		AskingState = 2;
	}
	return;
}

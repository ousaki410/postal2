Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RunToAttacker.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = FPSPawn(Other);
	// End:0x5E
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_114__(otherpawn, Attacker)), __NFUN_119__(otherpawn, Hero)))
	{
		GotoStateSave('ShredAttack');
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenHelper.StunningTarget.Tick'
event Tick()
{
	local float Delta;

	// End:0xBA
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_119__(MyPawn, none)))
	{
		hitpawn.PlayHit(1.0000000, hitpawn.Location, Class'PLInventory.EnsmallenDamage', vect(0.0000000, 0.0000000, 0.0000000));
		hitpawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		// End:0xBA
		if(__NFUN_119__(hitpawn.Controller, none))
		{
			hitpawn.Controller.NotifyTakeHit(MyPawn, hitpawn.Location, 1, Class'PLInventory.EnsmallenDamage', vect(0.0000000, 0.0000000, 0.0000000));
		}
	}
	return;
}

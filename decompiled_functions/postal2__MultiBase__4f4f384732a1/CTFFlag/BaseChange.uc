Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.BaseChange'
singular simulated function BaseChange()
{
	local @NULL Snd;

	// End:0x95
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x37
		if(__NFUN_119__(MpPawn(Base), none))
		{
			Snd = TakenSound;			
		}
		else
		{
			// End:0x55
			if(__NFUN_119__(StaticMeshActor(Base), none))
			{
				Snd = ReturnedSound;				
			}
			else
			{
				// End:0x6E
				if(__NFUN_114__(Base, none))
				{
					Snd = DroppedSound;					
				}
				else
				{
					Snd = none;
				}
			}
		}
		// End:0x95
		if(__NFUN_119__(Snd, none))
		{
			__NFUN_264__(Snd, 1, 1.0000000,, 100.0000000);
		}
	}
	super.BaseChange();
	return;
}

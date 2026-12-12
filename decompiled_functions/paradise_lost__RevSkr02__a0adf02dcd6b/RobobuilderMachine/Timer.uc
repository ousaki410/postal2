Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:162 Names Offset:64 Exports Count:60 Exports Offset:16592 Imports Count:90 Imports Offset:15806
GUID:7805967640D055609B362CB214240D29
Generations Count:1
Performing command: 'obj decompile RevSkr02.RobobuilderMachine.Timer'
function Timer()
{
	// End:0x141
	if(__NFUN_119__(CorpActor, none))
	{
		// End:0x21
		if(__NFUN_154__(BuildMode, 0))
		{
			__NFUN_259__('HandsAdd');			
		}
		else
		{
			// End:0x37
			if(__NFUN_154__(BuildMode, 1))
			{
				__NFUN_259__('HeadAdd');				
			}
			else
			{
				// End:0x4B
				if(__NFUN_154__(BuildMode, 2))
				{
					__NFUN_259__('WhellAdd');
				}
			}
		}
		StopAnimating();
		DetachFromBone(CorpActor);
		CorpActor.__NFUN_267__(__NFUN_215__(Location, ResultLocation));
		CorpActor.AttachmentH = __NFUN_278__(Class'FPSGame.Prop',,, CorpActor.Location, CorpActor.Rotation);
		CorpActor.AttachmentH.__NFUN_262__(false, false, false);
		CorpActor.AttachmentH.SetDrawType(8);
		// End:0x120
		if(__NFUN_154__(BuildMode, 0))
		{
			CorpActor.AttachmentH.SetStaticMesh(SM1);
			CorpActor.AttachmentH.__NFUN_298__(CorpActor);			
		}
		else
		{
			// End:0x12E
			if(__NFUN_154__(BuildMode, 1))
			{				
			}
			else
			{
				// End:0x13A
				if(__NFUN_154__(BuildMode, 2))
				{
				}
			}
		}
		CorpActor = none;
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:162 Names Offset:64 Exports Count:60 Exports Offset:16592 Imports Count:90 Imports Offset:15806
GUID:7805967640D055609B362CB214240D29
Generations Count:1
Performing command: 'obj decompile RevSkr02.RobobuilderMachine.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0xAB
	if(__NFUN_119__(FactoryGarbage(Other), none))
	{
		CorpActor = FactoryGarbage(Other);
		// End:0x49
		if(__NFUN_119__(CorpActor.AttachmentH, none))
		{
			CorpActor.AttachmentH.__NFUN_279__();
		}
		AttachToBone(CorpActor, CorpActor.AttachAliasH);
		// End:0x78
		if(__NFUN_154__(BuildMode, 0))
		{
			__NFUN_259__('HandsAdd');			
		}
		else
		{
			// End:0x8E
			if(__NFUN_154__(BuildMode, 1))
			{
				__NFUN_259__('HeadAdd');				
			}
			else
			{
				// End:0xA2
				if(__NFUN_154__(BuildMode, 2))
				{
					__NFUN_259__('WhellAdd');
				}
			}
		}
		__NFUN_280__(BuildTime, false);
	}
	return;
}

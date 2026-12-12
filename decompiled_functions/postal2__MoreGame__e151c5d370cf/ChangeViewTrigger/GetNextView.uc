Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.GetNextView'
function GetNextView()
{
	local @NULL Other;

	NextView = none;
	Count = 0;
	bNextActor = false;
	J0x16:

	// End:0x84 [Loop If]
	if(__NFUN_130__(__NFUN_114__(NextView, none), __NFUN_150__(Count, 5000)))
	{
		__NFUN_165__(Count);
		// End:0x80
		foreach __NFUN_304__(Class'Engine.Actor', A, ViewTag)
		{
			// End:0x68
			if(bNextActor)
			{
				NextView = A;
				// End:0x80
				break;
				// End:0x7F
				continue;
			}
			// End:0x7F
			if(__NFUN_114__(A, Other))
			{
				bNextActor = true;
			}			
		}		
		// [Loop Continue]
		goto J0x16;
	}
	return NextView;
	return;
}

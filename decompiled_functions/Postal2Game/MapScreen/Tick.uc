Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.Tick'
function Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	__NFUN_184__(TrailPulseTime, DeltaTime);
	// End:0x3A
	if(__NFUN_177__(TrailPulseTime, TrailPulseCycle))
	{
		__NFUN_185__(TrailPulseTime, TrailPulseCycle);
		bTrailGiantHead = false;
	}
	// End:0x91
	if(bPlayerWantsToEnd)
	{
		bPlayerWantsToEnd = false;
		// End:0x68
		if(bShowMsg)
		{
			End();
			ChangeExistingDelay(FastTime);			
		}
		else
		{
			// End:0x91
			if(__NFUN_129__(bNoFast))
			{
				// End:0x91
				if(__NFUN_129__(bGoFast))
				{
					bGoFast = true;
					ChangeExistingDelay(FastTime);
				}
			}
		}
	}
	return;
}

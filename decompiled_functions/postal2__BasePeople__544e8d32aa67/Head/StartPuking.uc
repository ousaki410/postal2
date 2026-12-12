Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.StartPuking'
function StartPuking()
{
	local int newftype;

	// End:0xF2
	if(__NFUN_114__(PukeStream, none))
	{
		// End:0x38
		if(__NFUN_154__(newftype, 6))
		{
			PukeStream = __NFUN_278__(Class'FX.PukePourFeederDeathCrawl', MyBody,, Location, Rotation);			
		}
		else
		{
			PukeStream = __NFUN_278__(Class'FX.PukePourFeeder', MyBody,, Location, Rotation);
		}
		PukeStream.MyOwner = Owner;
		PukeStream.HeadOwner = self;
		// End:0xAE
		if(__NFUN_130__(__NFUN_154__(newftype, 5), Class'Postal2Game.P2Player'.static.BloodMode()))
		{
			PukeStream.SetFluidType(5);			
		}
		else
		{
			// End:0xCB
			if(__NFUN_154__(newftype, 4))
			{
				PukeStream.SetFluidType(4);
			}
		}
		AttachToBone(PukeStream, 'lower_lip');
		SnapPukeStream(true);
		SetMood(3, 1.0000000);		
	}
	else
	{
		PukeStream.ToggleFlow(0.0000000, true);
	}
	return;
}

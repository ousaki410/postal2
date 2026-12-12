Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunFromAnthrax.BeginState'
event BeginState()
{
	local @NULL AH;

	super(RunToTarget).BeginState();
	TryToScream(true);
	TimeToScream(0, 0.5000000);
	AH = __NFUN_278__(Class'Postal2Game.AnthraxHack', self);
	// End:0x43
	if(__NFUN_119__(AH, none))
	{
		AH.SetupBy(self);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.Destroyed'
simulated function Destroyed()
{
	DestoryArmorMesh();
	// End:0x39
	if(__NFUN_119__(Level.Game, none))
	{
		Level.Game.NotifyKilled(none, Controller, self);
	}
	super(AWPerson).Destroyed();
	return;
}

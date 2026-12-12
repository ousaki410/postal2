Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.PlayWritingSound'
function PlayWritingSound()
{
	local byte UseSlot;

	// End:0x14
	if(bGoFast)
	{
		UseSlot = 5;		
	}
	else
	{
		UseSlot = 1;
	}
	GetSoundActor().__NFUN_264__(WritingSounds[__NFUN_167__(WritingSounds.Length)], UseSlot, WritingVolume,,,,, false);
	return;
}

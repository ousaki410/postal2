Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.RecordCutscene'
simulated function RecordCutscene()
{
	local @NULL InCutscene;

	// End:0x0D
	if(__NFUN_114__(InCutscene, none))
	{
		return;
	}
	// End:0x1D
	if(SawCutscene(InCutscene))
	{
		return;
	}
	LevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
	CutsceneName = __NFUN_112__(__NFUN_112__(LevelName, "."), string(InCutscene.Name));
	CutscenesSeen.Insert(0, 1);
	CutscenesSeen[0] = CutsceneName;
	return;
}

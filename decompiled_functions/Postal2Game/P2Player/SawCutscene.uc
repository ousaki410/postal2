Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SawCutscene'
simulated function SawCutscene()
{
	local @NULL InCutscene;

	// End:0x0D
	if(__NFUN_114__(InCutscene, none))
	{
		return false;
	}
	LevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
	CutsceneName = __NFUN_112__(__NFUN_112__(LevelName, "."), string(InCutscene.Name));
	i = 0;
	J0x68:

	// End:0x99 [Loop If]
	if(__NFUN_150__(i, CutscenesSeen.Length))
	{
		// End:0x8F
		if(__NFUN_124__(CutscenesSeen[i], CutsceneName))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x68;
	}
	return false;
	return;
}

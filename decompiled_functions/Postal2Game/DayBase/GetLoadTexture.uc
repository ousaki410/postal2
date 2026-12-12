Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.GetLoadTexture'
function GetLoadTexture()
{
	local @NULL ReturnValue;

	// End:0x90
	if(__NFUN_132__(Class'Postal2Game.P2GameInfoSingle'.static.InClassicModeStatic(), Class'Postal2Game.xPatchManager'.static.GetClassicLoading()))
	{
		NewLoadTex = Texture(DynamicLoadObject(string(LoadTex), Class'Engine.Texture'));
		i = 0;
		J0x4A:

		// End:0x8A [Loop If]
		if(__NFUN_150__(i, SteamLoadTex.Length))
		{
			// End:0x80
			if(__NFUN_114__(NewLoadTex, SteamLoadTex[i]))
			{
				NewLoadTex = ClassicLoadTex[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4A;
		}
		return NewLoadTex;
	}
	return Texture(DynamicLoadObject(string(LoadTex), Class'Engine.Texture'));
	return;
}

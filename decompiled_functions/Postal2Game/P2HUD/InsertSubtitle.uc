Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.InsertSubtitle'
function InsertSubtitle()
{
	local string N;

	// End:0x4A
	if(addTime)
	{
		i = 0;
		J0x10:

		// End:0x4A [Loop If]
		if(__NFUN_150__(i, Subtitles.Length))
		{
			// End:0x40
			if(__NFUN_129__(Subtitles[i].bDel))
			{
				__NFUN_184__(subtime, float(1));
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x10;
		}
	}
	FullSub = Subtitles;
	FullSub.Insert(Subtitles.Length, 1);
	FullSub[__NFUN_147__(FullSub.Length, 1)].Name = N;
	FullSub[__NFUN_147__(FullSub.Length, 1)].Text = S;
	FullSub[__NFUN_147__(FullSub.Length, 1)].Time = __NFUN_174__(__NFUN_174__(Level.TimeSecondsAlways, DisplayTime), subtime);
	FullSub[__NFUN_147__(FullSub.Length, 1)].TextColor = TextColor;
	FullSub[__NFUN_147__(FullSub.Length, 1)].NameColor = NameColor;
	Subtitles = FullSub;
	// End:0x163
	if(__NFUN_151__(Subtitles.Length, MaxSubtitlesLines))
	{
		i = 0;
		J0x11D:

		// End:0x163 [Loop If]
		if(__NFUN_150__(i, Subtitles.Length))
		{
			// End:0x159
			if(__NFUN_129__(Subtitles[i].bDel))
			{
				Subtitles[i].bDel = true;
				// [Explicit Break]
				goto J0x163;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x11D;
		}
	}
	J0x163:

	return;
}

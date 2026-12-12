Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.AddTo'
function AddTo()
{
	local @NULL Line;

	Usage = __NFUN_251__(Usage, 1, 3);
	// End:0xE7
	if(__NFUN_129__(__NFUN_130__(FilterFoulLanguage, __NFUN_177__(__NFUN_174__(__NFUN_174__(BleepTime1, BleepTime2), BleepTime3), 0.0000000))))
	{
		i = Line.Sounds.Length;
		Line.Sounds.Insert(i, 1);
		Line.Sounds[i].Name = SoundName;
		Line.Sounds[i].BleepTime1 = BleepTime1;
		Line.Sounds[i].BleepTime2 = BleepTime2;
		Line.Sounds[i].BleepTime3 = BleepTime3;
		// End:0xE7
		if(Preload)
		{
			LoadDynSound(Line.Sounds[i]);
		}
	}
	return;
}

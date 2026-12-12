Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrineBucket.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x114
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.UrineDamage'), __NFUN_177__(CurrentVolume, float(0))))
	{
		__NFUN_185__(CurrentVolume, SavedDeltaTime);
		// End:0x114
		if(__NFUN_178__(CurrentVolume, float(0)))
		{
			// End:0x5B
			if(__NFUN_119__(instigatedBy, none))
			{
				p2p = P2Player(instigatedBy.Controller);
			}
			// End:0xAD
			if(__NFUN_119__(p2p, none))
			{
				checkg = P2GameInfoSingle(Level.Game);
				// End:0xAD
				if(__NFUN_119__(checkg, none))
				{
					bErrandComplete = checkg.CheckForErrandCompletion(self, none, instigatedBy, p2p, false);
				}
			}
			// End:0xDF
			if(__NFUN_132__(__NFUN_130__(bTriggerErrands, bErrandComplete), __NFUN_129__(bTriggerErrands)))
			{
				TriggerEvent(Event, self, instigatedBy);
			}
			// End:0x109
			if(__NFUN_151__(TimesToUse, 0))
			{
				__NFUN_166__(TimesToUse);
				// End:0x109
				if(__NFUN_154__(TimesToUse, 0))
				{
					CurrentVolume = 0.0000000;
					return;
				}
			}
			CurrentVolume = VolumeNeededInSecs;
		}
	}
	SavedDeltaTime = 0.0000000;
	return;
}

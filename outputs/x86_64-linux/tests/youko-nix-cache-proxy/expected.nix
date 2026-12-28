{
  nginxEnabled = true;
  caddyVhostExists = true;
  lanCacheFirst = true;
  ustcProxyConfigured = false;
  nixosProxyConfigured = true;
  numtideProxyConfigured = true;
  cachixProxyConfigured = true;
  directFallbacks = true;
  cacheLivesOnDataVolume = true;
  sliceModuleBuilt = true;
  nixosFetchSliced = true;
  nixosUpstream = "https://cache_nixos_org/";
  numtideUpstream = "https://cache_numtide_com/";
  cachixUpstream = "https://ryan4yin_cachix_org/";
  ustcLocation = false;
  upstreamServers = {
    cache_nixos_org = [ "cache.nixos.org:443" ];
    cache_numtide_com = [ "cache.numtide.com:443" ];
    ryan4yin_cachix_org = [ "ryan4yin.cachix.org:443" ];
  };
}

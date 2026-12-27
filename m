Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373583;
	b=H1+JslGHMt+vw5UKJgenUr+dimVgYO8Kw65xf4JTUffEFNpb9vSQF+Ua0IJ5UPq73DiC
	 N5mIfb32ihb2YNYVo52lzaWgM3anQHLY86ZC39PuIAPNtu8kNu/5XLKKmBlWqQXagd8co
	 Ymh8bv88ytJJTfj9+oabgVoxFobakxbmQBtXYKL9ItfxwE/pl4ofb2XJDIHjI/k6GqqMm
	 pMrJ7H9XwXw1Cpv8NkCD0BBiKPEd5F5RexRmjri2OT/rXklzxwHPwt9MLFv/meG2efK1/
	 eRl8MfHJKPVSuBLagASJCFe0ahrOqq14fqIwkTkNplKgJ7glSOd8VkKCDSe8fRDJZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373583;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zPvROyxmA6xqkl3U/JwvUxcGejhySDfBjXGw3Qz+TKw=;
	b=rsy9PNsKIAJrlp5Esm1UKH/frJNJFtEb3YRA6mh6STZyqJzM3bfFKge1pQbv5eZsX6kS
	 NnEnSVNEm4f5aZGeC8gRttKa9sdIr4awb7EvoQhhgTr75aG3DuFpkjk20ev46l+IdLm1F
	 lUwi3jWLsnlOVhtD8QdqB4lL8umajfkWywB8qAP8q57TnoPkC6PZQ/D4XNG7manA6vyfT
	 Ou6k4uXYrOOK1VZTF2DeVCwrk0Ilm02Wk5ZP43rnbhzKENOGEcI2GRHSbSByHmgw1gZZv
	 ReqaO3wNxats0l6U4WnjqgOtLJ53vBJH4JHS9+cmRhYwS3IYIA/OiT9xnGLZN0P9dFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpIjzaXQ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8DB606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 12:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpIjzaXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798373584; x=1829909584;
  h=date:from:to:cc:subject:message-id;
  bh=zPvROyxmA6xqkl3U/JwvUxcGejhySDfBjXGw3Qz+TKw=;
  b=OpIjzaXQzeJqbR/GCk/GqK3fTYLn9GYKZ0ZhkhV9IkcI5OsxX7H4Cs7k
   3SdCLOVr8a5G2kCraIyfOja5VLSOLJBlO8PXw3ISAOieo8h0dp1rLKX7u
   Iy2zrgA64Wzum0oUGr7Opwdl8DePq7bs/bo5DAQCTDR3KyiIJ9NEPwHuX
   /RKKVeLkBlQpPBOhUd0MGhX/Pt6/zwtgTBYf+/dq/GNxFI1nj11PR+BT6
   1D0Bbb+ZUHPFFgyw1Y/Bzx0ew2cleioQOBFaJjy6iU1OH28uA5nqOpbiu
   eQqqT87g5qQfQWWDogNdRG9+gbzaRbt3oQsgwR+GslgNP7Reag1sovJsn
   A==;
X-CSE-ConnectionGUID: vVJ8Sxt8Q5eCa4+Zdjlv+Q==
X-CSE-MsgGUID: Z7bycq8gSdG97Ehh99h51g==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="6945731"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="6945731"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 04:13:03 -0800
X-CSE-ConnectionGUID: BlABXCM1TVWApJRocitZNg==
X-CSE-MsgGUID: BY7+BRaCRFOkdh8gDXJCtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="20317930"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 27 Dec 2026 04:12:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhn7I-000000003NL-2zE8;
	Sun, 27 Dec 2026 12:12:48 +0000
Date: Sun, 27 Dec 2026 13:12:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/peer.c:896:1-20:
 __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks
 __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
Message-ID: <20261227131149.gsT2QYPJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Antonio Quartulli <antonio@openvpn.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: cc12f7240c8c4dee557749d33237542613992f14 ovpn: rehash peer in by_transp_addr table on CMD_PEER_SET
date:   5 months ago
:::::: branch date: 3 days ago
:::::: commit date: 5 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227131149.gsT2QYPJ-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cc12f7240c8c ("ovpn: rehash peer in by_transp_addr table on CMD_PEER_SET")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227131149.gsT2QYPJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/net/ovpn/peer.c:1361:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:1386:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:150:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
>> drivers/net/ovpn/peer.c:896:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
   drivers/net/ovpn/peer.c:674:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>> drivers/net/ovpn/peer.c:895:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>> drivers/net/ovpn/peer.c:931:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:948:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1130:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1158:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)

vim +896 drivers/net/ovpn/peer.c

05003b408c201a Antonio Quartulli 2025-04-15  883  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  884  /* Move @peer to the by_transp_addr bucket matching its current bind.
cc12f7240c8c4d Antonio Quartulli 2026-07-28  885   *
cc12f7240c8c4d Antonio Quartulli 2026-07-28  886   * Caller must hold both peer->ovpn->lock and peer->lock, and must have
cc12f7240c8c4d Antonio Quartulli 2026-07-28  887   * already dereferenced a valid (non-NULL) peer->bind, passed in as @bind.
cc12f7240c8c4d Antonio Quartulli 2026-07-28  888   */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  889  static void __ovpn_peer_hash_transp_addr(struct ovpn_peer *peer,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  890  					 const struct ovpn_bind *bind)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  891  {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  892  	struct hlist_nulls_head *nhead;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  893  	size_t salen;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  894  
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @895  	lockdep_assert_held(&peer->ovpn->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @896  	lockdep_assert_held(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  897  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  898  	if (WARN_ON_ONCE(!bind))
cc12f7240c8c4d Antonio Quartulli 2026-07-28  899  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  900  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  901  	/* peer may have been concurrently removed between the caller's
cc12f7240c8c4d Antonio Quartulli 2026-07-28  902  	 * initial lookup and our acquisition of ovpn->lock; skip the
cc12f7240c8c4d Antonio Quartulli 2026-07-28  903  	 * rehash so we don't re-insert a removed peer
cc12f7240c8c4d Antonio Quartulli 2026-07-28  904  	 */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  905  	if (unlikely(hlist_unhashed(&peer->hash_entry_id)))
cc12f7240c8c4d Antonio Quartulli 2026-07-28  906  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  907  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  908  	switch (bind->remote.in4.sin_family) {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  909  	case AF_INET:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  910  		salen = sizeof(struct sockaddr_in);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  911  		break;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  912  	case AF_INET6:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  913  		salen = sizeof(struct sockaddr_in6);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  914  		break;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  915  	default:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  916  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  917  	}
cc12f7240c8c4d Antonio Quartulli 2026-07-28  918  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  919  	/* remove old hashing (no-op if entry is not currently linked) */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  920  	hlist_nulls_del_init_rcu(&peer->hash_entry_transp_addr);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  921  	/* re-add with current transport address */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  922  	nhead = ovpn_get_hash_head(peer->ovpn->peers->by_transp_addr,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  923  				   &bind->remote, salen);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  924  	hlist_nulls_add_head_rcu(&peer->hash_entry_transp_addr, nhead);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  925  }
cc12f7240c8c4d Antonio Quartulli 2026-07-28  926  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  927  void ovpn_peer_hash_transp_addr(struct ovpn_peer *peer)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  928  {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  929  	struct ovpn_bind *bind;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  930  
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @931  	lockdep_assert_held(&peer->ovpn->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  932  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  933  	/* rehashing makes sense only in multipeer mode */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  934  	if (peer->ovpn->mode != OVPN_MODE_MP)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  935  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  936  
cc12f7240c8c4d Antonio Quartulli 2026-07-28  937  	spin_lock_bh(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  938  	bind = rcu_dereference_protected(peer->bind,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  939  					 lockdep_is_held(&peer->lock));
cc12f7240c8c4d Antonio Quartulli 2026-07-28  940  	__ovpn_peer_hash_transp_addr(peer, bind);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  941  	spin_unlock_bh(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  942  }
cc12f7240c8c4d Antonio Quartulli 2026-07-28  943  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

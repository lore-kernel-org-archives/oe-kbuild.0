Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379694;
	b=IKr4MLFuHri5UA3mCF2WFQgwwjB3AwzrzMd+VToZB/3Vb+llnjloroUJEEhi6PMUJt9A
	 0WNHbK9+06VGOugE2LqE8qVOJlfi537GF9uaZonkRuNSn895qiQbM48lNA51ScqpNNJIz
	 rtlTe9czqzhO3fC6iR95b3Oi/N/CZzmNvUnEcBTnH8iidrAEye1nxt2LteLiIlo5H5LOS
	 t2EV6n4CslT6NZ2p2KkJu8rpKikuIMAwKnwTTcSSuopk+SqnJVtM4wax2xjWRJyovxOMm
	 DnE8/Brju4G1JMynpoouXePNTQVlOZTF2n/u1d2iYggA8yzInPwcyHlZnxrDJdrsBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=msjp9AooFdZFgaHhvGyVpLwmip6xMlHVcPaeMoD4HDo=;
	b=uSzDt/N+K8lV69znblS3Gskn4XoYA25lLjYNLb5w6k02TokwWHFzVA/yi2ycoSXxgh3q
	 7liU41N/5F1FAzL/KmQCu8XIy62NE7C6BLDu5TgbwxuaW3YjJTaTp3wLNPecEwW9fRHEk
	 jSWsShIM572kLVoflUWvN9XkniIkTJG0DpBfizU8NbCNcPCEI6aPmapikDOGuXhCMZ25k
	 BJD/73A66TjaKpjog475sfuixc4wN/VHHR0RxdiyZ0BIdyi3Z5IDGVsC7d/Y6xcG2p28X
	 86wHggSmlUhi95ACWRsssknzLGq6rCfSco2u/1PivIu89wtAeeN6iq+SJniRAJOI48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYHvdphF;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D63C606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 13:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D63C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYHvdphF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798379694; x=1829915694;
  h=date:from:to:cc:subject:message-id;
  bh=msjp9AooFdZFgaHhvGyVpLwmip6xMlHVcPaeMoD4HDo=;
  b=KYHvdphFuxSkQE/STSLEwVWwxqSW5+RebSqWIPBLT9RA8zrS1XmltVBI
   LRauBvguaGQGEjn7M3LGpjoNiwYWVcePFVzxkJTWyqccDLPQVeMbDLhH7
   VYGAD8vEmXozJlgTvP0uadugKvXz1NYkwCiqc0I/9g0IM2BVr8XTJtbq0
   pFRqSqDOZNvPmDjBn3a5R5SoOiBFeeJ05/4W4JpHrk0OjkE458v06xm0H
   KyzPWCOEHYB4Ah9VAooYU1kByI7E8GAF6DCS7IjVc1wD1piVQCt3gKfqA
   hVqg4xRKTATVHegietuR9Tv0H7QeUE6lyUmutBMx0rrBy3bCI0cEqHIpV
   A==;
X-CSE-ConnectionGUID: i5+Bu4ctSuyoh2KmcT3UGQ==
X-CSE-MsgGUID: HTABcmazSDOI2KtDuBXrNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7369001"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7369001"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 05:54:53 -0800
X-CSE-ConnectionGUID: 2UM9VBBdS3aHOIVgIWdyRA==
X-CSE-MsgGUID: okGFBpmtS4u97cpNPhrucQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20569294"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 27 Dec 2026 05:54:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhoi1-000000003Nz-2WuX;
	Sun, 27 Dec 2026 13:54:49 +0000
Date: Sun, 27 Dec 2026 14:53:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/udp.c:196:1-20: ovpn_dst_cache_current()
 asserts &peer->lock is held but lacks __must_hold(&peer->lock) or
 __must_hold_shared(&peer->lock)
Message-ID: <20261227145158.bDJHC9qb-lkp@intel.com>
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
TO: Ralf Lici <ralf@mandelbit.com>
CC: Antonio Quartulli <antonio@openvpn.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: fa603710bdb9aea33c0d9cc2c05ed24d84f58753 ovpn: validate peer state before caching UDP dst
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227145158.bDJHC9qb-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fa603710bdb9 ("ovpn: validate peer state before caching UDP dst")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227145158.bDJHC9qb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/ovpn/udp.c:196:1-20: ovpn_dst_cache_current() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)

vim +196 drivers/net/ovpn/udp.c

7c66b7a4ae80a93 Ralf Lici 2026-08-28  175  
fa603710bdb9aea Ralf Lici 2026-08-28  176  /**
fa603710bdb9aea Ralf Lici 2026-08-28  177   * ovpn_dst_cache_current - check whether a route lookup matches peer state
fa603710bdb9aea Ralf Lici 2026-08-28  178   * @peer: the peer owning the bind and dst cache
fa603710bdb9aea Ralf Lici 2026-08-28  179   * @bind: the RCU bind used for the route lookup
fa603710bdb9aea Ralf Lici 2026-08-28  180   * @key: the route key used for the route lookup
fa603710bdb9aea Ralf Lici 2026-08-28  181   *
fa603710bdb9aea Ralf Lici 2026-08-28  182   * Check that @bind is still the current peer bind and that @key still matches
fa603710bdb9aea Ralf Lici 2026-08-28  183   * the peer route key. The caller must hold @peer->lock. The TX path keeps
fa603710bdb9aea Ralf Lici 2026-08-28  184   * @bind inside an RCU read-side critical section, so pointer identity is enough
fa603710bdb9aea Ralf Lici 2026-08-28  185   * to detect whether the bind was replaced while the route lookup was running.
fa603710bdb9aea Ralf Lici 2026-08-28  186   *
fa603710bdb9aea Ralf Lici 2026-08-28  187   * Return: true if the lookup result still matches the current peer state and
fa603710bdb9aea Ralf Lici 2026-08-28  188   * may update the dst cache.
fa603710bdb9aea Ralf Lici 2026-08-28  189   */
fa603710bdb9aea Ralf Lici 2026-08-28  190  static bool ovpn_dst_cache_current(const struct ovpn_peer *peer,
fa603710bdb9aea Ralf Lici 2026-08-28  191  				   const struct ovpn_bind *bind,
fa603710bdb9aea Ralf Lici 2026-08-28  192  				   const struct ovpn_route_key *key)
fa603710bdb9aea Ralf Lici 2026-08-28  193  {
fa603710bdb9aea Ralf Lici 2026-08-28  194  	const struct ovpn_bind *curr_bind;
fa603710bdb9aea Ralf Lici 2026-08-28  195  
fa603710bdb9aea Ralf Lici 2026-08-28 @196  	lockdep_assert_held(&peer->lock);
fa603710bdb9aea Ralf Lici 2026-08-28  197  
fa603710bdb9aea Ralf Lici 2026-08-28  198  	curr_bind = rcu_dereference_protected(peer->bind,
fa603710bdb9aea Ralf Lici 2026-08-28  199  					      lockdep_is_held(&peer->lock));
fa603710bdb9aea Ralf Lici 2026-08-28  200  
fa603710bdb9aea Ralf Lici 2026-08-28  201  	return curr_bind == bind &&
fa603710bdb9aea Ralf Lici 2026-08-28  202  	       ovpn_route_key_equal(key, &peer->route_key);
fa603710bdb9aea Ralf Lici 2026-08-28  203  }
fa603710bdb9aea Ralf Lici 2026-08-28  204  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

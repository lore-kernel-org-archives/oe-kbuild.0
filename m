Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385756;
	b=Ky7wbXfdn5mp4cLhabPaamcMOBxzmP0nl5fNmNHbLFucae2nc+Craa4iVXwLV3BgtH6p
	 DzL23Lzw3uQSzBwde1hIkO9hSZR57cvGsVK+PKrfDkDh4rr128+l5NycQky+FSKL/n+pL
	 QzoUneT4ok/LNUQkdVXQW3mfnLk4n/eJdgdhWBS7s2huhBEFIaSRh/qqWJPzgSTigQC7M
	 stAWJThHmlH2z78lvCCdAUH/c3zrQhvfU94a20dmpw0ZAqaDlYExGYOWZ7kL7TbbwlgtC
	 SvQDLIMNkq37XErRZoxmdRhkLkNYH0UTAqQlJ1fUTk3pIuPLs/5MUs7o6twLN7qyhkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZNtRHx1GxgqMbzINcyWZfzgDql3+TMhVSGGnNXohxYc=;
	b=RMmWk5mE9NDWihTBrPMRFU6RcWzFc4ZtIcgjSfU1nBJfR6Hm6jAi6yzviZ0kVPeUVQbX
	 Xx3CtScgrKGoqMo9lPD+A8hvN3pKVXGGDLYmjwDI+lqBvkMuLPSDRwQQt4jfhGoaaJ1Bw
	 tH38Nv5jiaWxm9b1DGrLdwqyObOuuxZ2lsOAx7rM0qk2kljYodiOXXiV+pqaA0TYkl+tH
	 AjV4LQHWrJpTVw3hEMwvZsfMGjazkXnvqbiDtygoGINzLZn82XUoZg75AcAVHAAf96334
	 VCqwFsR4J4Hg4kT1fwIW7pPI3tujNzRhNU5KhGJcBLdjROiff7oETpGlI4H70+9t+ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bslyUDG8;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119E9606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bslyUDG8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798385755; x=1829921755;
  h=date:from:to:cc:subject:message-id;
  bh=ZNtRHx1GxgqMbzINcyWZfzgDql3+TMhVSGGnNXohxYc=;
  b=bslyUDG8dXWksNUqRdaO6+W9VwtXAapP+m/SxQOOTJDcBobZiFV1hW+H
   eh8SHbvYcrTnLyQnb2g4OHCjioV+eVm5N1iyNMJUJvee2VQl1GWm9quMm
   K+PO4AI6Xp+EsMmKvgwDM+pvJ9jZ7NukTR2m4bX7xyY6zRQaP//g85cmk
   ZcCzyT6Y0xVxMaXXYSWetmvNr4touplagzJFi5/YoapO4Iv3DRlnK8ohy
   2LV8f7hOktiKwrU69aC22s8WzfmXy5elQgvjqBWewmQ1lOIxlLhd/zPWS
   kn1qHIWNDbvpjuFwPjRwkZjbHOy+CTE49hEmXiuOMSQwSw2UsWo7yVfDi
   Q==;
X-CSE-ConnectionGUID: xsqLQ0j5QFuWW3uJctcDWQ==
X-CSE-MsgGUID: Yl/xNoLeSd+ngIneoqhDYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7288562"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7288562"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 07:35:55 -0800
X-CSE-ConnectionGUID: +bZxSMwpR4WFgG5BkI/XJw==
X-CSE-MsgGUID: jUSvlMtdQwKsAKMizF321w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20339589"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 27 Dec 2026 07:35:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhqHn-000000003Pz-1M9R;
	Sun, 27 Dec 2026 15:35:51 +0000
Date: Sun, 27 Dec 2026 16:35:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/peer.c:536:1-20:
 ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks
 __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
Message-ID: <20261227162514.5zht02bP-lkp@intel.com>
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
commit: d25e885b31a0f2808d936f95c9a558a8a792669b ovpn: reject duplicate peer VPN addresses
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227162514.5zht02bP-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d25e885b31a0 ("ovpn: reject duplicate peer VPN addresses")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227162514.5zht02bP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
>> drivers/net/ovpn/peer.c:565:1-20: ovpn_peer_vpn_addr_conflict6() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1460:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:1485:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:151:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
   drivers/net/ovpn/peer.c:976:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
   drivers/net/ovpn/peer.c:751:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:975:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1025:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1042:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1229:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1257:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)

vim +536 drivers/net/ovpn/peer.c

a3aaef8cd17303 Antonio Quartulli 2025-04-15  515  
d25e885b31a0f2 Ralf Lici         2026-08-28  516  /**
d25e885b31a0f2 Ralf Lici         2026-08-28  517   * ovpn_peer_vpn_addr_conflict4 - check if the VPN v4 address is already in use
d25e885b31a0f2 Ralf Lici         2026-08-28  518   * @ovpn: the openvpn instance to search
d25e885b31a0f2 Ralf Lici         2026-08-28  519   * @peer: peer being added or updated, or NULL
d25e885b31a0f2 Ralf Lici         2026-08-28  520   * @addr: VPN IPv4 address to check
d25e885b31a0f2 Ralf Lici         2026-08-28  521   *
d25e885b31a0f2 Ralf Lici         2026-08-28  522   * Check whether @addr is already assigned to another peer. @peer is ignored
d25e885b31a0f2 Ralf Lici         2026-08-28  523   * when found, allowing peer updates that keep an existing address.
d25e885b31a0f2 Ralf Lici         2026-08-28  524   * Unspecified addresses are ignored.
d25e885b31a0f2 Ralf Lici         2026-08-28  525   *
d25e885b31a0f2 Ralf Lici         2026-08-28  526   * Note: the caller must hold @ovpn->lock.
d25e885b31a0f2 Ralf Lici         2026-08-28  527   *
d25e885b31a0f2 Ralf Lici         2026-08-28  528   * Return: true on conflict, false otherwise.
d25e885b31a0f2 Ralf Lici         2026-08-28  529   */
d25e885b31a0f2 Ralf Lici         2026-08-28  530  bool ovpn_peer_vpn_addr_conflict4(struct ovpn_priv *ovpn,
d25e885b31a0f2 Ralf Lici         2026-08-28  531  				  const struct ovpn_peer *peer,
d25e885b31a0f2 Ralf Lici         2026-08-28  532  				  const struct in_addr *addr)
d25e885b31a0f2 Ralf Lici         2026-08-28  533  {
d25e885b31a0f2 Ralf Lici         2026-08-28  534  	struct ovpn_peer *tmp = NULL;
d25e885b31a0f2 Ralf Lici         2026-08-28  535  
d25e885b31a0f2 Ralf Lici         2026-08-28 @536  	lockdep_assert_held(&ovpn->lock);
d25e885b31a0f2 Ralf Lici         2026-08-28  537  
d25e885b31a0f2 Ralf Lici         2026-08-28  538  	/* we don't hash INADDR_ANY, no conflict in that case */
d25e885b31a0f2 Ralf Lici         2026-08-28  539  	if (addr->s_addr != htonl(INADDR_ANY))
d25e885b31a0f2 Ralf Lici         2026-08-28  540  		tmp = ovpn_peer_get_by_vpn_addr4(ovpn, addr->s_addr);
d25e885b31a0f2 Ralf Lici         2026-08-28  541  
d25e885b31a0f2 Ralf Lici         2026-08-28  542  	return tmp && tmp != peer;
d25e885b31a0f2 Ralf Lici         2026-08-28  543  }
d25e885b31a0f2 Ralf Lici         2026-08-28  544  
d25e885b31a0f2 Ralf Lici         2026-08-28  545  /**
d25e885b31a0f2 Ralf Lici         2026-08-28  546   * ovpn_peer_vpn_addr_conflict6 - check if the VPN v6 address is already in use
d25e885b31a0f2 Ralf Lici         2026-08-28  547   * @ovpn: the openvpn instance to search
d25e885b31a0f2 Ralf Lici         2026-08-28  548   * @peer: peer being added or updated, or NULL
d25e885b31a0f2 Ralf Lici         2026-08-28  549   * @addr: VPN IPv6 address to check
d25e885b31a0f2 Ralf Lici         2026-08-28  550   *
d25e885b31a0f2 Ralf Lici         2026-08-28  551   * Check whether @addr is already assigned to another peer. @peer is ignored
d25e885b31a0f2 Ralf Lici         2026-08-28  552   * when found, allowing peer updates that keep an existing address.
d25e885b31a0f2 Ralf Lici         2026-08-28  553   * Unspecified addresses are ignored.
d25e885b31a0f2 Ralf Lici         2026-08-28  554   *
d25e885b31a0f2 Ralf Lici         2026-08-28  555   * Note: the caller must hold @ovpn->lock.
d25e885b31a0f2 Ralf Lici         2026-08-28  556   *
d25e885b31a0f2 Ralf Lici         2026-08-28  557   * Return: true on conflict, false otherwise.
d25e885b31a0f2 Ralf Lici         2026-08-28  558   */
d25e885b31a0f2 Ralf Lici         2026-08-28  559  bool ovpn_peer_vpn_addr_conflict6(struct ovpn_priv *ovpn,
d25e885b31a0f2 Ralf Lici         2026-08-28  560  				  const struct ovpn_peer *peer,
d25e885b31a0f2 Ralf Lici         2026-08-28  561  				  const struct in6_addr *addr)
d25e885b31a0f2 Ralf Lici         2026-08-28  562  {
d25e885b31a0f2 Ralf Lici         2026-08-28  563  	struct ovpn_peer *tmp = NULL;
d25e885b31a0f2 Ralf Lici         2026-08-28  564  
d25e885b31a0f2 Ralf Lici         2026-08-28 @565  	lockdep_assert_held(&ovpn->lock);
d25e885b31a0f2 Ralf Lici         2026-08-28  566  
d25e885b31a0f2 Ralf Lici         2026-08-28  567  	/* we don't hash ::, no conflict in that case */
d25e885b31a0f2 Ralf Lici         2026-08-28  568  	if (!ipv6_addr_any(addr))
d25e885b31a0f2 Ralf Lici         2026-08-28  569  		tmp = ovpn_peer_get_by_vpn_addr6(ovpn, addr);
d25e885b31a0f2 Ralf Lici         2026-08-28  570  
d25e885b31a0f2 Ralf Lici         2026-08-28  571  	return tmp && tmp != peer;
d25e885b31a0f2 Ralf Lici         2026-08-28  572  }
d25e885b31a0f2 Ralf Lici         2026-08-28  573  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

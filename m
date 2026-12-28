Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472788;
	b=BrW4/a6DY8iY3k/Cl1vuApFzZZXRmifUtQtuj8jeEMroJ4nnqoXF459+fGOkNqh2BwD4
	 04jcEhEwjLBiJFxxpwiPJzOZkhjB7h/1pUo2Xwtm9QqAIJ9qRr4rubgN3T4IrUk2VcZS/
	 oPKV4/UJusNbfP+yWpzJPJzC9V9IAQjDBI8fZVBo0SX0xG7fjGDbaLO2R/TeEtMhe7eq7
	 VtZzsaZ8VvnBElEmk0gHiXp5Z7Ypd62RrKeAAxFCApxnerbDtoo6YZ55E2CRatIlfUiZZ
	 eTlqKGCQkcO4I1qExgZPZBayn1rX4+GcV2Ad2kFrBHJigQuPm9VJrOgRxEvmVgRuoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wYUYaL7cBMwGjbkFq6Ldnofov+OPOZQiFGpgXPVvs+g=;
	b=rHubHL1esfLv/ULH5qPqOVjPsPg43ZUHPVMwhO5VmgvJU7VVVlwjpBRsvYRHnYWmUP6A
	 rG4moOzGpF0SaqODau33UOO7CgadujN6ctRdvk3zp7Sed3po46q2GBP2QB3JIvB0hyuBu
	 kuv+nSsIFrqknDCuxbOZFWJfE0A8ALur0JTzisI4XQ3TlO8NEQawY5xc7wTkH5MO3xDk5
	 +1YPtpbYVOGaiNP6Vcc7kJJYcfh14RtjtnsATjP8aCAndm5rlm0TOP7Nn8KaA0hgtRHry
	 RAudSJGcBkZn3t1il3z9nwOMOCOeYzA1LNFYdpeAg+SMCc9nLHFnEtGCy9gp9SvJliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daKZAxXl;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC24606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 15:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daKZAxXl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798472787; x=1830008787;
  h=date:from:to:cc:subject:message-id;
  bh=fQMbhaNDLvSiEQlMzbXOCp8NeH4AYW1HdubryCLR5Bc=;
  b=daKZAxXlgkfxwVM74jD2UdNZ+tuZYGwxfAg+OeO1F5ppPjnjn7VuG7QE
   9twgJZ20X9Jxzn/3P2kEgkG40KIaCSdZz18Dszn6jjXH02xAnltbt75r2
   Sg+IZ8f3U6AEGP9Be6IF5EiP/k6pu39LyTHvbDIzVboIjoW3xLcBm/wDN
   0y+jf8wUjKHzOh+dKExARdONZuwIrW17tGdzSNltwagbUjSyOaQVYMiu/
   oiL+OtOvwEk1zMx7B+eHbgVnS72vE8zK3z38AhfYu8Vvke9MSyXqgC70Y
   xj2TMoJ3EHmh8ZeOOCrtIh3kgOhEgZifhtSwX+ENIjBQivn+H8cmqQOBV
   A==;
X-CSE-ConnectionGUID: Cgg9BFThScKQPMYWm6lxnA==
X-CSE-MsgGUID: I9+XDjB2TxqXlEh8o+d7Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2158467"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="2158467"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:46:26 -0800
X-CSE-ConnectionGUID: 4AVfGbGvSuO7prKeSLtTcQ==
X-CSE-MsgGUID: jxg20IPCQ964gmO41aVuzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="19963501"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 28 Dec 2026 07:46:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiCvW-000000003lL-3umX;
	Mon, 28 Dec 2026 15:46:22 +0000
Date: Mon, 28 Dec 2026 16:45:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: kernel/time/timekeeping.c:761:1-20:
 tk_update_leap_state_all() asserts &tkd->lock is held but lacks
 __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
Message-ID: <20261228163906.lzvvx2hO-lkp@intel.com>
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
TO: Hagen Paul Pfeifer <hagen@jauu.net>
CC: Thomas Gleixner <tglx@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: b272821c7fe55bdd5480ed179eb58f9af912b974 timekeeping: Skip unchanged leap state publication in adjtimex()
date:   3 weeks ago
:::::: branch date: 4 days ago
:::::: commit date: 3 weeks ago
config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228163906.lzvvx2hO-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b272821c7fe5 ("timekeeping: Skip unchanged leap state publication in adjtimex()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228163906.lzvvx2hO-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:761:1-20: tk_update_leap_state_all() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:840:1-20: timekeeping_restore_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:848:1-20: timekeeping_update_from_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)

vim +761 kernel/time/timekeeping.c

833f32d763028c John Stultz        2015-06-11  752  
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  753  /*
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  754   * Leap state update for both shadow and the real timekeeper
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  755   * Separate to spare a full memcpy() of the timekeeper.
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  756   */
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  757  static void tk_update_leap_state_all(struct tk_data *tkd)
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  758  {
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  759  	struct timekeeper *tks = &tkd->shadow_timekeeper;
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  760  
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24 @761  	lockdep_assert_held(&tkd->lock);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  762  
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  763  	tk_update_leap_state(tks);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  764  	if (tkd->timekeeper.next_leap_ktime == tks->next_leap_ktime)
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  765  		return;
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  766  
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  767  	write_seqcount_begin(&tkd->seq);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  768  	tkd->timekeeper.next_leap_ktime = tks->next_leap_ktime;
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  769  	write_seqcount_end(&tkd->seq);
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  770  }
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  771  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336963;
	b=n50v8UGD7i3khosv9la1rIcyPyB06eIYMkM4yiYLPtBWpuZ3Pj121dVTBK6mnofOAP0f
	 nCsp7VDmn0sGd6zNPiRDFpp8z4uQpojfDrkbHBLqxp7aYUNuthEaiSPK3Yj8lsi+fcG/G
	 5AKb+hbXoqjtXAb2Qu6lcWOXtRxd6W1EdrbYIMsn1MR4qiYGFyRSvah9VUuEMCMrzma0P
	 y7fEYrDCsUA3pzwVXpnIR1EiZ8yyrFnUBC47HylXBVRSRHlaJsmGzGR5J8rpoZrFWC9Gr
	 Xf2Qk04Mu3NpnhGWpWjoWAFQEuGyt19Wwxb5us5X9sBVKuH87uW9Tr0up8BJviQ42Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336963;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/y8QQPqvA7G7TR2FwuMh/JUO21/vNlS1HJTMfRkRKgg=;
	b=LTpPG6oiOdKHUDgt+XxQ4epI7j2Std7vI/PgKxsv7mj2xDEOJcJOlytPpDPGVH5meFDm
	 bStiE2mM8YuocIRxvnqCn3ug2JrSWISbHCIYHqaD3X57Y49pibjTvA2Ms/PjfinR28PvV
	 jm5LtZBHYQoZphIj5cWyIqJRnyE8GbTv9R6U6Q04XK9j1qZ7laGHouvw7gPVpD2dmCo8P
	 QbzNhjILpfr1pH+/oaPDPA7eIuxgBi47Hng8awStOZK48bOwDt65I+CMw5PKAYg3mtEQ3
	 bHb1pd/L/wqKjcs2rX+RlFdmrb6apxU1oVWY3RyZLFUev8OWRT28idjC7h5Hw6SEuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cs8fv74E;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53260606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 02:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53260606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cs8fv74E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798336962; x=1829872962;
  h=date:from:to:cc:subject:message-id;
  bh=/y8QQPqvA7G7TR2FwuMh/JUO21/vNlS1HJTMfRkRKgg=;
  b=cs8fv74ECJwxnhuc41IyTXwfuViKn4kqQsAsS7D6fi/s6qbymHqzq/8A
   jxYw9f37yl6X3CAcxHlBfkbocWSvJhEWf175HyAvNzSlgZ05Y/wxYMYhA
   fEbo8hiCTfLec1At2lr49gH7IYM4GJj5zSgylD/JFp5YB01VfQ6kb9bmJ
   cjEBcBpnbNS7SWT/ozfcqeA9k6kvPEpKoFpRzC8mpe4isnRpLcki+/g31
   okI3hIaLJXPOuJgqK4Pv7IBpqSz9C/hFKKlzkqKfzIhslFGaPjLCDcHBo
   U5VHx/gMG/2wgqu2C73gMVHgMEvPjB05EjKHtlcLHmLQ8CR5ENPCfg9KT
   Q==;
X-CSE-ConnectionGUID: dJ604CLgTyykNPioOCLfRA==
X-CSE-MsgGUID: 4U748hruR3y0mZ4ZmVV0sw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7215765"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7215765"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 18:02:41 -0800
X-CSE-ConnectionGUID: YAsfBFtiQ/6ZGESEZyiihg==
X-CSE-MsgGUID: tNzd+WHpSY6yfoJs9SCQhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="17767873"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 26 Dec 2026 18:02:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhdao-000000003Ct-0RLr;
	Sun, 27 Dec 2026 02:02:38 +0000
Date: Sun, 27 Dec 2026 03:01:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [axboe:block-7.5 12/12] block/blk-zoned.c:951:1-20:
 disk_mark_zone_wplug_need_wp_update() asserts &zwplug->lock is held but lacks
 __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
Message-ID: <20261227025139.DKJJEP7R-lkp@intel.com>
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
TO: Miroslav Cimerman <mc@raidlab.org>
CC: Jens Axboe <axboe@kernel.dk>
CC: Damien Le Moal <dlemoal@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git block-7.5
head:   09c6a57ac580dd4af6bcfb46911f120db68167d3
commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3 [12/12] block: handle zone write plug errors when the bio fails
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: sparc64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227025139.DKJJEP7R-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227025139.DKJJEP7R-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   block/blk-zoned.c:796:1-20: disk_zone_wplug_abort() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:830:1-20: disk_mark_zone_wplug_dead() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:935:1-20: disk_zone_wplug_update_cond() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
>> block/blk-zoned.c:951:1-20: disk_mark_zone_wplug_need_wp_update() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:967:1-20: disk_zone_wplug_set_wp_offset() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:1389:1-20: disk_zone_wplug_schedule_work() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:1567:1-20: blk_zone_wplug_prepare_bio() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)

vim +951 block/blk-zoned.c

0bf0e2e4666822b Damien Le Moal    2025-11-05  944  
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  945  /*
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  946   * After a failed write, abort all plugged BIOs of a zone write plug and mark
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  947   * the plug as needing a write pointer update.
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  948   */
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  949  static void disk_mark_zone_wplug_need_wp_update(struct blk_zone_wplug *zwplug)
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  950  {
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24 @951  	lockdep_assert_held(&zwplug->lock);
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  952  
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  953  	disk_zone_wplug_abort(zwplug);
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  954  	zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  955  }
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  956  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

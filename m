Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527833;
	b=Y/21qkQdPeB2kRVjS3CbXSh7BfeDZ0LCxoteT0ez1qCKqgbTQ6HQLH9gL7QeCVjbiiXp
	 dPeM1TFDWt0e2UEQCGfYnpyvi0lHdUVPjAdwPiQH4x8vsKZUaXZYmGRZq0+f5O7rmHqOH
	 11h6ySHKi28Dfyk0zjVdwUSRKyllDhqFYenk/qDRbNgB49jBNdgIovdAybqd+V0Lgk9fY
	 98Z6UAuGGSST/j0K5XKqAuGYqgcEZ/muNk32Zmehk+gPScZZ8xJcNYhxv50zsOMd0onV7
	 4VDk+ZkXvpBrsi6ORognMkBWxK0YvxYvkKmmL1N8Z7vXTvWIpq0P+gv/j0uKspYJbBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+KzTIDe37ljLZenYd+OvF/muEzcklA52mcwaogdIauI=;
	b=saT07A6xg1i9FFxz3RWeu+5uv/sZjWETyhS1RSinZpgvi33sP5r477aed8NtYp3yZOJg
	 LrZ38rg59mqHz4RT/Ii2N+R9Nibm6rIktjhYHi7ZzfmceFa0IJYMj2VV511jrxZroydTe
	 WqBQjyWmR3vYJsqhiCxfVAMR3eh5jv1iOOjaP3fu3s8NFp+hvIyz0r2fKkUsTfQpNnkFv
	 dCuiTbdMJWNwlZLkIZMNOXz9CExg3I8Ea4rCp83oMWTm4+hOZfWupxY8O4uam1oMaKY3R
	 wY1L5rIcuz7Rf3fmvqjsItFArxGXaEFGHGL1FI6f9P0qa9wukJEXl2terSDiiA0i2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wgxed+5Y;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB3C606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wgxed+5Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798527833; x=1830063833;
  h=date:from:to:cc:subject:message-id;
  bh=+KzTIDe37ljLZenYd+OvF/muEzcklA52mcwaogdIauI=;
  b=Wgxed+5YybayGZqPOrVU0u5ItHJCiS20PH5fwQbWLzHMUa1ny/Buwuyu
   6gLfKP9zajx88QtGYKex4onvtIwzgn+B/XOSObHBTTGRT70rDYbgj91C2
   NjFcL+r8thTigeoQxAVqDAV+pVzv2wAusd5RcmRBiSBHuc0+kksnAw4FL
   lFt7QMt6nwqUe+LVP6D3doa7aTFrnBZzLTgfFVBh3jXE5JFNWQ5XmQ38G
   1uTu8c5MWAE+zNaXD0Xw/OM2oEl+XuPHwacFCQGuEnIITRmeeOiuEqZ0g
   4UF9OpkXu+tfUzDyI6rJICq9KPHR+UQaJUg3VpukMMF0IlKlnZsitMqf+
   A==;
X-CSE-ConnectionGUID: nHyeyE88QESCFwo0MhKnzQ==
X-CSE-MsgGUID: tkJSV8tBS0+ibXbjdR/gnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7496774"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7496774"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:03:52 -0800
X-CSE-ConnectionGUID: lI8zJSJmSL6fzkdukpaAuw==
X-CSE-MsgGUID: eVgQpMT3RAa3lfDnWcok0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20720302"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 23:03:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRFM-0000000046z-1vVW;
	Tue, 29 Dec 2026 07:03:48 +0000
Date: Tue, 29 Dec 2026 08:03:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfssvc.c:275:1-20: __nfsd_startup_generic() asserts
 &nfsd_global_mutex is held but lacks __must_hold(&nfsd_global_mutex) or
 __must_hold_shared(&nfsd_global_mutex)
Message-ID: <20261229075333.FFM1QBbS-lkp@intel.com>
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
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

Hi Jeff,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: b2e509c3a64c256625acb0b5387526427b55ee5c nfsd: rename nfsd_mutex to nfsd_global_mutex
date:   2 weeks ago
:::::: branch date: 13 hours ago
:::::: commit date: 2 weeks ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229075333.FFM1QBbS-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b2e509c3a64c ("nfsd: rename nfsd_mutex to nfsd_global_mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229075333.FFM1QBbS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfssvc.c:275:1-20: __nfsd_startup_generic() asserts &nfsd_global_mutex is held but lacks __must_hold(&nfsd_global_mutex) or __must_hold_shared(&nfsd_global_mutex)

vim +275 fs/nfsd/nfssvc.c

4ad9a344be2291b Jeff Layton          2010-07-19  270  
0ffc313d018bbd0 Jeff Layton          2026-09-22  271  static int __nfsd_startup_generic(void)
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  272  {
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  273  	int ret;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  274  
b2e509c3a64c256 Jeff Layton          2026-09-22 @275  	lockdep_assert_held(&nfsd_global_mutex);
0ffc313d018bbd0 Jeff Layton          2026-09-22  276  
4539f14981ce02d Stanislav Kinsbursky 2012-12-06  277  	if (nfsd_users++)
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  278  		return 0;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  279  
65294c1f2c5e72b Jeff Layton          2019-08-18  280  	ret = nfsd_file_cache_init();
65294c1f2c5e72b Jeff Layton          2019-08-18  281  	if (ret)
65294c1f2c5e72b Jeff Layton          2019-08-18  282  		goto dec_users;
d9499a95716db0d Kinglong Mee         2014-07-30  283  
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  284  	ret = nfs4_state_start();
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  285  	if (ret)
501cb1849f86596 Jeff Layton          2019-08-18  286  		goto out_file_cache;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  287  	return 0;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  288  
65294c1f2c5e72b Jeff Layton          2019-08-18  289  out_file_cache:
65294c1f2c5e72b Jeff Layton          2019-08-18  290  	nfsd_file_cache_shutdown();
d9499a95716db0d Kinglong Mee         2014-07-30  291  dec_users:
d9499a95716db0d Kinglong Mee         2014-07-30  292  	nfsd_users--;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  293  	return ret;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  294  }
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  295  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

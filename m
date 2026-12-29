Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518409;
	b=BC1IQrhu1lhEG0qpvZuHLa282y0Knk3Iz+TDAUXVhNNQG4wJmTMxgYvjihLyosx6xcqY
	 aES9UY8MWSNALBO9C1l6URzd7wzF08Xs7rieS83je73C1pVbiUo4uRHLyQ4vPXq9MCrfJ
	 O2l2rVDGlVQUftpNHTtgqn5saWetyBNyTolFXBpWRMti71Prw19dKJ0boT5IACtbSCWEO
	 spbYeJBppPTaT+tdCxABGJgfwMzhBQx9nnBvOmogz8OONYfG2LJcg4NgbvUlvy0CIQb/7
	 XYG7oov4FD5ckMfz8X+b4wOHaPw2rearRv5Vk3ZvDjMsRdmdJpANFvvyTFEPA5+VCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vmTn26M0P79r18eUIB/KeQAXcNplKDwV/dijRXWJw/Y=;
	b=WBCYCykrSJ+fZ8k5EtHSosDfO52tKAvCVOAItNqb642/h7YR67NNjAKEtP7enSBXQSj8
	 N0Oa/ehQ06LmGs4SoLxzr4LAiV/fFcqZLFSmPv5kRmhxCZcIFFX0J2hc8Rnw84ruSOSXZ
	 0s1Hfby0Sne6oN6M4dQb3sQSXMo8GMZEKeTz9Eivwun8QLHX+yxOwEEyKG9i8nkTJKxeK
	 jOCIdp/XtdvrHBJaHu6L9wv2GUSb7q9ssBnA3Ei7yJ3jIdwMBWNKzBjR/9Ea+6xjnzr3S
	 PgwQacEZwyv86qVXF+pIbE/A1ilYZRuwj/Sz8A6wQ5f9wX9d+ufxJwKJWSl7g3RcPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWQC80f1;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79931606A686
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 04:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79931606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWQC80f1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798518407; x=1830054407;
  h=date:from:to:cc:subject:message-id;
  bh=vmTn26M0P79r18eUIB/KeQAXcNplKDwV/dijRXWJw/Y=;
  b=VWQC80f11o97ybIZHuDqj3JJh1okREQu9dui+TKZxuZV9gd59Gnu3mwy
   f7vLn9sUnpfrauB9UKxVKMjxAY8ZLse1nicVza7LnA91WPmoU6RpweBbn
   5XK9EfGUqfefHOWeLw2woOSMjXwk5wlByo5O32F/rIA3fWEZDWJFNy2PB
   CcBN2XJJYWjCr6gV0ZQFxwmBjsFLCoWZB1kwHe0xEb7LYvjy2bWU1LWvv
   vOLOsOLImYYoOyo0lksBJgem0lEkGnsisO1/fqY/YOIiWCD4UpelTVmVo
   fsuqu+VhGhwHUivCED5X+tRoXabT2R7s/NfyOfcl5cmf2p3LVvQBC6LXe
   g==;
X-CSE-ConnectionGUID: uwLnA3YtTmK4C+ZUVMcmSA==
X-CSE-MsgGUID: D7MuI8NMTqG4znzWAbkqsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7417488"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7417488"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:26:47 -0800
X-CSE-ConnectionGUID: CA0i+20yQFOxHlufSVkLzA==
X-CSE-MsgGUID: hh851cqHT9+j+VD2LNwwAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20697712"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 20:26:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiOnL-0000000043P-1oOA;
	Tue, 29 Dec 2026 04:26:43 +0000
Date: Tue, 29 Dec 2026 05:26:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/filecache.c:445:1-20:
 nfsd_file_dispose_list_delayed() asserts &nfsd_gc_lock is held but lacks
 __must_hold(&nfsd_gc_lock) or __must_hold_shared(&nfsd_gc_lock)
Message-ID: <20261229052249.B2CfmVJE-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 40162cfea79b9510380decfdd1795b754dc9f972 nfsd: close shrinker/GC/fsnotify vs per-net shutdown race in filecache
date:   5 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 5 months ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229052249.B2CfmVJE-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 40162cfea79b ("nfsd: close shrinker/GC/fsnotify vs per-net shutdown race in filecache")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229052249.B2CfmVJE-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/filecache.c:445:1-20: nfsd_file_dispose_list_delayed() asserts &nfsd_gc_lock is held but lacks __must_hold(&nfsd_gc_lock) or __must_hold_shared(&nfsd_gc_lock)
   fs/nfsd/filecache.c:843:1-20: nfsd_file_cache_init() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/filecache.c:978:1-20: nfsd_file_cache_purge() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/filecache.c:1005:1-20: nfsd_file_cache_shutdown() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype

vim +445 fs/nfsd/filecache.c

65294c1f2c5e72b Jeff Layton     2019-08-18  429  
92e4a6733f922f0 Jeff Layton     2023-04-14  430  /**
bbf13732f74351d Jeff Layton     2026-06-02  431   * nfsd_file_dispose_list_delayed - queue dead files for nfsd thread disposal
92e4a6733f922f0 Jeff Layton     2023-04-14  432   * @dispose: list of nfsd_files to be disposed
92e4a6733f922f0 Jeff Layton     2023-04-14  433   *
bbf13732f74351d Jeff Layton     2026-06-02  434   * Transfers each file to the dispose list in its nfsd_net and wakes an nfsd
bbf13732f74351d Jeff Layton     2026-06-02  435   * thread to do the actual close.  This keeps the cost of fput() in the nfsd
bbf13732f74351d Jeff Layton     2026-06-02  436   * threads rather than in the shrinker or GC worker.
40162cfea79b951 Jeff Layton     2026-06-04  437   *
40162cfea79b951 Jeff Layton     2026-06-04  438   * All callers must hold nfsd_gc_lock, so that nfsd_file_cache_shutdown_net()
40162cfea79b951 Jeff Layton     2026-06-04  439   * can synchronize against them before draining the per-net dispose list.
40162cfea79b951 Jeff Layton     2026-06-04  440   * This guarantees nf_net is still live when we call net_generic().
92e4a6733f922f0 Jeff Layton     2023-04-14  441   */
9542e6a643fc69d Trond Myklebust 2020-01-06  442  static void
92e4a6733f922f0 Jeff Layton     2023-04-14  443  nfsd_file_dispose_list_delayed(struct list_head *dispose)
9542e6a643fc69d Trond Myklebust 2020-01-06  444  {
40162cfea79b951 Jeff Layton     2026-06-04 @445  	lockdep_assert_held(&nfsd_gc_lock);
40162cfea79b951 Jeff Layton     2026-06-04  446  
92e4a6733f922f0 Jeff Layton     2023-04-14  447  	while (!list_empty(dispose)) {
92e4a6733f922f0 Jeff Layton     2023-04-14  448  		struct nfsd_file *nf = list_first_entry(dispose,
8e6e2ffa6569a20 Youzhong Yang   2024-07-10  449  						struct nfsd_file, nf_gc);
92e4a6733f922f0 Jeff Layton     2023-04-14  450  		struct nfsd_net *nn = net_generic(nf->nf_net, nfsd_net_id);
b9382e29ca538b8 Jeff Layton     2025-01-25  451  		struct svc_serv *serv;
9542e6a643fc69d Trond Myklebust 2020-01-06  452  
bbf13732f74351d Jeff Layton     2026-06-02  453  		spin_lock(&nn->fcache_dispose_lock);
bbf13732f74351d Jeff Layton     2026-06-02  454  		list_move_tail(&nf->nf_gc, &nn->fcache_dispose_list);
bbf13732f74351d Jeff Layton     2026-06-02  455  		spin_unlock(&nn->fcache_dispose_lock);
b9382e29ca538b8 Jeff Layton     2025-01-25  456  
b9382e29ca538b8 Jeff Layton     2025-01-25  457  		/*
b9382e29ca538b8 Jeff Layton     2025-01-25  458  		 * The filecache laundrette is shut down after the
b9382e29ca538b8 Jeff Layton     2025-01-25  459  		 * nn->nfsd_serv pointer is cleared, but before the
b9382e29ca538b8 Jeff Layton     2025-01-25  460  		 * svc_serv is freed.
b9382e29ca538b8 Jeff Layton     2025-01-25  461  		 */
b9382e29ca538b8 Jeff Layton     2025-01-25  462  		serv = nn->nfsd_serv;
b9382e29ca538b8 Jeff Layton     2025-01-25  463  		if (serv)
b9382e29ca538b8 Jeff Layton     2025-01-25  464  			svc_wake_up(serv);
ffb402596147ac5 NeilBrown       2023-12-15  465  	}
ffb402596147ac5 NeilBrown       2023-12-15  466  }
ffb402596147ac5 NeilBrown       2023-12-15  467  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

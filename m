Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=KwoQHykBjQvEqaU3RBkg9frcEWrzpOYnEJ3jpM77WsyoZoATDR3VDZNyCC0ZbPVulnsE
	 CLpNCJP56crCsxwbdQ4p48FzpDJ0pLarWMRsDGiiC7PgxAYy3ENSwPAuYH3J/SknZiKLk
	 +QL7L1djaSnqB/CLOEdwVs4dF5EoDIXbDmNtQZEjlyGCtF6nIpWOySIBwrf5BlFZS89jG
	 EmyGyobApFj5s5sfX/1ii6gOODez0CesTUuMDqaDXkTe1QNlowserKYgamsZ5V/mIjzta
	 hHd9qivwcDF7PI5EwBe7KrdvNYKSL0UF0Fre0M2pBbfowj+CjYMnsY7HafQgqUWpUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jg319w8U+Wa8RK0ohXhwytrC8xjg3Mk2fhknY2qh3J8=;
	b=vfiL08Mqg4+gV1g3/kDYa0SomYer3k9pB+R2SVLbjmtwgXW1goK9cyrFEa0Rx8fmwgHK
	 kyKzbjottZt8nsVotr1XW2NScfNsjyvctZ9JU/ywLnlvinWCA68wEvcRM0qAIIXK0y2G8
	 opuW5jfBzgFodjgHuGVqHHPXMS1Xi+ZDUp+H0hGnerp+c3qG/is5c1Phu019DN4mcQ0CF
	 FAuOh/dhnHPs0YmJQ4OisFJeaS33J98PwlKfzpFaxqWmiU/Q89ZNgFsppMqnnRj92pqpi
	 B8Er513zCwaFKFtbWwF/lCBe2EwVczHKi90W+b181aI8zMnXJ3ti/kVtSSFHkME5Mpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GAn7zlVU;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC38606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC38606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GAn7zlVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=jg319w8U+Wa8RK0ohXhwytrC8xjg3Mk2fhknY2qh3J8=;
  b=GAn7zlVUJbGs3/FIvfixtaH13XULVGelVoP0VvzDtmfxZn62tOZ/VT7+
   PH73b6ZHL0S69Xi3ft0tlL/6muYFtpnWkGA8ynOieC+do3gvZpAv+B31i
   4VOHFuKGDfLCkfs8X+TfciDktIqhaU7OsaImK/kkqy3cY50Fl0q8AFkQT
   hrB8xaFtBg2pBEBT1E7OEPjqEYN/Qwp3vyAqF86naHjY0xbm0LpHBaUoh
   17vr3HlhQpKH9uNNnZGCV9i2b9bTvGb1biAKQn+3y5wc8HVSIDFYciQOd
   oHLvKRv+ADUjPYA7bnYSexCUV+4S6TGlRSqzNZtl5NwEbfYGWMA5zcCBd
   g==;
X-CSE-ConnectionGUID: /UcL9DCmTgGtQkZHBSV49Q==
X-CSE-MsgGUID: DculM0q3TmawIAwcqnmIhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455583"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455583"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: TQgmdKoYQHiU00OJgDBHGQ==
X-CSE-MsgGUID: GWW5tBfVT5qSUOGLQipiWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693628"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yk-1MCN;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 181/195] mm/bpf_reclaim.c:671:16:
 error: dereferencing pointer to incomplete type 'struct mem_cgroup'
Message-ID: <20261205203505.7IzB7W4z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   53f12513c74891e9f5f3a380e415fcf94ee164fc
commit: fa2ecade06ca01fe47b3cff79b51cf203cb28eaa [181/195] mm: Let a program request a scan, and say how long its lists are
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: parisc-randconfig-r2103-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205203505.7IzB7W4z-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205203505.7IzB7W4z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205203505.7IzB7W4z-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/bpf_reclaim.c: In function 'bpf_reclaim_request':
>> mm/bpf_reclaim.c:671:16: error: dereferencing pointer to incomplete type 'struct mem_cgroup'
     671 |  css_get(&memcg->css);
         |                ^~


vim +671 mm/bpf_reclaim.c

a8e7bb901a20c5 Kumar Kartikeya Dwivedi 2026-12-05  642  
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  643  /**
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  644   * bpf_reclaim_request - make a request to reclaim from a memcg
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  645   * @memcg: the memcg
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  646   * @nr_pages: the pages to reclaim
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  647   * @swappiness: the swappiness of the scan, as for bpf_proactive_reclaim(). -1 is that of
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  648   *	the memcg.
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  649   * @list: the number of folios that the scan takes off the LRU at a time, see struct
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  650   *	bpf_reclaim_scan. A value above BPF_RECLAIM_LIST_MAX is brought down to it.
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  651   *
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  652   * The request is at the node "requested" of the path "reclaim_scan". The program runs its
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  653   * scan with bpf_reclaim_scan_run() and ends it with bpf_reclaim_scan_done().
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  654   *
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  655   * Returns the request, or NULL if there is no memory for it or @swappiness is not valid.
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  656   */
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  657  __bpf_kfunc struct bpf_reclaim_scan *bpf_reclaim_request(struct mem_cgroup *memcg,
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  658  							 unsigned long nr_pages, int swappiness,
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  659  							 u32 list)
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  660  {
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  661  	struct bpf_reclaim_scan *scan;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  662  
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  663  	if (!IS_ENABLED(CONFIG_MEMCG))
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  664  		return NULL;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  665  	if (swappiness != -1 && swappiness != SWAPPINESS_ANON_ONLY &&
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  666  	    (swappiness < MIN_SWAPPINESS || swappiness > MAX_SWAPPINESS))
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  667  		return NULL;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  668  	scan = kzalloc(sizeof(*scan), GFP_KERNEL);
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  669  	if (!scan)
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  670  		return NULL;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05 @671  	css_get(&memcg->css);
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  672  	scan->memcg = memcg;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  673  	scan->nr_to_reclaim = nr_pages;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  674  	scan->swappiness = swappiness;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  675  	scan->list = min(list, BPF_RECLAIM_LIST_MAX);
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  676  	return scan;
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  677  }
fa2ecade06ca01 Kumar Kartikeya Dwivedi 2026-12-05  678  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

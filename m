Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080332;
	b=FxMfIbSPzQnIbrZG3oTG6vhFY4sQUGxyAde9gJ9DyhFn3nZvePBxgSLJMp8Tq83YiyYr
	 cYVbEn4kFZmfYDiD2Mj77R9ypDm21cX+b04L/xw7rpYEh3FX3g5c49VgngIelNz9Xmif/
	 YjOegC8KbqcsQB8+U0JkgjLFQY3C0RtJ0kOC3/TKymysW+gXqoaniyW+MO2cMb7Xxe+2M
	 +y1WiWZMv84GxVUQgr7eu9Hl3DyKSFlrMA9oyhIeOcPTg+ujXymtMfpARmRAnLi8dW+NA
	 17Vj4/o9Gkvhq9GWG/6yygLYg4oM1DL/U+qVmRweBPxa4oVG+yhMlf5y5p4FwHGYUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080332;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7kmGVqUDmMvajjzhnjr6/wcjnNAifcnHoVuCELaOQSk=;
	b=bzYNmgz05Ch8v8RYA9y73q97DIf4pjvKVE1ijum/jG6y2pKYK5VeaB2XAsJZB9m3yHmp
	 jwxn/hoCEGp0MWqWIZ7wdgxuBOiw3gygN4oXzkJh/D0GLftURIcLluzY5j+415sJTC54Q
	 sTZE5i7wgDfrzBTvgYBqsxTEKYxiO/nR+iASlGjnfNJlOKZvbVDa+kkv7opVCjv8EeegL
	 /v2H2+qDLyYrAptl5Tgr9BU80AeJkbK4YtRmatJw8KEpLKidz4nEMYb6RVx/eqCLYuteI
	 WDgtJhY1V2BNS9bw+SEohLww2klyoh8SVDCPPndG6gCK2KBcHLeb2hF/qLO1I/fzlhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l8NiziU8;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BAE606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 12:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l8NiziU8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797080332; x=1828616332;
  h=date:from:to:cc:subject:message-id;
  bh=gm9sJ8tri+PrU/AFADN5LSB3VyWp0THNcavdTgUTjLk=;
  b=l8NiziU8QHXDVJYrVxERyjyWFUcQj6K4TceClHccxTMdofba9X8pSqzF
   JqX1Y+RA/0adWm9KVSv60Cmjq6zi9z2ykEQqZ76qRY/vpdMjdyB3BWhp9
   C3PXcA6uB/N4kfEAp+o2GufGa67Mjg8fNKMR1LA1aZRK+zpWjP55nm/9v
   YbWS6VMwHQFFoTo8VZ5F5wkDMROX+LkmvRpkD+kHX9FsYjy/3P/ve/TTl
   pQxncjQN9Dl0Zvd4cF2wJ/ZvfjfZwymJrsoFoPmYdKM5AYcMgALSkOVP9
   Y2GRLsUgfOCSoFl/NLbgF0NPPyVQpKSChMSfHN50IJe3MZ69ja6/f6EY2
   A==;
X-CSE-ConnectionGUID: C2TV0JnHQf2E/c5kmRaRIg==
X-CSE-MsgGUID: az8sqP2+T1e17fuvH0jR7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="481246"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="481246"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 04:58:51 -0800
X-CSE-ConnectionGUID: 9I18mDW5RfepcoQOYK+EKQ==
X-CSE-MsgGUID: 4zURBm80RruATclZP8quSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15896137"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 12 Dec 2026 04:58:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcMgZ-000000002Ax-1XRZ;
	Sat, 12 Dec 2026 12:58:47 +0000
Date: Sat, 12 Dec 2026 13:58:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [akpm-mm:mm-unstable 162/170] mm/alloc_tag.c:705:5-34:
 opportunity for str_on_off(mem_alloc_profiling_enabled ( ))
Message-ID: <20261212135038.JVaKSumb-lkp@intel.com>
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
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Suren Baghdasaryan <surenb@google.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
commit: de3f2b1a7d139f746bd8f0d4df411b2aff0b613c [162/170] mm/show_mem: avoid unsafe locking when reporting allocation profiling
:::::: branch date: 4 hours ago
:::::: commit date: 4 hours ago
config: mips-randconfig-r2100-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212135038.JVaKSumb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 058dc3571cffcca8bf8b60847ae74b09a2070f3d)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261212135038.JVaKSumb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/alloc_tag.c:705:5-34: opportunity for str_on_off(mem_alloc_profiling_enabled ( ))

vim +705 mm/alloc_tag.c

3c77682d80d07e Lorenzo Stoakes    2026-06-25  678  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  679  void alloc_tag_show_top_users(void)
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  680  {
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  681  	/*
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  682  	 * Prevents concurrent reports from interleaving. Use an atomic instead
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  683  	 * of a lock to keep it valid in any context, including hardirq, NMI,
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  684  	 * and on PREEMPT_RT.
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  685  	 */
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  686  	static atomic_t mem_alloc_profiling_busy;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  687  	struct codetag_bytes tags[10];
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  688  	size_t i, nr;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  689  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  690  	if (IS_ERR_OR_NULL(alloc_tag_cttype))
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  691  		return;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  692  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  693  	if (!alloc_tag_can_trylock_module_list())
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  694  		return;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  695  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  696  	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  697  		return;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  698  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  699  	if (!codetag_trylock_module_list(alloc_tag_cttype))
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  700  		goto out;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  701  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  702  	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  703  	if (nr) {
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  704  		pr_notice("Memory allocations (profiling is currently turned %s):\n",
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10 @705  			  mem_alloc_profiling_enabled() ? "on" : "off");
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  706  		for (i = 0; i < nr; i++) {
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  707  			struct codetag *ct = tags[i].ct;
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  708  			char bytes[10];
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  709  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  710  			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  711  					bytes, sizeof(bytes));
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  712  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  713  			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  714  			if (ct->modname)
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  715  				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  716  					  bytes, tags[i].calls, ct->filename,
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  717  					  ct->lineno, ct->modname, ct->function);
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  718  			else
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  719  				pr_notice("%12s %8llu %s:%u func:%s\n",
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  720  					  bytes, tags[i].calls, ct->filename,
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  721  					  ct->lineno, ct->function);
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  722  		}
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  723  	}
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  724  
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  725  	codetag_unlock_module_list(alloc_tag_cttype);
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  726  out:
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  727  	atomic_set_release(&mem_alloc_profiling_busy, 0);
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  728  }
de3f2b1a7d139f Suren Baghdasaryan 2026-12-10  729  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

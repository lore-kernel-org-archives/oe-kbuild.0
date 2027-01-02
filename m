Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854661;
	b=g/VgOqrciyJ+7Oc74uzTmou3S7OaDTE/Hb1/Hmxz17XcglJtc427J0tYWbd/2lM7KdVN
	 VgE4cNxeSfaSalqytQl47yNJRUJzRxGLIQ61prU8vDK9EWnrkZq8/Je37rsDynGm++ZpN
	 5egqO4Ij4LFnC5UZHFNUYglPOmYrUSLA+i9+nPuLYJHwY1pfw67aDHzl+mCp2wOfxzLuN
	 EmGtGKjb4TEMGwM1K9AMQpqsLymmfFIGZ6L/XBOIrwnSaBGYxGm69cI29LlhLL6XncaHs
	 75SxjL/+4pj5B2IaSqwhnQ42FoiGB59jiR/ivr5X7ToQIfDUTaZge7RqDkxyF51bGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854661;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=B3UZG0+odXphC0w1s0v5cw3UHG6Wfl4vp03Hg6z1aDM=;
	b=0Q9PPuyVoVwAcb4zqQENLWkDpHrXGfKwBdoTCnsbFWnb4DsmerUQlDXrX1Sj81XtAC/k
	 mJATj/2qepei4fYXTkrHD6uDWyFAfJAks8bxL73zDHubsTnzEPEA4FJYaGruV+V4GjLk2
	 CQTv8zSAzXktRZgoIQI1HO/kegZOyRlbHuMh4UqLdL6UZi76mbT5/aFXmLqoq8LUHUeU5
	 aVipCzaaxqrMZuWLq1A6K2HVZCuH6xsWKONwjMoc6sppUS1u8Itvw/WX8xyOiUmyXKGnu
	 2qFhsr5yRDhXdSE2GWD8bLjZjnWWmLo5UZ39/bS5CmQFFv8hEk9CV/OtuoYnhmj5JZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bmU4jOJM;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C51606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 01:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bmU4jOJM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798854661; x=1830390661;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=B3UZG0+odXphC0w1s0v5cw3UHG6Wfl4vp03Hg6z1aDM=;
  b=bmU4jOJMIvlTPdesb43IFiom+lm4HEg+MjebaBlTaRvtGNMIHeFY888P
   ou6is/hcQF0z66r/cBbwnGDwZ8gA36oZBbWrHE54/AON72pVYKLYWOI9u
   0DbDL1XpGfGAFjLF7oS5KM9fxUDH+SnWTgALHZAJY5Zai72kucvEd4DPl
   iAWxZrhQRCfn2L+jIjTIarpqUILeY9XNAAtaSxbVjy61D146vUnam6Had
   2i0+ybGMBxrsvAFI7PkOV/AEvu+fXUqIhysXrIFjq1tiuiFntQ3NQgSDL
   YtdZoM4QPV1Ean2/HytjLXHmJCI7cEL3h5j+MYInh68oPfhuT7vTtiq4f
   g==;
X-CSE-ConnectionGUID: GuAxO/r3Q4eFA26I+yqxYw==
X-CSE-MsgGUID: D9dzA/MRRNeC1PHps0ZUnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7295513"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7295513"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 17:51:00 -0800
X-CSE-ConnectionGUID: UI+6rSCJQA28nF0GSC+wsQ==
X-CSE-MsgGUID: DDwREIkKQ4SZu9QvNEiEhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21197981"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 01 Jan 2027 17:51:00 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjoGn-0000000016R-18f4;
	Sat, 02 Jan 2027 01:50:57 +0000
Date: Sat, 2 Jan 2027 02:50:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
Message-ID: <20270102024820.26mV6ZNW-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261230191633.796421-3-rientjes@google.com>
References: <20261230191633.796421-3-rientjes@google.com>
TO: David Rientjes <rientjes@google.com>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
TO: David Hildenbrand <david@kernel.org>
TO: Vlastimil Babka <vbabka@kernel.org>
CC: Christoph Lameter <cl@linux-foundation.org>
CC: Sarthak Sharma <sarthak.sharma@arm.com>
CC: Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>
CC: Brendan Jackman <brendan.jackman@linux.dev>
CC: Zi Yan <ziy@nvidia.com>
CC: Harry Yoo <harry@kernel.org>
CC: Hao Li <hao.li@linux.dev>
CC: Roman Gushchin <roman.gushchin@linux.dev>
CC: linux-kernel@vger.kernel.org

Hi David,

kernel test robot noticed the following build warnings:

[auto build test WARNING on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Rientjes/mm-page_alloc_bench-add-synthetic-benchmark-for-the-page-allocator/20261230-111632
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230191633.796421-3-rientjes%40google.com
patch subject: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the slab allocator
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102024820.26mV6ZNW-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102024820.26mV6ZNW-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/tests/slab_bench.c:272:8-9: ERROR: reference preceded by free on line 272

vim +272 mm/tests/slab_bench.c

7272d3fd168c7f Christoph Lameter 2026-12-30  240  
7272d3fd168c7f Christoph Lameter 2026-12-30  241  static void alloc_n_free_consume(struct bench_thread *t)
7272d3fd168c7f Christoph Lameter 2026-12-30  242  {
7272d3fd168c7f Christoph Lameter 2026-12-30  243  	struct bench_ctx *ctx = t->ctx;
7272d3fd168c7f Christoph Lameter 2026-12-30  244  	unsigned long *producer_done = &ctx->threads[ctx->single_cpu].data;
7272d3fd168c7f Christoph Lameter 2026-12-30  245  	void **objs = t->objs;
7272d3fd168c7f Christoph Lameter 2026-12-30  246  	unsigned int nr;
7272d3fd168c7f Christoph Lameter 2026-12-30  247  	void *p;
7272d3fd168c7f Christoph Lameter 2026-12-30  248  
7272d3fd168c7f Christoph Lameter 2026-12-30  249  	bench_start(&t->free);
7272d3fd168c7f Christoph Lameter 2026-12-30  250  	for (nr = 0; nr < TEST_COUNT; nr++) {
7272d3fd168c7f Christoph Lameter 2026-12-30  251  		for (;;) {
7272d3fd168c7f Christoph Lameter 2026-12-30  252  			/*
7272d3fd168c7f Christoph Lameter 2026-12-30  253  			 * Check whether the producer is done before looking
7272d3fd168c7f Christoph Lameter 2026-12-30  254  			 * for the object so that no object is missed.
7272d3fd168c7f Christoph Lameter 2026-12-30  255  			 */
7272d3fd168c7f Christoph Lameter 2026-12-30  256  			unsigned long done = smp_load_acquire(producer_done);
7272d3fd168c7f Christoph Lameter 2026-12-30  257  
7272d3fd168c7f Christoph Lameter 2026-12-30  258  			/* Pairs with smp_store_release() in the producer */
7272d3fd168c7f Christoph Lameter 2026-12-30  259  			p = smp_load_acquire(&objs[nr]);
7272d3fd168c7f Christoph Lameter 2026-12-30  260  			if (p)
7272d3fd168c7f Christoph Lameter 2026-12-30  261  				break;
7272d3fd168c7f Christoph Lameter 2026-12-30  262  			if (done)
7272d3fd168c7f Christoph Lameter 2026-12-30  263  				goto out;
7272d3fd168c7f Christoph Lameter 2026-12-30  264  			cpu_relax();
7272d3fd168c7f Christoph Lameter 2026-12-30  265  			/*
7272d3fd168c7f Christoph Lameter 2026-12-30  266  			 * The producer may sleep in the allocator: do not
7272d3fd168c7f Christoph Lameter 2026-12-30  267  			 * hog this CPU on kernels without preemption.
7272d3fd168c7f Christoph Lameter 2026-12-30  268  			 */
7272d3fd168c7f Christoph Lameter 2026-12-30  269  			cond_resched();
7272d3fd168c7f Christoph Lameter 2026-12-30  270  		}
7272d3fd168c7f Christoph Lameter 2026-12-30  271  
7272d3fd168c7f Christoph Lameter 2026-12-30 @272  		kfree(p);
7272d3fd168c7f Christoph Lameter 2026-12-30  273  	}
7272d3fd168c7f Christoph Lameter 2026-12-30  274  out:
7272d3fd168c7f Christoph Lameter 2026-12-30  275  	bench_stop(&t->free, nr);
7272d3fd168c7f Christoph Lameter 2026-12-30  276  }
7272d3fd168c7f Christoph Lameter 2026-12-30  277  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

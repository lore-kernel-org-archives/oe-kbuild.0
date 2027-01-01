Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789060;
	b=SzyaN3MbcDA2b0AZ8FKLWHMBnWi+bm89O/lc7HhoREwpOgF/nN6JnFZHgSOfbPKzMaLj
	 pjmOZ7EUilEKSlrLggODTzzGgI69q/hhW/OhzLAw3k6XOpIthoRqkyYC8pOFBKLsOWjMH
	 IIVz6rem6ul3bbeSwSEiCOTgaeLSWStZEq5tra33iFjPQboyUjJWqlm++7fswHGulLwoc
	 RYi881p5p7BPnUl84vUwCwdKl5OYkG6Li3kZcSPBE38yWMOufv67NniUa4ka+tGUYV+nW
	 dD4BVlBRMWafcDHaTrUVLyCMGSkp/ymwoe54GQg9TZydD1707HyotrFP4zrKbGMY2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=rt9pC/xLt/AXXCT1hhPzD7srPirIx0LnX9obwh4uEv0=;
	b=vbm7IRZ34VrXYCUkQqYmU6PsubPGymiYmKHR06XalWtNv1goPKafuwzOC9f5V/lzFgu4
	 fMInXTmxAymugumXGxVpfmVkZ28OQSiSbZ/B+he2y6WXUr2gxuzg2w8mXroXcUkma2l71
	 CdKIt1cUOFwei7RhIvtK7l5Fk3shbSW9J65LeBouMpmu1xiSEEPRa8LiIUbd6UxX0mNzG
	 Yciiun7FHeqE/+y/KzZUe4lvOZKVUBL4mLT2m9WVcTHhnVbVrhHQcSG2wzT8dqT+s4FIX
	 jSO/S6OcgC0LJjnN0/jXpw+Xr8RX1VFexeyYlDrkk1IcNpcfP7ucv967+7pqBtcivyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APaJ6fX2;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC9A606A684
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC9A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APaJ6fX2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789058; x=1830325058;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rt9pC/xLt/AXXCT1hhPzD7srPirIx0LnX9obwh4uEv0=;
  b=APaJ6fX2HemOjBaihFSvfrg1HlxU5NlQjOhcacAJUjLK6NXneAzJiXoA
   y+VKxXGgRdk82nL6eGD/gV4wByEgqg/3u3nd4uMsDxzI/ENrNhB1MyKXf
   wFO/Kcr5MsvCNyoXmaM7wpnTif7jaO9ppNtyHgWL++XRf98G7DYKXAfVX
   5qGSdLLQd9DnUyQi3QEFy2FmiFyk3f7tXLEAWR8J+aU+8gBZ5fzCp9X4B
   Z+l2xHt0vKeuF/A0GP6GglMvw9vbQZ1BDHkv5oYDnyBIi6x+R7ddVB40t
   0DyIiw3gQrdrsTNXpLhPIVctyDg3X0Be6y3kDahp9RDPA7r7cXACuzLxs
   w==;
X-CSE-ConnectionGUID: /Kcb4htkTwW/aY/bz+ih5w==
X-CSE-MsgGUID: oFiiJOK9Qnqm2+ay2KFrBg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7668404"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7668404"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:37:38 -0800
X-CSE-ConnectionGUID: Zh1ZPzuTQiODFeVjnY5zPw==
X-CSE-MsgGUID: Slg8u91VT3S6arAZzXP5kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20776438"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 31 Dec 2026 23:37:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXCg-000000000qd-2ZHa;
	Fri, 01 Jan 2027 07:37:34 +0000
Date: Fri, 1 Jan 2027 08:37:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
Message-ID: <20270101083539.E8B6Pac4-lkp@intel.com>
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
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101083539.E8B6Pac4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101083539.E8B6Pac4-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/tests/slab_bench.c:272:8-9: ERROR: reference preceded by free on line 272

vim +272 mm/tests/slab_bench.c

7272d3fd168c7fb Christoph Lameter 2026-12-30  240  
7272d3fd168c7fb Christoph Lameter 2026-12-30  241  static void alloc_n_free_consume(struct bench_thread *t)
7272d3fd168c7fb Christoph Lameter 2026-12-30  242  {
7272d3fd168c7fb Christoph Lameter 2026-12-30  243  	struct bench_ctx *ctx = t->ctx;
7272d3fd168c7fb Christoph Lameter 2026-12-30  244  	unsigned long *producer_done = &ctx->threads[ctx->single_cpu].data;
7272d3fd168c7fb Christoph Lameter 2026-12-30  245  	void **objs = t->objs;
7272d3fd168c7fb Christoph Lameter 2026-12-30  246  	unsigned int nr;
7272d3fd168c7fb Christoph Lameter 2026-12-30  247  	void *p;
7272d3fd168c7fb Christoph Lameter 2026-12-30  248  
7272d3fd168c7fb Christoph Lameter 2026-12-30  249  	bench_start(&t->free);
7272d3fd168c7fb Christoph Lameter 2026-12-30  250  	for (nr = 0; nr < TEST_COUNT; nr++) {
7272d3fd168c7fb Christoph Lameter 2026-12-30  251  		for (;;) {
7272d3fd168c7fb Christoph Lameter 2026-12-30  252  			/*
7272d3fd168c7fb Christoph Lameter 2026-12-30  253  			 * Check whether the producer is done before looking
7272d3fd168c7fb Christoph Lameter 2026-12-30  254  			 * for the object so that no object is missed.
7272d3fd168c7fb Christoph Lameter 2026-12-30  255  			 */
7272d3fd168c7fb Christoph Lameter 2026-12-30  256  			unsigned long done = smp_load_acquire(producer_done);
7272d3fd168c7fb Christoph Lameter 2026-12-30  257  
7272d3fd168c7fb Christoph Lameter 2026-12-30  258  			/* Pairs with smp_store_release() in the producer */
7272d3fd168c7fb Christoph Lameter 2026-12-30  259  			p = smp_load_acquire(&objs[nr]);
7272d3fd168c7fb Christoph Lameter 2026-12-30  260  			if (p)
7272d3fd168c7fb Christoph Lameter 2026-12-30  261  				break;
7272d3fd168c7fb Christoph Lameter 2026-12-30  262  			if (done)
7272d3fd168c7fb Christoph Lameter 2026-12-30  263  				goto out;
7272d3fd168c7fb Christoph Lameter 2026-12-30  264  			cpu_relax();
7272d3fd168c7fb Christoph Lameter 2026-12-30  265  			/*
7272d3fd168c7fb Christoph Lameter 2026-12-30  266  			 * The producer may sleep in the allocator: do not
7272d3fd168c7fb Christoph Lameter 2026-12-30  267  			 * hog this CPU on kernels without preemption.
7272d3fd168c7fb Christoph Lameter 2026-12-30  268  			 */
7272d3fd168c7fb Christoph Lameter 2026-12-30  269  			cond_resched();
7272d3fd168c7fb Christoph Lameter 2026-12-30  270  		}
7272d3fd168c7fb Christoph Lameter 2026-12-30  271  
7272d3fd168c7fb Christoph Lameter 2026-12-30 @272  		kfree(p);
7272d3fd168c7fb Christoph Lameter 2026-12-30  273  	}
7272d3fd168c7fb Christoph Lameter 2026-12-30  274  out:
7272d3fd168c7fb Christoph Lameter 2026-12-30  275  	bench_stop(&t->free, nr);
7272d3fd168c7fb Christoph Lameter 2026-12-30  276  }
7272d3fd168c7fb Christoph Lameter 2026-12-30  277  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

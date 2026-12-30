Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621802;
	b=TC38sTupILxpCPpsxMZ9o8xj9STEdU6Iis7rQ24Fjo21aeno1AWojsNHRhfPJZeOkA2P
	 8ZaiTYChBO8lsLs4KqQce9jcXtSwwHlbvTSrAtRvwZoa0ZY+CHMc/8YUxj/ETPw8hkBqr
	 C2SkIRYXylqKBLKuvZGA1EVjdJ0tJ9kzr5hm7AE/l9/MS4Ykx4T/23mrzmOK2uc10+jXk
	 184NQq8eeMIC0biY1Y4LEdGCa3w+c/Cpdkk1jcCBxgKAhuNj41iS6j7Nx1kYxypWxNeLj
	 R3KYR/6fdmKwWILg+1RTtxpQ4fhpFZGemBBWT4DjQ1j5jJCtQgMKVLFW4Gt43ei+1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rAEPYEG2fnquIhO6hKgnxq1LaVH/6eX1ydGBGGU+v3s=;
	b=S0R0i3TKbTd8qBHqDUrdWN/cilVVU1RTqftsKfKOA9xDviQUpzZosOWASImiGZCgOYRz
	 8XNF3nZTnen3dHUn8QI3cOEDrdZtWZ6wED+P6OUZHPS76KJOcTCE3qs1J5OoeRa7nWeUI
	 GmpM+WciqgJ5/WyGXPBnn9WkVzmi62D5JfcU4WkJmD8iElI33jjoKV4JM31WOp8alcoKv
	 izYTmbQephKjomcgbvsq9iQdDPwD1/kYHv1xd+PtOiq4QoinnC9aJv1C4Gbx1EY+7z4Hl
	 lgP1Ge0uMxKWeuX1QPBpCO54dDA2BgAnTS4+DUTi2fZ/c4MBd8GSCC9G9YjUPyPFG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=emBZ8XA8;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1387D606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 09:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1387D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=emBZ8XA8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798621803; x=1830157803;
  h=date:from:to:cc:subject:message-id;
  bh=rAEPYEG2fnquIhO6hKgnxq1LaVH/6eX1ydGBGGU+v3s=;
  b=emBZ8XA8IAn/S2Qb209M1Sd/97s+ZxvBh6pF8i0NiMTTfhPVcz7NciVV
   p2so8/6qn3Wwmcb6aQtduPghVEviqMB9vdFL9fVGHIBAa1Ev+SLixLMHQ
   KQFdSBsgZkR+adRjc4BrpwFEHJBCAdINeA34aSw7KhvK5E141AvcvB5r0
   09neitsxaY4jYwMzety2sfMc0oKz3j9Up/GUHcsEgNfswytNeYnYcTTJq
   s2RgTNmSQAB5YDpU/nTnxUz82kauoq4GONnxO0UWytjbhCCfB0YpZsZNB
   iNCfn1AKoDA4TrLa1zT8e+Xj2VXUOYgXBWLqZae48+14yjsUnOx2Tgy11
   g==;
X-CSE-ConnectionGUID: 376m19F0Twy4JWF76eRhHw==
X-CSE-MsgGUID: RK0DW4xnTSydq4HgnRdKQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7557012"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7557012"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:09:52 -0800
X-CSE-ConnectionGUID: LR4d6gMDRuK67V+xOM7Qtg==
X-CSE-MsgGUID: iMELOd6eRfWvhvvHR+WAXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17827856"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 01:09:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xipgq-000000004ZF-2y6l;
	Wed, 30 Dec 2026 09:09:48 +0000
Date: Wed, 30 Dec 2026 10:09:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: mm/slub.c:4911:undefined reference to
 `__ubsan_handle_return_alignment_assumption'
Message-ID: <20261230100815.2q9Oqk0z-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Rong Xu <xur@google.com>
CC: Nathan Chancellor <nathan@kernel.org>
CC: Kees Cook <kees@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: e88b2fe8b9993c9cae856019b1c31c14b63cad7a kconfig: Remove the architecture specific config for AutoFDO
date:   7 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 7 months ago
config: um-randconfig-r2304-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230100815.2q9Oqk0z-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230100815.2q9Oqk0z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e88b2fe8b999 ("kconfig: Remove the architecture specific config for AutoFDO")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230100815.2q9Oqk0z-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: warning: .tmp_vmlinux1 has a LOAD segment with RWX permissions
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o: in function `kmem_cache_alloc_noprof':
>> mm/slub.c:4911:(.text+0x2b35): undefined reference to `__ubsan_handle_return_alignment_assumption'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o: in function `kmem_cache_alloc_lru_noprof':
   mm/slub.c:4923:(.text+0x3a35): undefined reference to `__ubsan_handle_return_alignment_assumption'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o: in function `kmem_cache_alloc_node_noprof':
   mm/slub.c:4955:(.text+0x4978): undefined reference to `__ubsan_handle_return_alignment_assumption'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o: in function `kmem_cache_alloc_from_sheaf_noprof':
   mm/slub.c:5213:(.text+0x937c): undefined reference to `__ubsan_handle_return_alignment_assumption'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o: in function `__kmalloc_large_noprof':
   mm/slub.c:5262:(.text+0x989d): undefined reference to `__ubsan_handle_return_alignment_assumption'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: mm/slub.o:mm/slub.c:5272: more undefined references to `__ubsan_handle_return_alignment_assumption' follow
   clang: error: linker command failed with exit code 1 (use -v to see invocation)


vim +4911 mm/slub.c

81819f0fc8285a2 Christoph Lameter         2007-05-06  4902  
7bd230a26648ac6 Suren Baghdasaryan        2024-03-21  4903  void *kmem_cache_alloc_noprof(struct kmem_cache *s, gfp_t gfpflags)
2b847c3cb4f8565 Ezequiel Garcia           2012-09-08  4904  {
49378a05ce7f01a Vlastimil Babka           2023-10-26  4905  	void *ret = slab_alloc_node(s, NULL, gfpflags, NUMA_NO_NODE, _RET_IP_,
49378a05ce7f01a Vlastimil Babka           2023-10-26  4906  				    s->object_size);
5b882be4e00e53a Eduard - Gabriel Munteanu 2008-08-19  4907  
2c1d697fb8ba6d2 Harry Yoo                 2022-08-17  4908  	trace_kmem_cache_alloc(_RET_IP_, ret, s, gfpflags, NUMA_NO_NODE);
5b882be4e00e53a Eduard - Gabriel Munteanu 2008-08-19  4909  
5b882be4e00e53a Eduard - Gabriel Munteanu 2008-08-19  4910  	return ret;
2b847c3cb4f8565 Ezequiel Garcia           2012-09-08 @4911  }
7bd230a26648ac6 Suren Baghdasaryan        2024-03-21  4912  EXPORT_SYMBOL(kmem_cache_alloc_noprof);
2b847c3cb4f8565 Ezequiel Garcia           2012-09-08  4913  

:::::: The code at line 4911 was first introduced by commit
:::::: 2b847c3cb4f8565911bd8ce59b8428e635c90594 mm, slub: Rename slab_alloc() -> slab_alloc_node() to match SLAB

:::::: TO: Ezequiel Garcia <elezegarcia@gmail.com>
:::::: CC: Pekka Enberg <penberg@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

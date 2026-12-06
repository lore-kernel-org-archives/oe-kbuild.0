Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556602;
	b=tHnHN4o0eFKbHPtUjQ/tFOvAX0qJstOKsHi5rBRh8cFfGWLiV/NS7Pd84/PTBGOjknyH
	 iivQNgXirTY2Yvs0vmRJRBtaaEa76W4Q7ft2PRVSHUsi+st8ePjznH5fOcyjXkpKAvh39
	 t+dq9eGX02gVC1kwR5ihpIwGVUTItMz2uVzo+sOHdZO9u1UQBw6ObJ1EnUtsTgrjh9fiD
	 DX7oA6cMAxE3fkwAfdmxa0LNiERncyEw9ZrjusgfEXypCxSLRkOYr4mvjX81zNLpbNPEe
	 6Hml7mB12sRUG4B8F5gmumMxiPz4VM2EXU0K5mgs2fqr4KT6ehTOgM7YWEVBp0tq4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pS+xDmOfws4r7fgLyWCxyrObvSxWbjbsPl1WeSLcOTM=;
	b=P5idVNISowXQ3yyd4TuIyX952sk4QOSOPICHXi9zhGu20GlfCYYBa6N7pHE7l0A4AZlV
	 zPYbdpwbcPvCdeiXktk59bzrTUflul2wG42n313o2odFDF/zcqJnmSjGAKMbtBKM8k1N0
	 cZt6raoEbRQOot/yxhYyQ1wdqwtS4gQ0maWir8kpO5pmF30KicDEeT/UpYSXAkeC8+7fA
	 0R3DBExXifCmmyKld3GGNf0t4k6b4Fkphv4s85qqm/gNajcCJClxYmyQxh5BfrjLT5S3e
	 BwpI6mfc12v4flmVwNdRHTcoxR63bbs3IUesBl6KFmdpJXKpmMpmDdhddqZ19NBbc5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UushjUnT;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1137606A337
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1137606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UushjUnT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556602; x=1828092602;
  h=date:from:to:cc:subject:message-id;
  bh=pS+xDmOfws4r7fgLyWCxyrObvSxWbjbsPl1WeSLcOTM=;
  b=UushjUnTQWDzgqRgwimhH5OyiiqzRczQKNusAg3zijeLFLcqJUaAbw8K
   RNznfrp+j42DoD6RVa6L0oZdPsoIAUJ4CvHxr5ZfCW28w3/hOd77RXfBa
   CG4aJwJVyu0oq4ZQNnUmKmSk8H35nbjscHJLwV+VD0LJxh7GiM8j9cudU
   xr4C1KjUdtQbZrvl1Z1AxrbCD352XbsnRCAFxeJpT5o354XXCyNnNqJ49
   cqXDEINQjn12RwUoIFhdX2Jpfy/wSsie8dY09kZeRy/kXUU/8QqV2GA7M
   WYYBzgOVOLuDqUeWHlrNMvJTCc8JSykV+rxpIXccrDoOVOgw/xg4K4LKR
   w==;
X-CSE-ConnectionGUID: Qq91FpJMRCSP8LJF7XFewQ==
X-CSE-MsgGUID: 03SmlWSiRwCN4OKEjV4/tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455605"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455605"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: 8PKgBQv6Q1ybCF/Z5DaV6g==
X-CSE-MsgGUID: wz8oizpATBeJKifHS3BZXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693658"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004z6-2bpS;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:28:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [linux-next:master 15639/16297] kernel/bpf/core.c:1360:1-7:
 preceding lock on line 1284
Message-ID: <20261205134643.vN2WNFR0-lkp@intel.com>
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
TO: Xu Kuohai <xukuohai@huawei.com>
CC: Alexei Starovoitov <ast@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: 88931b030b1909392f1265990df4b6856b49530a [15639/16297] bpf: Reduce branch predictor flush and move it out of pack_mutex
:::::: branch date: 19 hours ago
:::::: commit date: 33 hours ago
config: sh-randconfig-r2101-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205134643.vN2WNFR0-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261205134643.vN2WNFR0-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/core.c:1360:1-7: preceding lock on line 1284

vim +1360 kernel/bpf/core.c

57631054fae6dc Song Liu                  2022-02-04  1271  
0bb99f2cfaae68 Pawan Gupta               2026-06-29  1272  void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
57631054fae6dc Song Liu                  2022-02-04  1273  {
88931b030b1909 Xu Kuohai                 2026-12-03  1274  	bool need_clean;
57631054fae6dc Song Liu                  2022-02-04  1275  	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
88931b030b1909 Xu Kuohai                 2026-12-03  1276  	struct bpf_prog_pack *pack, *p;
88931b030b1909 Xu Kuohai                 2026-12-03  1277  	bool flush = false;
88931b030b1909 Xu Kuohai                 2026-12-03  1278  	unsigned long pos;
57631054fae6dc Song Liu                  2022-02-04  1279  	void *ptr = NULL;
57631054fae6dc Song Liu                  2022-02-04  1280  
88931b030b1909 Xu Kuohai                 2026-12-03  1281  	/* Flush only for cBPF as it may contain a crafted gadget */
88931b030b1909 Xu Kuohai                 2026-12-03  1282  	need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
88931b030b1909 Xu Kuohai                 2026-12-03  1283  	if (need_clean)
88931b030b1909 Xu Kuohai                 2026-12-03 @1284  		mutex_lock(&pack_flush_mutex);
88931b030b1909 Xu Kuohai                 2026-12-03  1285  
ef078600eec20f Song Liu                  2022-03-11  1286  	mutex_lock(&pack_mutex);
ea2babac63d40e Song Liu                  2022-07-13  1287  	if (size > BPF_PROG_PACK_SIZE) {
96cce16e26dd02 Pawan Gupta               2026-06-29  1288  		/*
96cce16e26dd02 Pawan Gupta               2026-06-29  1289  		 * Allocations larger than a pack get their own pages, and
96cce16e26dd02 Pawan Gupta               2026-06-29  1290  		 * predictors are not flushed for such allocation. This is only
96cce16e26dd02 Pawan Gupta               2026-06-29  1291  		 * safe because cBPF programs (the unprivileged attack surface)
96cce16e26dd02 Pawan Gupta               2026-06-29  1292  		 * are bounded well below a pack size.
96cce16e26dd02 Pawan Gupta               2026-06-29  1293  		 */
88931b030b1909 Xu Kuohai                 2026-12-03  1294  		if (need_clean)
96cce16e26dd02 Pawan Gupta               2026-06-29  1295  			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
57631054fae6dc Song Liu                  2022-02-04  1296  		size = round_up(size, PAGE_SIZE);
20e490adea279d Puranjay Mohan            2023-08-31  1297  		ptr = bpf_jit_alloc_exec(size);
7516714947da93 Mike Rapoport (Microsoft  2026-07-16  1298) 		if (ptr && !bpf_jit_mem_is_rox()) {
c733239f8f5308 Christophe Leroy          2024-03-16  1299  			int err;
c733239f8f5308 Christophe Leroy          2024-03-16  1300  
d88bb5eed04ce5 Song Liu                  2022-05-20  1301  			bpf_fill_ill_insns(ptr, size);
57631054fae6dc Song Liu                  2022-02-04  1302  			set_vm_flush_reset_perms(ptr);
c733239f8f5308 Christophe Leroy          2024-03-16  1303  			err = set_memory_rox((unsigned long)ptr,
c733239f8f5308 Christophe Leroy          2024-03-16  1304  					     size / PAGE_SIZE);
c733239f8f5308 Christophe Leroy          2024-03-16  1305  			if (err) {
c733239f8f5308 Christophe Leroy          2024-03-16  1306  				bpf_jit_free_exec(ptr);
c733239f8f5308 Christophe Leroy          2024-03-16  1307  				ptr = NULL;
c733239f8f5308 Christophe Leroy          2024-03-16  1308  			}
57631054fae6dc Song Liu                  2022-02-04  1309  		}
ef078600eec20f Song Liu                  2022-03-11  1310  		goto out;
57631054fae6dc Song Liu                  2022-02-04  1311  	}
88931b030b1909 Xu Kuohai                 2026-12-03  1312  
88931b030b1909 Xu Kuohai                 2026-12-03  1313  	if (need_clean) {
88931b030b1909 Xu Kuohai                 2026-12-03  1314  		/* Prefer a clean area over a flush */
57631054fae6dc Song Liu                  2022-02-04  1315  		list_for_each_entry(pack, &pack_list, list) {
88931b030b1909 Xu Kuohai                 2026-12-03  1316  			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT, 0,
57631054fae6dc Song Liu                  2022-02-04  1317  							 nbits, 0);
88931b030b1909 Xu Kuohai                 2026-12-03  1318  			if (pos < BPF_PROG_CHUNK_COUNT)
88931b030b1909 Xu Kuohai                 2026-12-03  1319  				goto found_clean_area;
a9b1f19a6a673b Pawan Gupta               2026-06-29  1320  		}
a9b1f19a6a673b Pawan Gupta               2026-06-29  1321  	}
a9b1f19a6a673b Pawan Gupta               2026-06-29  1322  
88931b030b1909 Xu Kuohai                 2026-12-03  1323  	list_for_each_entry(pack, &pack_list, list) {
88931b030b1909 Xu Kuohai                 2026-12-03  1324  		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
88931b030b1909 Xu Kuohai                 2026-12-03  1325  		if (pos < BPF_PROG_CHUNK_COUNT)
57631054fae6dc Song Liu                  2022-02-04  1326  			goto found_free_area;
57631054fae6dc Song Liu                  2022-02-04  1327  	}
57631054fae6dc Song Liu                  2022-02-04  1328  
d88bb5eed04ce5 Song Liu                  2022-05-20  1329  	pack = alloc_new_pack(bpf_fill_ill_insns);
57631054fae6dc Song Liu                  2022-02-04  1330  	if (!pack)
57631054fae6dc Song Liu                  2022-02-04  1331  		goto out;
57631054fae6dc Song Liu                  2022-02-04  1332  
57631054fae6dc Song Liu                  2022-02-04  1333  	pos = 0;
57631054fae6dc Song Liu                  2022-02-04  1334  
57631054fae6dc Song Liu                  2022-02-04  1335  found_free_area:
88931b030b1909 Xu Kuohai                 2026-12-03  1336  	if (need_clean) {
88931b030b1909 Xu Kuohai                 2026-12-03  1337  		/*
88931b030b1909 Xu Kuohai                 2026-12-03  1338  		 * The flush below covers all chunks that are free now. Chunks in
88931b030b1909 Xu Kuohai                 2026-12-03  1339  		 * use stay dirty, the rest become clean.
88931b030b1909 Xu Kuohai                 2026-12-03  1340  		 */
a23c1c5396a916 Pawan Gupta               2026-06-29  1341  		list_for_each_entry(p, &pack_list, list)
88931b030b1909 Xu Kuohai                 2026-12-03  1342  			bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT);
88931b030b1909 Xu Kuohai                 2026-12-03  1343  		flush = true;
a23c1c5396a916 Pawan Gupta               2026-06-29  1344  	}
88931b030b1909 Xu Kuohai                 2026-12-03  1345  
88931b030b1909 Xu Kuohai                 2026-12-03  1346  found_clean_area:
88931b030b1909 Xu Kuohai                 2026-12-03  1347  	bitmap_set(pack->dirty_map, pos, nbits);
57631054fae6dc Song Liu                  2022-02-04  1348  	bitmap_set(pack->bitmap, pos, nbits);
57631054fae6dc Song Liu                  2022-02-04  1349  	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
57631054fae6dc Song Liu                  2022-02-04  1350  
57631054fae6dc Song Liu                  2022-02-04  1351  out:
57631054fae6dc Song Liu                  2022-02-04  1352  	mutex_unlock(&pack_mutex);
88931b030b1909 Xu Kuohai                 2026-12-03  1353  
88931b030b1909 Xu Kuohai                 2026-12-03  1354  	if (flush)
88931b030b1909 Xu Kuohai                 2026-12-03  1355  		static_call_cond(bpf_arch_pred_flush)();
88931b030b1909 Xu Kuohai                 2026-12-03  1356  
88931b030b1909 Xu Kuohai                 2026-12-03  1357  	if (need_clean)
88931b030b1909 Xu Kuohai                 2026-12-03  1358  		mutex_unlock(&pack_flush_mutex);
88931b030b1909 Xu Kuohai                 2026-12-03  1359  
57631054fae6dc Song Liu                  2022-02-04 @1360  	return ptr;
57631054fae6dc Song Liu                  2022-02-04  1361  }
57631054fae6dc Song Liu                  2022-02-04  1362  

:::::: The code at line 1360 was first introduced by commit
:::::: 57631054fae6dcc9c892ae6310b58bbb6f6e5048 bpf: Introduce bpf_prog_pack allocator

:::::: TO: Song Liu <song@kernel.org>
:::::: CC: Alexei Starovoitov <ast@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

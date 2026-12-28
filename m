Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499740;
	b=RxnneiDScrPJ/FqROkRPkvpDSuNgR1whOrjy+aTB+e/iFwpRHwm253zdECiGCYbp5dJM
	 QlN02svFtOGHDFfyIB3JXuqLH2KjWPFCok3OIi0SlwDeWdG2YT+p2ZT7HQOSaKDUPw89C
	 w66OEYSPnkBk0hj14Nmh2bZPA39c7HFjR18NsQdC0klM0Iq7xsEeNmKmhV8uJf0Cjl4FG
	 NQEAC2/98w08hvabQ6HusBlEgPRIzxB/YM+vlGOtOkoyzbg4LrrGz4u/M6bq4t8C6xv92
	 nP4OrruLrv4/8wDQA/KrkvonM8RAWP/Zdqz+Mozk0aQ5iOA506ndp15LM0UfuJFMjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499740;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/OXqzqWwlCIlfRQ5vUdWXAfC0yoEFooowrhHIG1WvM4=;
	b=qaezMcnpW8jztSz+xJ5wjZOWiGpEOGDgEL23ha6rBfWJGztLOked0vBY24fpKqBczXgO
	 eURdOnZi+Q/ktUwufeCBDit5hrEx3YhS8QdOZN87yQToMo63UXEv9iFkJUnqysXNNKKdv
	 xcrWH/9nQiIPIw/TBDLF42N+Ygp/GhQmOI/X2d0l6HfgJDbEf1yNuMsxEi91V2+2iUHzN
	 pwlKioqZWyK6Ra2bQ9ujATbnoabTjzQXXtt+JqH3ddZwTzaKrqz1Oeme/kz3NSpeW6CxL
	 uQZ4KO/Mg4B0C47EvnTa+FKoWIBNnDhi4DuzDVYsv8r8i/J1rF4KDyDcfJ6UryXAE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncGTYhMY;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6981E606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 23:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6981E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncGTYhMY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798499739; x=1830035739;
  h=date:from:to:cc:subject:message-id;
  bh=/OXqzqWwlCIlfRQ5vUdWXAfC0yoEFooowrhHIG1WvM4=;
  b=ncGTYhMYyNrc3+Tb81LNcIK8l+XvxFVZOPCiZTbXcsullMbpYSwiV/cq
   rNxQK7yC1yBvuUHvPSNPOz6mU/LO86yeX/sOn+UqRfof2wlUCEXNEWKpy
   SAwO9gR12MjNPiaYUwnlYOKgvcJl/Bm5sF+tMmqHh5cbjD6Kb1auVlMrC
   HaAasgxm/aygCB282RQXD9VQuYnYxKdJCpMOsINLDzK+IkKPRQTAq12QB
   6HZHOv0pe3MNrByMYAa6odlf46ZSInmvMtd+BZq2gRMpEeTSAlk/pLX+v
   fLBDqrGLpoEqdDfUS0WrCnelTccI89UMtPVfQoLoeCZHiDuloPdU79dwR
   Q==;
X-CSE-ConnectionGUID: fIj8pXpoSV64a+SUe7Djww==
X-CSE-MsgGUID: XaqN8nCpTT2BpAFrYH0XZw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7474324"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7474324"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 15:15:38 -0800
X-CSE-ConnectionGUID: ZwII6Y7WSLeD8A6BvxZOIg==
X-CSE-MsgGUID: k7eDe5uBRGqGDTRoFAipFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20198236"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 28 Dec 2026 15:15:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiJwE-000000003vv-2B2l;
	Mon, 28 Dec 2026 23:15:34 +0000
Date: Tue, 29 Dec 2026 00:15:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [akpm-mm:mm-new 48/62] mm/util.c:1176:12-13: WARNING
 opportunity for max()
Message-ID: <20261229000811.lyrmUaAE-lkp@intel.com>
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
TO: Chris Down <chris@chrisdown.name>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
head:   1d13ac1521613f14596217d28de93389b3cd2924
commit: f7e1b5a00aff94efb0f0191db754d42ebbe58da5 [48/62] mm: unify get_cmdline() and /proc/pid/cmdline
:::::: branch date: 2 hours ago
:::::: commit date: 2 hours ago
config: m68k-randconfig-r2103-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229000811.lyrmUaAE-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 14.4.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229000811.lyrmUaAE-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/util.c:1176:12-13: WARNING opportunity for max()

vim +1176 mm/util.c

f7e1b5a00aff94 Chris Down      2026-12-20  1148  
f7e1b5a00aff94 Chris Down      2026-12-20  1149  /**
f7e1b5a00aff94 Chris Down      2026-12-20  1150   * get_cmdline() - copy the cmdline value to a buffer.
f7e1b5a00aff94 Chris Down      2026-12-20  1151   * @task:     the task whose cmdline value to copy.
f7e1b5a00aff94 Chris Down      2026-12-20  1152   * @buffer:   the buffer to copy to.
f7e1b5a00aff94 Chris Down      2026-12-20  1153   * @buflen:   the length of the buffer. Larger cmdline values are truncated
f7e1b5a00aff94 Chris Down      2026-12-20  1154   *            to this length.
f7e1b5a00aff94 Chris Down      2026-12-20  1155   *
f7e1b5a00aff94 Chris Down      2026-12-20  1156   * This copies the start of what /proc/pid/cmdline shows for @task.
f7e1b5a00aff94 Chris Down      2026-12-20  1157   *
f7e1b5a00aff94 Chris Down      2026-12-20  1158   * Return: the size of the cmdline field copied. Note that the copy does
f7e1b5a00aff94 Chris Down      2026-12-20  1159   * not guarantee an ending NULL byte.
f7e1b5a00aff94 Chris Down      2026-12-20  1160   */
f7e1b5a00aff94 Chris Down      2026-12-20  1161  int get_cmdline(struct task_struct *task, char *buffer, int buflen)
f7e1b5a00aff94 Chris Down      2026-12-20  1162  {
f7e1b5a00aff94 Chris Down      2026-12-20  1163  	struct kvec kvec = { .iov_base = buffer, .iov_len = buflen };
f7e1b5a00aff94 Chris Down      2026-12-20  1164  	struct mm_struct *mm;
f7e1b5a00aff94 Chris Down      2026-12-20  1165  	struct iov_iter to;
f7e1b5a00aff94 Chris Down      2026-12-20  1166  	ssize_t res;
f7e1b5a00aff94 Chris Down      2026-12-20  1167  
f7e1b5a00aff94 Chris Down      2026-12-20  1168  	mm = get_task_mm(task);
f7e1b5a00aff94 Chris Down      2026-12-20  1169  	if (!mm)
f7e1b5a00aff94 Chris Down      2026-12-20  1170  		return 0;
f7e1b5a00aff94 Chris Down      2026-12-20  1171  
f7e1b5a00aff94 Chris Down      2026-12-20  1172  	iov_iter_kvec(&to, ITER_DEST, &kvec, 1, buflen);
f7e1b5a00aff94 Chris Down      2026-12-20  1173  	res = get_mm_cmdline(mm, &to, 0);
a90902531a06a0 William Roberts 2014-02-11  1174  	mmput(mm);
f7e1b5a00aff94 Chris Down      2026-12-20  1175  
f7e1b5a00aff94 Chris Down      2026-12-20 @1176  	return res > 0 ? res : 0;
a90902531a06a0 William Roberts 2014-02-11  1177  }
010c164a5fa7e1 Song Liu        2019-09-23  1178  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

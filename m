Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260529;
	b=uon0wcCHWTpFWPLduTrkjyR2O0gk6SsPc9OOqctLUZAG/cr51sH3/lWKlfCkOL8MriCq
	 w0DBq30eHMEBBuQVnjiP/QLh8oitYWbry2Kl50NabQpg+jhFwlbibhXH0K3yohhA2E86n
	 kJs5M6HeLWH3riBRiw1of7vJks+C2wZ6UQIuQ7JP+6RecjvQpQIC/coiyg/LPb8/ct94B
	 +ekuJHr8aMAnq3Yqdgq3pHjXRkgaOhDUS5ZhPGoHVWjj05S98PWGYdhDA8zpsDGcM2+gy
	 Gc5NpS69+BKrBOFQ8nD6/dN4AczvE12zSrZSbQ1EM661ginNVqxRJeNlA6+zyFj43hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260529;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vHVAUSzJwVRevrxeS53CfpI9dB+WuUyT4bKf1vAX9Fk=;
	b=njbQeeJpufb+oLzsTY78SOilx3/LT7VTJCNYS8YzQxbjXecXqPwrnAk+YL2DPWB8XMM6
	 556JBBfiOjiv7SdgxOkZWX91osQM6buUaFRbQI9+twMFoEcwUlRAYUVRHJI6JWWMl34+G
	 9spLODr1avdwtyg5xMyKHJWHzkpFkQMNQlgpRRO0ec9rk0fursggobI+4iC+ALHoKxKye
	 VZ8vARpdBbyAplA+469CO2iDINoNTY7toA0kqSbq2+Mi7+5Nf99eKIA5lnjjYoyH3wmCc
	 gAUAvBVV87eU2Bezv946QX41X4mDGx1eqhHdCeO4CA0APFo5XCljD58200QEBeJG6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DMrZsD/s";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB5D606A697
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB5D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DMrZsD/s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260529; x=1828796529;
  h=date:from:to:cc:subject:message-id;
  bh=vHVAUSzJwVRevrxeS53CfpI9dB+WuUyT4bKf1vAX9Fk=;
  b=DMrZsD/sBKY0klK5uDsxRt+EnpPVVmhRCWTWmaST/Bgwou097hXd+t3i
   qcCuAs2VZiNcBuHDMyRkoPxnvIPnRTyY4nnPthnGJmF8duWQui6/A2CJP
   5zG8jVuCTtIB0tyykUy18ar4l5u6GlKabhvmsqzW3tWF3uEReNK7e8a0Y
   LJ8gFOBtEheqYTNQXW81FG2hqfMIV51cV4nsoimytVPaN5rVxOeOniYbq
   IYz/cbY+zCF0Zl3yE4uKrVoGiPT7UAtPKo3uyh1ki85H0qMrDwgm4HgvG
   JpP+hdxTfs6RtQqaJJ4+zR7vUaZ6aIviwAOWwHkD5HncnPgCivL9FSuXN
   Q==;
X-CSE-ConnectionGUID: so2s/YxpRwKjAV2ZealnMg==
X-CSE-MsgGUID: fJ5iKVPsTAiW7HnHpiCAnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6279731"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6279731"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:02:08 -0800
X-CSE-ConnectionGUID: Wvc0IZ3RSPG2BE7tVV4rcw==
X-CSE-MsgGUID: 3VoFE+N4S6yeM+SqaVrOHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16861064"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 14 Dec 2026 07:02:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd7Yz-000000002uZ-0ZB8;
	Mon, 14 Dec 2026 15:02:05 +0000
Date: Mon, 14 Dec 2026 16:01:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 9/30]
 kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously
 assumed 'b' could be null (see line 8108)
Message-ID: <20261214155307.sdvCX844-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 9ca8e957e2b1e28c285c1e87a598ec7f7a86a469 [9/30] cpu/hotplug: stage target-private resources before boot callbacks
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: x86_64-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214155307.sdvCX844-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261214155307.sdvCX844-lkp@intel.com/

smatch warnings:
kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously assumed 'b' could be null (see line 8108)
kernel/workqueue.c:7020 wq_start_prefetched_worker() error: Calling ida_alloc_max() with a 'max' argument which is a power of 2. -1 missing?

vim +/b +8111 kernel/trace/ring_buffer.c

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8099) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8100) static unsigned long rb_cpu_prepare_pages(struct trace_buffer *buffer, bool prefetch)
554f786e284a6ce Steven Rostedt               2009-03-11  8101  {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8102) 	unsigned long nr_pages = 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8103) 	int cpu;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8104) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8105) 	for_each_buffer_cpu(buffer, cpu) {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8106) 		struct ring_buffer_per_cpu *b = READ_ONCE(buffer->buffers[cpu]);
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8107) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8108) 		if (prefetch && (!b || b->nr_pages < 2 || rb_is_static(b)))
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8109) 			return 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8110) 		if (!nr_pages)
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8111) 			nr_pages = b->nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8112) 		if (nr_pages != b->nr_pages)
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8113) 			return prefetch ? 0 : 2;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8114) 	}
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8115) 	return nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8116) }
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8117) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

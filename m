Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335108;
	b=ohdP7lRoYkEb7pRWA8g1G+W+gVW2kMKtqgMaTD0Ci88MVb2CnHtpaIsNEHMO9LcwjB6S
	 EKmD7rMKtLXHF3aCjv4dkxUtyF1twy9nHxXrMv9QNj40lUA9jWvKd4wOp5Yq9Q23Dm7Ym
	 NosvqK1tArOY2ZXBgj0bLTP/8rV+c9CaLC9Wx10hxpLjjEAru0EO3V45k0fbZTDQiZQbk
	 aI/4R+4VcJLDDiGIxmnWFEDyID+2Ew1zFmQ5Joqtq303CZQF5a32cQqDtZ+fN1YAolOHe
	 lSZj/hH2V+8q7rwclZdS+wrwrehc7gA2ZoqGsyUkXz2XqtlwANjci0sGPJavbklCK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335108;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b4f8aTVi/ATz0TSmpBj9+ufGvhwDchkE8KUYOdUKt0U=;
	b=bGpz73HEMtjtRsbMAUU9kTXg101stuSzGaasI9XSpZhaWF6U4wyytzx5xcZtLqtpffps
	 3MU8Vjtg9fmcxMJgaCnlqFor/89lvZ0LHxAL9A8MCy0gFlwj45TkgbgZSjjRTGDmCE642
	 ixdMLCd09AEfQnDz+kXG9EPwhleI8mIBVYTeJTL9MpDVvvaBb/jJcGVQzr8MkA1mBBBnM
	 IJnpUmIOLWRSDeq+1PIghTikIoPiwdLbe1zndm/m/im7wR7L+lU30XlWthLK87ax+nerm
	 I1BBOX91kNARkty13LalN8cJHssRhXEPjGLnj/uN/S3gUd4HQZQrXHbfVJc5KkGxv7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="U/mJ6IOV";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F6E606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U/mJ6IOV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796335108; x=1827871108;
  h=date:from:to:cc:subject:message-id;
  bh=b4f8aTVi/ATz0TSmpBj9+ufGvhwDchkE8KUYOdUKt0U=;
  b=U/mJ6IOV7OP3Qk2yLVPVEcPmFZRgD4S9/Kiq9I6WiaG1bbibA7aboz/F
   Yo8v65ktSSy2IPYKHP8Xegs1W1O+dijyb4SOd2PB7MRz2FURy3qmNKmBv
   gLDHjy2AhjO0TNCjaYuviIb8iuMTWbKUZ2ZGhdlY3zeNJGkx+tTqN1R5n
   fqlFHK24fZvCzG8yqwp0dssi8NpwyB0V3YPXFjZQ6blNDMm2301QVZlxH
   8Q9XfsNUSzyfh+xf8n1bYb5Ne8PSuXRqmW1USeHHCy7TPwUgvGqtImS86
   qw7UQOx/tXJLl/hkdZnqsjl7s9ex3/DAOPYCXhexcTO4J5rWF6Kl3qyWu
   Q==;
X-CSE-ConnectionGUID: MVtc+2ebQ6u/1uNz/hvF/A==
X-CSE-MsgGUID: DcUIeyC6QA6k5/J1QAgVLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5172469"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5172469"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:58:26 -0800
X-CSE-ConnectionGUID: ux+IwITHTB+JS5jDdkzrvw==
X-CSE-MsgGUID: WAMuecabSteavLaPRZhRig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13983856"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 13:58:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEop-000000003ya-1zRp;
	Thu, 03 Dec 2026 21:58:23 +0000
Date: Thu, 03 Dec 2026 22:57:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8079/15362]
 kernel/bpf/precision.c:385:15: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203225427.QfSx2CjS-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Alexei Starovoitov <ast@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 37e13b091537b2e41b85a2f362e6defece1ed351 [8079/15362] bpf: Find the xregs that an unproven insn depends on
:::::: branch date: 2 hours ago
:::::: commit date: 13 days ago
config: nios2-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203225427.QfSx2CjS-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203225427.QfSx2CjS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203225427.QfSx2CjS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/precision.c:385:15: sparse: sparse: Initializer entry defined twice
   kernel/bpf/precision.c:385:15: sparse:   also defined here
   kernel/bpf/precision.c:501:17: sparse: sparse: Initializer entry defined twice
   kernel/bpf/precision.c:501:17: sparse:   also defined here
   kernel/bpf/precision.c:643:22: sparse: sparse: Initializer entry defined twice
   kernel/bpf/precision.c:643:22: sparse:   also defined here
   kernel/bpf/precision.c:644:29: sparse: sparse: Initializer entry defined twice
   kernel/bpf/precision.c:644:29: sparse:   also defined here
   kernel/bpf/precision.c:667:30: sparse: sparse: Initializer entry defined twice
   kernel/bpf/precision.c:667:30: sparse:   also defined here

vim +385 kernel/bpf/precision.c

37e13b091537b2 Alexei Starovoitov 2026-11-20  347  
37e13b091537b2 Alexei Starovoitov 2026-11-20  348  /*
37e13b091537b2 Alexei Starovoitov 2026-11-20  349   * A backward slice: the same backward analysis as liveness, from other seeds.
37e13b091537b2 Alexei Starovoitov 2026-11-20  350   *
37e13b091537b2 Alexei Starovoitov 2026-11-20  351   *  liveness:      start from the reads of ALL insns
37e13b091537b2 Alexei Starovoitov 2026-11-20  352   *  data_deps:     start from the reads of the unproven insn
37e13b091537b2 Alexei Starovoitov 2026-11-20  353   *  control_deps:  start from the reads of the jumps that can skip the unproven insn
37e13b091537b2 Alexei Starovoitov 2026-11-20  354   *
37e13b091537b2 Alexei Starovoitov 2026-11-20  355   *                                        data     control
37e13b091537b2 Alexei Starovoitov 2026-11-20  356   *  1: r6 = ctx->idx                      r1       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  357   *  2: r7 = 0                             r6       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  358   *  3: if r6 <= 7 goto 5                  r6       r7
37e13b091537b2 Alexei Starovoitov 2026-11-20  359   *  4: r7 = -22                           r6       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  360   *  5: r8 = 1               join point    r6       r7
37e13b091537b2 Alexei Starovoitov 2026-11-20  361   *  6: if r9 == 0 goto 8                  r6       r7 r8
37e13b091537b2 Alexei Starovoitov 2026-11-20  362   *  7: r8 = 2                             r6       r7
37e13b091537b2 Alexei Starovoitov 2026-11-20  363   *  8: if r8 == 3 goto exit join point    r6       r7 r8    <- seed of control_deps: r8
37e13b091537b2 Alexei Starovoitov 2026-11-20  364   *  9: if r7 != 0 goto exit               r6       r7       <- seed of control_deps: r7
37e13b091537b2 Alexei Starovoitov 2026-11-20  365   * 10: r2 = r6                            r6       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  366   * 11: r2 <<= 3                           r2       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  367   * 12: r3 = map value                     r2       -
37e13b091537b2 Alexei Starovoitov 2026-11-20  368   * 13: r3 += r2                           r2 r3    -
37e13b091537b2 Alexei Starovoitov 2026-11-20  369   * 14: r0 = *(u64 *)(r3 + 0)              r3       -        <- seed of data_deps: r3
37e13b091537b2 Alexei Starovoitov 2026-11-20  370   *
37e13b091537b2 Alexei Starovoitov 2026-11-20  371   * controlled_insns gets the insns that write an xreg of @masks, for add_transitive_deps().
37e13b091537b2 Alexei Starovoitov 2026-11-20  372   */
37e13b091537b2 Alexei Starovoitov 2026-11-20  373  int bpf_compute_deps(struct bpf_verifier_env *env, unsigned long *masks,
37e13b091537b2 Alexei Starovoitov 2026-11-20  374  		     const unsigned long *seed_insns)
37e13b091537b2 Alexei Starovoitov 2026-11-20  375  {
37e13b091537b2 Alexei Starovoitov 2026-11-20  376  	struct bpf_subprog_info *sub = env->subprog_info;
37e13b091537b2 Alexei Starovoitov 2026-11-20  377  	struct bpf_precision *prec = env->precision;
37e13b091537b2 Alexei Starovoitov 2026-11-20  378  	unsigned long in[XREG_WORDS], *old;
37e13b091537b2 Alexei Starovoitov 2026-11-20  379  	int i, k, s, t, idx, err = 0;
37e13b091537b2 Alexei Starovoitov 2026-11-20  380  	struct bpf_iarray *succ;
37e13b091537b2 Alexei Starovoitov 2026-11-20  381  	bool changed = true, held;
37e13b091537b2 Alexei Starovoitov 2026-11-20  382  	u32 bits;
37e13b091537b2 Alexei Starovoitov 2026-11-20  383  	u8 *ret;
37e13b091537b2 Alexei Starovoitov 2026-11-20  384  
37e13b091537b2 Alexei Starovoitov 2026-11-20 @385  	ret = kvcalloc(env->subprog_cnt, sizeof(*ret), BPF_VERIFIER_GFP);
37e13b091537b2 Alexei Starovoitov 2026-11-20  386  	if (!ret)
37e13b091537b2 Alexei Starovoitov 2026-11-20  387  		return -ENOMEM;
37e13b091537b2 Alexei Starovoitov 2026-11-20  388  	memset(masks, 0, prec->words * sizeof(long));
37e13b091537b2 Alexei Starovoitov 2026-11-20  389  	bitmap_zero(prec->held_insns, env->prog->len);
37e13b091537b2 Alexei Starovoitov 2026-11-20  390  	bitmap_zero(prec->controlled_insns, env->prog->len);
37e13b091537b2 Alexei Starovoitov 2026-11-20  391  	prec->taken = (struct taken_funcs){};
37e13b091537b2 Alexei Starovoitov 2026-11-20  392  	while (changed) {
37e13b091537b2 Alexei Starovoitov 2026-11-20  393  		changed = false;
37e13b091537b2 Alexei Starovoitov 2026-11-20  394  		bpf_add_cost(env, env->cfg.gotox_edges, BPF_COST_COPY);
37e13b091537b2 Alexei Starovoitov 2026-11-20  395  		err = bpf_add_cost_and_check(env, prec->words + env->prog->len, BPF_COST_XREG);
37e13b091537b2 Alexei Starovoitov 2026-11-20  396  		if (err)
37e13b091537b2 Alexei Starovoitov 2026-11-20  397  			break;
37e13b091537b2 Alexei Starovoitov 2026-11-20  398  		/* callees first */
37e13b091537b2 Alexei Starovoitov 2026-11-20  399  		for (k = 0; k < env->subprog_cnt; k++) {
37e13b091537b2 Alexei Starovoitov 2026-11-20  400  			s = env->subprog_topo_order[k];
37e13b091537b2 Alexei Starovoitov 2026-11-20  401  			bits = prec->func[s].words * BITS_PER_LONG;
37e13b091537b2 Alexei Starovoitov 2026-11-20  402  			for (i = sub[s].postorder_start; i <= sub[s + 1].postorder_start; i++) {
37e13b091537b2 Alexei Starovoitov 2026-11-20  403  				/* it can be dead code, see push_unwind_exit() */
37e13b091537b2 Alexei Starovoitov 2026-11-20  404  				idx = i < sub[s + 1].postorder_start ? env->cfg.insn_postorder[i] :
37e13b091537b2 Alexei Starovoitov 2026-11-20  405  				      sub[s].bail_insn;
37e13b091537b2 Alexei Starovoitov 2026-11-20  406  				if (idx < 0)
37e13b091537b2 Alexei Starovoitov 2026-11-20  407  					break;
37e13b091537b2 Alexei Starovoitov 2026-11-20  408  				bitmap_zero(in, bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  409  				succ = bpf_insn_successors(env, idx);
37e13b091537b2 Alexei Starovoitov 2026-11-20  410  				held = false;
37e13b091537b2 Alexei Starovoitov 2026-11-20  411  				iarray_for_each(t, succ) {
37e13b091537b2 Alexei Starovoitov 2026-11-20  412  					bitmap_or(in, in, mask_at(env, masks, s, t), bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  413  					held |= test_bit(t, prec->held_insns);
37e13b091537b2 Alexei Starovoitov 2026-11-20  414  				}
37e13b091537b2 Alexei Starovoitov 2026-11-20  415  				t = bpf_head_guard_target(env, idx);
37e13b091537b2 Alexei Starovoitov 2026-11-20  416  				if (t >= 0)
37e13b091537b2 Alexei Starovoitov 2026-11-20  417  					bitmap_or(in, in, mask_at(env, masks, s, t), bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  418  				changed |= compute_insn_deps(env, masks, ret, s, idx,
37e13b091537b2 Alexei Starovoitov 2026-11-20  419  							     test_bit(idx, seed_insns), in, held);
37e13b091537b2 Alexei Starovoitov 2026-11-20  420  				if (idx == prec->loop_carried_at) {
37e13b091537b2 Alexei Starovoitov 2026-11-20  421  					bitmap_or(in, in, prec->loop_carried, bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  422  					changed |= !(ret[s] & RET_STORES);
37e13b091537b2 Alexei Starovoitov 2026-11-20  423  					ret[s] |= RET_STORES;
37e13b091537b2 Alexei Starovoitov 2026-11-20  424  				}
37e13b091537b2 Alexei Starovoitov 2026-11-20  425  				old = mask_at(env, masks, s, idx);
37e13b091537b2 Alexei Starovoitov 2026-11-20  426  				changed |= !bitmap_subset(in, old, bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  427  				bitmap_or(old, old, in, bits);
37e13b091537b2 Alexei Starovoitov 2026-11-20  428  			}
37e13b091537b2 Alexei Starovoitov 2026-11-20  429  			if (!sub[s].addr_taken)
37e13b091537b2 Alexei Starovoitov 2026-11-20  430  				continue;
37e13b091537b2 Alexei Starovoitov 2026-11-20  431  			prec->taken.args |= compute_call_deps(env, masks, ret, s, prec->taken.needs,
37e13b091537b2 Alexei Starovoitov 2026-11-20  432  							      &prec->taken.held, &changed);
37e13b091537b2 Alexei Starovoitov 2026-11-20  433  			prec->taken.ret |= ret[s];
37e13b091537b2 Alexei Starovoitov 2026-11-20  434  		}
37e13b091537b2 Alexei Starovoitov 2026-11-20  435  	}
37e13b091537b2 Alexei Starovoitov 2026-11-20  436  	kvfree(ret);
37e13b091537b2 Alexei Starovoitov 2026-11-20  437  	return err;
37e13b091537b2 Alexei Starovoitov 2026-11-20  438  }
37e13b091537b2 Alexei Starovoitov 2026-11-20  439  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

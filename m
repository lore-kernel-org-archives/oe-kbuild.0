Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857725;
	b=kwBMvYxxjyUb5XZ5XJCc3qY8m6OMpeM5kTW+dpzJdoS2IzOW5DiRVvzOb+Ao1trqGjQX
	 t/AjwRQkQw0WEWzP7A1v1RWV8pZHqrimnzVPLsIjbCaJmSg1qPrrF2A/0FWboae4JBXGb
	 Agmncy7LLMs03N1CCERx7CHiRGEfQV1KpKJLe1xWUTCKSuChQ5peU56rlcAkdBwNMetpz
	 0AyNNrBBpgblTBROnlBQfqBQrCIO+R71b11+Xr2pouTs91JEIoDvYh7hB8H2axV9bmWJq
	 gziiB/zCHefPinqS0tNSp+znNiIsRRZUTsHWuMjHQVy4Y6AQDVh/2RVbB+hgSVewNuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7xhrBOWCNS3QjnhtX6lAsANu10lct3ZMdSIgCG5cBW8=;
	b=hHY4AW2+y4e8AEEIxyWbcDiJOiSpuEIJwOOj0bZn2rR1V5Acdxxakenyb5TbrN9QHniD
	 M2HBl7iqWilel6FxGEm+EELef9k7s1PCFLd+CljHI6XTLkNk71axcM17aPcpookNcwlhk
	 8q2cHTx/RMh9w7BWTIDcmcjB024CdXQO5XRimQ0BsPf1xVi9BFCRgKdef+tDODhlvqRvF
	 e7VYUBe7kcltdN5ao8QyeWNlTUs0p6GDrOBhRmZqxBSZf8ZePVnPpACsLDSoc0WRG7Stc
	 7de0WZWC3yepqJNlzgMWQojt5HzGVaVRltxfHzbRX/QXVUIhiX2UBMhysGIBDrcDV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GTwE7/im";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCC5606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 02:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GTwE7/im
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798857723; x=1830393723;
  h=date:from:to:cc:subject:message-id;
  bh=7xhrBOWCNS3QjnhtX6lAsANu10lct3ZMdSIgCG5cBW8=;
  b=GTwE7/imG7cILbQrDaDQc2GlTpWklKeiu2Ajdzav6Vep+srYjVNsjuY8
   +gCKhx94AnzfA84lPvFpCJ98c4W93C790O5cFhg1ZaPVRubiwbFShjV0f
   H5v0kf+2TV1UEVVBPi7G2fX8QwqUdfzuopkUAnXaYH/yNpgIarrPAyxbc
   U4FAmkIkf/thX+JBat+olPM0QA34CU2h95c8s0GXcOj7GOpgLVL9Xq8XR
   4bhVNLsiUPb1cpcTrnhhwHFqZXBTU59Yh6chghVrbsrjsM2WwlLmdN7E+
   iWveN9QSHO1NcbV/UTGuogEitBo4NRb/S9+m/TCRyMB1TNKYHWX0el7Kh
   g==;
X-CSE-ConnectionGUID: OLvM6Ph3TBWgLb0yTYEojA==
X-CSE-MsgGUID: 6XXj+tyATNmZj5ps1dRF9g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7587368"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7587368"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 18:42:03 -0800
X-CSE-ConnectionGUID: OTB7lC3gS+Ghr/LazvUntQ==
X-CSE-MsgGUID: dggMZ50bStyc9cnl/z5W4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18346239"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 18:42:01 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjp4A-00000000175-2BUv;
	Sat, 02 Jan 2027 02:41:58 +0000
Date: Sat, 02 Jan 2027 03:41:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:net-wireless-nl80211 1/6]
 kernel/bpf/verifier.c:22823 unwind_frame() warn: variable dereferenced before
 check 'plan' (see line 22747)
Message-ID: <20270102034004.nhSIGWbO-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux net-wireless-nl80211
head:   cb6ace2215c9ef07416506dbdc151f29cd798ca6
commit: 4a67b99537a614118beb995cad8b9b8bea782324 [1/6] err.h, sched/signal.h: Convert error and restart helpers to macros
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: sh-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102034004.nhSIGWbO-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102034004.nhSIGWbO-lkp@intel.com/

smatch warnings:
kernel/bpf/verifier.c:22823 unwind_frame() warn: variable dereferenced before check 'plan' (see line 22747)

vim +/plan +22823 kernel/bpf/verifier.c

45b176498507af Alexei Starovoitov      2026-12-01  22702  
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22703  /*
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22704   * The current frame of @st leaves at @insn_idx, a site of @kind, and @st is consumed. No insn
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22705   * stands for the landing pad in the main pass: the verifier generates it afterwards, see
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22706   * kernel/bpf/pads.c. So record what the frame holds, see bpf_pad_visit(), and do to @st what the
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22707   * pad will do: release what the frame holds, put the value of the cancellation into R0 and leave
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22708   * the frame as an exit does, marked as cancelled. At BPF_SITE_CALL the program unwinds instead:
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22709   * the pad ends in unwind_exit and can pass R0 on, see bpf_pad_passes_on().
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22710   *
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22711   * If the verifier cannot generate the pad, @st ends here. That is an error of the pass, recorded
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22712   * as an unproven insn, only at a site that the program is certain to keep, see site_is_certain().
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22713   * Otherwise bpf_pads_settle() raises it if the site is still there. A call in a frame that cannot
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22714   * be cancelled is no error if its callees can skip their sites, see bpf_pad_skip_faults().
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22715   */
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22716  static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22717  			enum bpf_site_kind kind)
1672958500c732 Alexei Starovoitov      2026-12-01  22718  {
1672958500c732 Alexei Starovoitov      2026-12-01  22719  	struct bpf_func_state *frame = st->frame[st->curframe];
527c7c11072785 Alexei Starovoitov      2026-12-01  22720  	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
1672958500c732 Alexei Starovoitov      2026-12-01  22721  	struct bpf_verifier_state *cur = env->cur_state;
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22722  	int cur_idx = env->insn_idx, err = 0;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22723  	bool kernel = bpf_site_is_cancel(kind), passes_on, late;
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22724  	struct bpf_pad_plan *plan = NULL;
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22725  	bool print_state, certain = true, stuck;
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22726  	enum bpf_pad_conflict conflict;
1672958500c732 Alexei Starovoitov      2026-12-01  22727  	u32 cnt;
1672958500c732 Alexei Starovoitov      2026-12-01  22728  
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22729  	env->cur_state = st;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22730  	env->insn_idx = insn_idx;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22731  	passes_on = bpf_pad_passes_on(env, frame->subprogno, kind);
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22732  	if (kind != BPF_SITE_FAULT) {
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22733  		/* Keep the suspects for an error that only bpf_pads_settle() raises. */
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22734  		env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22735  		plan = bpf_pad_visit(env, st, insn_idx, kind);
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22736  		err = PTR_ERR_OR_ZERO(plan);
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22737  		if (err)
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22738  			goto out;
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22739  		conflict = frame_cannot_unwind(env, st);
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22740  		/*
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22741  		 * The frame cannot be cancelled. If the site can be skipped, that replaces any
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22742  		 * other reason: no landing pad runs in this frame, see bpf_pads_settle().
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22743  		 */
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22744  		if (conflict && (!plan->conflict || !bpf_pad_must_unwind(env, plan)))
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22745  			plan->conflict = conflict;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22746  		/* The value becomes the return value of the program, so it has to be a scalar. */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01 @22747  		if (!plan->conflict && !passes_on &&
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22748  		    bpf_site_has_value(env, frame->subprogno, kind) &&
af5311c370d8eb Alexei Starovoitov      2026-12-01  22749  		    frame->regs[bpf_site_value_reg(kind)].type != SCALAR_VALUE)
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22750  			plan->conflict = BPF_CONFLICT_NO_VALUE;
45b176498507af Alexei Starovoitov      2026-12-01  22751  		certain = site_is_certain(env, plan, insn_idx);
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22752  		stuck = plan->conflict == BPF_CONFLICT_CANNOT_UNWIND ||
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22753  			plan->conflict == BPF_CONFLICT_NO_EXIT;
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22754  		/*
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22755  		 * There is no other way out. Not for may_goto of the program, an access to arena
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22756  		 * and a call above them either, but in a subprog that cannot unwind, and whether
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22757  		 * it is one may be found later in the pass. Then this error was none, see
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22758  		 * do_check_all().
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22759  		 */
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22760  		if (plan->conflict && certain && (bpf_pad_must_unwind(env, plan) || !stuck)) {
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22761  			bpf_pad_log(env, insn_idx, plan);
3cb2e97f646c36 Kumar Kartikeya Dwivedi 2026-12-01  22762  			/* for bpf_pads_note_causes() */
3cb2e97f646c36 Kumar Kartikeya Dwivedi 2026-12-01  22763  			plan->failed = true;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22764  			err = -EINVAL;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22765  			goto unproven;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22766  		}
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22767  		/*
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22768  		 * The frame of the call cannot be cancelled, and its callees were cancelled only at
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22769  		 * sites that can be skipped. Mark them 'stuck', which stuck_frame_calls() missed.
c308731016f712 Kumar Kartikeya Dwivedi 2026-12-01  22770  		 */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22771  		if (stuck && bpf_site_is_call(kind) && !bpf_pad_must_unwind(env, plan))
06fee2f8f7ceab Kumar Kartikeya Dwivedi 2026-12-01  22772  			err = bpf_pad_skip_faults(env, plan, insn_idx);
45b176498507af Alexei Starovoitov      2026-12-01  22773  		if (plan->conflict)
45b176498507af Alexei Starovoitov      2026-12-01  22774  			goto out;
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22775  	}
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22776  
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22777  	/* At an access to arena check_arena_site() has recorded the state, if anything is held. */
e1e72c9051ca3a Kumar Kartikeya Dwivedi 2026-12-01  22778  	err = release_frame_resources(env, bpf_pad_plan(&env->insn_aux_data[insn_idx], kind));
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22779  	if (err)
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22780  		goto out;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22781  	if (passes_on) {
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22782  		/* R0 stays as the callee left it, unless a release invalidated it. */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22783  	} else if (!bpf_site_has_value(env, frame->subprogno, kind)) {
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22784  		bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], bpf_cancelled_retval(env));
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22785  		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
af5311c370d8eb Alexei Starovoitov      2026-12-01  22786  	} else if (bpf_site_value_reg(kind) != BPF_REG_0) {
af5311c370d8eb Alexei Starovoitov      2026-12-01  22787  		frame->regs[BPF_REG_0] = frame->regs[bpf_site_value_reg(kind)];
af5311c370d8eb Alexei Starovoitov      2026-12-01  22788  		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22789  	}
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22790  	/* A pad that does not pass R2 on clears it. R2 matters only for a returned pair. */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22791  	if (!bpf_pad_passes_r2(env, frame->subprogno, kind)) {
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22792  		if (bpf_ret_reg_pair(env, frame->subprogno))
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22793  			__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22794  		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22795  	}
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22796  
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22797  	st->unwound = 0;
8021b5d6fe0b94 Alexei Starovoitov      2026-12-02  22798  	if (sub->bail_unwinds && !frame_is_top(env, st))
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22799  		st->unwound = bpf_unwound_mark(kernel, false);
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22800  	/*
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22801  	 * The callers of a global subprog were verified before it. Mark them, and start the pass
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22802  	 * again if the subprog still unwinds when the pass ends, see settle_late_unwinds().
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22803  	 */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22804  	late = st->unwound && bpf_subprog_is_global(env, frame->subprogno) &&
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22805  	       !(kernel ? sub->did_cancel : sub->did_unwind);
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22806  	if (st->unwound && kernel)
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22807  		sub->did_cancel = true;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22808  	else if (st->unwound)
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22809  		sub->did_unwind = true;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22810  	if (late) {
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22811  		err = mark_unwind_above(env);
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22812  		if (err)
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22813  			goto out;
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22814  		env->pads_late = true;
782f1b24ba7828 Alexei Starovoitov      2026-12-01  22815  	}
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22816  	if (st->unwound)
16a4ef70ff7345 Kumar Kartikeya Dwivedi 2026-12-01  22817  		bpf_pad_note_left(env, sub, plan, kind);
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22818  	/* Recorded per way of leaving: a caller asks about cancel_exit or about unwind_exit. */
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22819  	if (st->unwound && kernel) {
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22820  		sub->must_cancel |= plan && bpf_pad_must_unwind(env, plan);
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22821  		sub->cancels_for_sure |= certain;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22822  	} else if (st->unwound) {
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01 @22823  		sub->must_unwind |= plan && bpf_pad_must_unwind(env, plan);
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22824  		sub->unwinds_for_sure |= certain;
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22825  	}
1672958500c732 Alexei Starovoitov      2026-12-01  22826  	if (env->log.level & BPF_LOG_LEVEL2)
1672958500c732 Alexei Starovoitov      2026-12-01  22827  		verbose(env, "from %d to %s of func#%d\n", insn_idx,
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22828  			!st->unwound ? "exit" : kernel ? "cancel_exit" : "unwind_exit",
dff82cb24ee463 Kumar Kartikeya Dwivedi 2026-12-01  22829  			frame->subprogno);
8021b5d6fe0b94 Alexei Starovoitov      2026-12-02  22830  	if (frame_is_top(env, st)) {
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22831  		err = PROCESS_BPF_EXIT;
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22832  	} else if (!st->curframe && st->instance_id) {
1672958500c732 Alexei Starovoitov      2026-12-01  22833  		/*
1672958500c732 Alexei Starovoitov      2026-12-01  22834  		 * The states that leave the function are compared as if they were at one exit, so
1672958500c732 Alexei Starovoitov      2026-12-01  22835  		 * leave the loops first. A recursion is not left, see loop_stack_pop().
1672958500c732 Alexei Starovoitov      2026-12-01  22836  		 */
1672958500c732 Alexei Starovoitov      2026-12-01  22837  		cnt = frame->loop_stack_cnt &&
1672958500c732 Alexei Starovoitov      2026-12-01  22838  		      frame->loop_stack[0].loop->kind == BPF_LOOP_RECURSION;
1672958500c732 Alexei Starovoitov      2026-12-01  22839  		if (frame->loop_stack_cnt != cnt) {
1672958500c732 Alexei Starovoitov      2026-12-01  22840  			leave_loops(frame, cnt);
1672958500c732 Alexei Starovoitov      2026-12-01  22841  			bpf_equations_clean(env, st);
1672958500c732 Alexei Starovoitov      2026-12-01  22842  		}
e935c59c3ff12f Alexei Starovoitov      2026-12-01  22843  		err = exit_func_on_its_own(env, sub->exit_idx);
1672958500c732 Alexei Starovoitov      2026-12-01  22844  	} else {
af5311c370d8eb Alexei Starovoitov      2026-12-01  22845  		err = process_bpf_exit_full(env, &print_state);
1672958500c732 Alexei Starovoitov      2026-12-01  22846  	}
1672958500c732 Alexei Starovoitov      2026-12-01  22847  	if (err == INSN_IDX_UPDATED)
1672958500c732 Alexei Starovoitov      2026-12-01  22848  		err = bpf_flow_deliver(env, st, env->insn_idx, insn_idx, false);
1672958500c732 Alexei Starovoitov      2026-12-01  22849  	else if (err == PROCESS_BPF_EXIT)
1672958500c732 Alexei Starovoitov      2026-12-01  22850  		err = 0;
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22851  unproven:
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22852  	/* The site is an unproven insn for @st, also if a check of the exit failed. */
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22853  	if (err < 0 && st->frame[0])
1672958500c732 Alexei Starovoitov      2026-12-01  22854  		err = min(bpf_flow_edge_unproven(env, st, insn_idx, err), 0);
e9f9a2e203ae30 Alexei Starovoitov      2026-12-01  22855  out:
1672958500c732 Alexei Starovoitov      2026-12-01  22856  	env->cur_state = cur;
1672958500c732 Alexei Starovoitov      2026-12-01  22857  	/* On an error env->insn_idx stays at the site, where the error is recorded. */
1672958500c732 Alexei Starovoitov      2026-12-01  22858  	if (err >= 0)
1672958500c732 Alexei Starovoitov      2026-12-01  22859  		env->insn_idx = cur_idx;
1672958500c732 Alexei Starovoitov      2026-12-01  22860  	return err;
1672958500c732 Alexei Starovoitov      2026-12-01  22861  }
1672958500c732 Alexei Starovoitov      2026-12-01  22862  

:::::: The code at line 22823 was first introduced by commit
:::::: dff82cb24ee46322fcc8f5acdb19c264f918a40b bpf: Use cancel_exit to leave a frame that the kernel cancels

:::::: TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
:::::: CC: Alexei Starovoitov <ast@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

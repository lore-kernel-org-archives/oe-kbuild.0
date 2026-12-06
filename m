Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=jnVA8Qa7Ias+VgnVFX7Bwdx+8TVm7KqA/uxlaHNwK+1BWRcfmsPDeUnq280n6RITZgvd
	 vpoj48paQfIiw1pAB0cFXzkeEhZYajGH+bUcYtFzbMDOCPXHKnZz99yXN7KgaCOtBj0gi
	 OmFHakqKZA0WdCeHKV/PqmPa/Qw8bLwJ5hoGnnJFdqaTUwAdKKWglIpbjBgTr87Q2SAVZ
	 wu3DfqWBJMsACYXOD6AaCmAsyB8wZ1WjGaEaoGpESepeGFXy6yy+uJMnq8NeWSmr6wb/4
	 a1hHAHVHVyf3ofqwcRKV6tzLAqOmqXsiIpefpftq+/NUBdYAArWlFnZEtJSckVZM2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=E8SGx8RS+JAivYUe68qPly44VXjK1oJE++zTmPfWgpk=;
	b=O0yO2geabHOVD+VStuESZv5D35K1WbbcoUCRK17OfVw9uW46oPEGN0uejYVuMZ0mzHbH
	 NArRiF5ZFkAdVQLP7g/qnX9zxxfdFZuA/fo5Cu7xKw7NoDdEzlHT0Ap7qP0xhXL4y7Iqt
	 zpNvQdwUyS2Ie5ftSoMXbvqyR+hSZbWbe9w8IhNCVrXFoWQXOS9ZAmlUbi6KBYogPKItV
	 JAIF2QzbvqonJW/8cmOcILm1XZhdtyrX2DQkEhORSO77hL8mD1Gdl/UUxnjGD5pgstxeJ
	 nylMSaexoB9n3vQpLwp6V1lLesPoAOUpj9wTZttGBwltY5zU1El8BkD/Fw5M5txOKRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtCwalws;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4897E606A33D
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4897E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtCwalws
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=E8SGx8RS+JAivYUe68qPly44VXjK1oJE++zTmPfWgpk=;
  b=LtCwalws9cjkrGXGUz6dkNe6PU6llWkkEgot2moKy/Ly4r7f/whcRFOU
   xf+V9fZcPh38JqgFq9YO7YGnXGH1/r9PTdDnCLEC/+hgvMNoqkw2EU6j8
   CCddtrqvgN/hX8ZtpUexMK7E2npo1b3hjlmB/UPW0XDP87zUf4qzu8d4m
   CiV0aO9vPl7Lo6+aa3NEfnS5mpssgpfOEpKkUI5UVrfoQ9d5oxzLyrObP
   br2fnraxAmkmBM1gF4PMckXZdrFMQA/ZLclRbfM3PiJwoGI98QqRrMg1c
   HNJBdcvR0xfcf2ZD4JtI6WIlAzquU/sScvoDjWl5nLLYmSe/mIb914ew7
   w==;
X-CSE-ConnectionGUID: Bla6l7yOQv+y7wsuRpHXnA==
X-CSE-MsgGUID: 4C/2LS5NRF20KRAzQukXmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498702"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498702"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: sydoZBQcRZCaBxABF/1ncA==
X-CSE-MsgGUID: uHiBqMcRTNekPKK+SvNo2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804109"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004w3-2UMK;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [kkdwivedi:xrp-ext 98/110] kernel/bpf/verifier.c:18400
 check_compute_call() warn: missing unwind goto?
Message-ID: <20261205051642.HCSRCjSe-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   173ab3cd17e4ffab067e2efa90f62f90891f1e59
commit: 60aca0e04c8386322abf5c62c54d059dc1ce8fa6 [98/110] bpf: Verify programs against the computation graph of a path
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: m68k-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205051642.HCSRCjSe-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261205051642.HCSRCjSe-lkp@intel.com/

smatch warnings:
kernel/bpf/verifier.c:18400 check_compute_call() warn: missing unwind goto?

vim +18400 kernel/bpf/verifier.c

60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18289  
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18290  /*
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18291   * Check the call of a kfunc against the computation graphs, before the call takes effect, and
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18292   * fill in @cc. A suspension is checked further in check_compute_suspend(), which knows what
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18293   * the frame holds. compute_call_acquired() and compute_call_done() apply the edge.
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18294   */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18295  static int check_compute_call(struct bpf_verifier_env *env, struct bpf_call_arg_meta *meta,
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18296  			      struct compute_call *cc)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18297  {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18298  	const struct btf_param *args = btf_params(meta->func_proto);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18299  	struct bpf_verifier_state *st = env->cur_state;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18300  	struct bpf_reg_state *regs = cur_regs(env), *reg;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18301  	struct bpf_reference_state *ref, *rel;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18302  	const struct bpf_compute_queue *q;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18303  	const char *name = meta->func_name;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18304  	u32 i, slot, at;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18305  	int err;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18306  
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18307  	memset(cc, 0, sizeof(*cc));
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18308  	cc->btf = meta->btf;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18309  	cc->kfunc = meta->func_id;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18310  	cc->path = bpf_compute_of_kfunc(meta->btf, meta->func_id, &cc->kind);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18311  	rel = meta->release_regno ? compute_ref(st, &regs[meta->release_regno]) : NULL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18312  	if (!cc->path) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18313  		if (meta->kfunc_flags & (KF_CORO_ENQ | KF_CORO_DEQ)) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18314  			verbose(env, "kfunc %s is KF_CORO_ENQ or KF_CORO_DEQ, but no computation graph has it as an edge\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18315  				name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18316  			return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18317  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18318  		/* A grant is an ordinary object. The kfunc that releases its type takes it. */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18319  		if (rel && rel->compute.kind != BPF_COMPUTE_REF_GRANT)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18320  			goto bad_release;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18321  		return rel ? check_compute_grant_nests(env, "released") : 0;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18322  	}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18323  	cc->g = bpf_compute_path(cc->path);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18324  	if (verifier_bug_if(!cc->g, env, "kfunc %s of a path that is not registered", name))
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18325  		return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18326  	err = check_compute_flags(env, cc->kind, meta->kfunc_flags, name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18327  	if (err)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18328  		return err;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18329  	/* The edge would be applied a second time when a callback of the kfunc unwinds. */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18330  	if (st->unwound) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18331  		verbose(env, "kfunc %s of a computation graph cannot take a callback\n", name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18332  		return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18333  	}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18334  	if (cc->kind != BPF_COMPUTE_ENQ && meta->coro_frames.suspend_mask) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18335  		verbose(env, "kfunc %s takes a coro_frame to suspend, but it is not a suspension edge\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18336  			name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18337  		return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18338  	}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18339  
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18340  	/* The invocation that the kfunc acts on. */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18341  	for (i = 0, slot = 0; i < btf_type_vlen(meta->func_proto); i++) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18342  		at = slot;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18343  		slot += btf_arg_slots(btf_type_skip_modifiers(meta->btf, args[i].type, NULL));
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18344  		if (!compute_param_is_obj(cc->path, meta->btf, &args[i]))
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18345  			continue;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18346  		reg = at < MAX_BPF_FUNC_REG_ARGS ? &regs[at + 1] : NULL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18347  		ref = reg ? compute_ref(st, reg) : NULL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18348  		if (!ref || ref->compute.kind != BPF_COMPUTE_REF_INVOCATION ||
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18349  		    ref->compute.path != cc->path || !compute_reg_is_obj(cc->path, reg) ||
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18350  		    cc->inv_id) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18351  			verbose(env, "arg#%u of kfunc %s must be the invocation of path %s that the program holds\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18352  				i, name, cc->g->name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18353  			return -EINVAL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18354  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18355  		cc->inv_id = ref->id;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18356  	}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18357  
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18358  	switch (cc->kind) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18359  	case BPF_COMPUTE_OP:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18360  	case BPF_COMPUTE_END:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18361  		ref = compute_ref_by_id(st, cc->inv_id);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18362  		if (verifier_bug_if(!ref, env, "kfunc %s takes no invocation", name))
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18363  			return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18364  		cc->e = bpf_compute_step(cc->path, meta->btf, meta->func_id, ref->compute.node);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18365  		if (!cc->e) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18366  			verbose(env, "kfunc %s cannot be called while the invocation is at node %s of path %s\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18367  				name, bpf_compute_node_name(cc->path, ref->compute.node),
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18368  				cc->g->name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18369  			return -EACCES;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18370  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18371  		/* An end releases the invocation. An operation releases nothing of a graph. */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18372  		if (cc->kind == BPF_COMPUTE_END ? rel != ref : !!rel)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18373  			goto bad_release;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18374  		break;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18375  	case BPF_COMPUTE_ENQ:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18376  		if (rel)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18377  			goto bad_release;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18378  		if (meta->coro_frames.cnt != 1 || !meta->coro_frames.suspend_mask) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18379  			verbose(env, "kfunc %s suspends an invocation, so it must take one coro_frame to suspend\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18380  				name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18381  			return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18382  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18383  		/*
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18384  		 * The caller waits for room in a full queue. The kfunc is KF_SLEEPABLE then,
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18385  		 * so that it is refused where the code cannot sleep.
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18386  		 */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18387  		q = bpf_compute_enq_queue(meta->btf, meta->func_id);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18388  		if (q && q->cap && q->full == BPF_COMPUTE_WAIT &&
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18389  		    !(meta->kfunc_flags & KF_SLEEPABLE)) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18390  			verbose(env, "queue %s makes the caller wait when it is full, so kfunc %s must be KF_SLEEPABLE\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18391  				q->name, name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18392  			return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18393  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18394  		break;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18395  	case BPF_COMPUTE_DEQ:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18396  	case BPF_COMPUTE_DROP:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18397  	case BPF_COMPUTE_GRANT:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18398  		cc->e = bpf_compute_edge_of(cc->path, meta->btf, meta->func_id);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18399  		if (verifier_bug_if(!cc->e, env, "kfunc %s has no edge", name))
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04 @18400  			return -EFAULT;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18401  		if (cc->kind == BPF_COMPUTE_GRANT) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18402  			if (rel)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18403  				goto bad_release;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18404  			err = check_compute_grant_nests(env, "taken");
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18405  			if (err)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18406  				return err;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18407  			break;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18408  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18409  		q = &cc->g->queues[cc->e->queue];
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18410  		if (cc->kind == BPF_COMPUTE_DROP) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18411  			if (!rel || rel->compute.kind != BPF_COMPUTE_REF_HANDLE ||
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18412  			    rel->compute.path != cc->path || rel->compute.queue != cc->e->queue) {
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18413  				verbose(env, "kfunc %s drops a continuation of queue %s, and R%d is not one\n",
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18414  					name, q->name, meta->release_regno);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18415  				return -EINVAL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18416  			}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18417  			break;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18418  		}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18419  		if (rel)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18420  			goto bad_release;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18421  		err = check_compute_resumer(env, cc->path, q);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18422  		err = err ?: check_compute_ordered(env, cc, q);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18423  		if (err)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18424  			return err;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18425  		break;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18426  	}
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18427  	if (!cc->e)
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18428  		return 0;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18429  	/* The context of the edge, and of the resources that the caller handles. */
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18430  	ref = compute_ref_by_id(st, cc->inv_id);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18431  	return check_compute_ctx(env, bpf_compute_edge_ctx(cc->g, bpf_compute_derived(cc->path),
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18432  							   cc->e, ref ? ref->compute.node : 0),
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18433  				 "kfunc", name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18434  
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18435  bad_release:
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18436  	verbose(env, "R%d is %s of path %s, which kfunc %s cannot take\n", meta->release_regno,
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18437  		compute_ref_str(rel), bpf_compute_path(rel->compute.path)->name, name);
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18438  	return -EINVAL;
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18439  }
60aca0e04c83863 Kumar Kartikeya Dwivedi 2026-12-04  18440  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=J16F1QlRNsr64DyVMe/mpnFnZYZBkpon3ZGwj9FVgPIL7+IP1FX4i1y8owoEdrlMC5hl
	 owLsNmlEfJuHYp7yOvbTf5HG7ZtXQDi0vagtdpoyFFJcPRjgqjRXKwwLpXZ05Ov26u6f3
	 MATMlv5DvUga5RKPzHQoPTD/tcj0ksLh6f33/j9gADGD/X99Lo9ixTYH11wYbRHNae0eG
	 MvSr0jUEKLHL9cwzPqE66GsGI0sYEaoI2sqpjuj7aviB+R7sST8Hsgkgu5m9MveN5JLEU
	 LfjGTgUYOJ53WV5O3JPlH/vtzjyCiG/RJ1JkQO2exzo7hVJp2jEkC0M3WpyIw9ioRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ll59LhiNqyOolwLkPFHiRtZPjl5YvS+huR1d8tPxCQw=;
	b=kGhKvVeot+ZANU7ZNyCrAo0k4Ickbdv5HFsyS2qXaAKDSRk4wJy34h7ZmaY5h/gPuJrm
	 opipiXcZ/nDRV0dzMb8zyLgbS0YNtTjKseX4Jzj46yTgb1VY2e3U3zv70SSTnMa+Y/tFI
	 kMIhJsfAr+ivyYMBf8d3z9DvHfpT1VzH5d7ITBidzGE1cXisYVrIdb7C/MAkPHAtmEUSX
	 oTgGkP3vOMjtC+mACIe0csqvZLkzaRAMAaT8cF6MdfeT7utHHgJhf0NR/FYq9ItWpUzbb
	 iN4kGQhAwPWI44vAuMHowF88gEncAwkVPMqHkIWRgA5pI0SMziGM1pQcLE6HFjkKHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+F8kvln;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB76606A32F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB76606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+F8kvln
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=ll59LhiNqyOolwLkPFHiRtZPjl5YvS+huR1d8tPxCQw=;
  b=I+F8kvln8XIqapagaF2KXM1D9Y+/UlK+3bJU7eq7aWc4YUFnVhIdIb/5
   R1ZCwhPEOaN+frayKOsbfBK28l/m3xXPwccwbV4zR7SEe3m/fkfTJ3TRQ
   0/VeXhEVAEYM/cElmhe0IgNOjrip6j1/Bt6+YB3EPpofHZ9FFj0CcF/Bs
   9mlFs7afEAsvWqXZ/u6pa15f7+s6DrE8EYzxeDUdtihT4jpFIUWMRkQ3Y
   JoR/BnZQ0gLWdD6oXrH70lyfANtsNwayInkWb0EYRy1r0rwdZOLDU0JGS
   JG1qOy+TTdzTTlTvdia8GX/jhJL99Lbs9hSfh6JA4l6yQQJNtz4FGZseg
   A==;
X-CSE-ConnectionGUID: /pgAuU9ETVK4CgABGRKkzA==
X-CSE-MsgGUID: pF3glRrLSQupp5HR49bFog==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498697"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498697"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: yvYCtnpHSbedNsmFNoMzMw==
X-CSE-MsgGUID: wjVpn7YxTtSHFserGphODQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804103"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004w0-2HRa;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [kkdwivedi:xrp-ext 93/110]
 kernel/bpf/computation_graph.c:282 compute_check_proto() warn: missing unwind
 goto?
Message-ID: <20261205032516.95qMkSt3-lkp@intel.com>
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
commit: 9b9b5415ac0a4322d7a14a37966cf0d8d4dd7f90 [93/110] bpf: Describe a kernel path as a computation graph
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: m68k-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205032516.95qMkSt3-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261205032516.95qMkSt3-lkp@intel.com/

smatch warnings:
kernel/bpf/computation_graph.c:282 compute_check_proto() warn: missing unwind goto?

vim +282 kernel/bpf/computation_graph.c

9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  242  
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  243  /* Check the prototype of the kfunc of edge @i against the kind of the edge. */
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  244  static int compute_check_proto(struct bpf_computation_graph *g,
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  245  			       struct bpf_computation_graph_info *info, u32 i, u32 func)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  246  {
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  247  	const struct bpf_compute_edge *e = &g->edges[i];
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  248  	const struct btf *btf = info->btf;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  249  	const struct btf_type *proto = compute_func_proto(btf, func);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  250  	u32 arg = 0, objs, handles = 0;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  251  	bool only, offers;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  252  
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  253  	objs = compute_count_args(btf, proto, info->obj.id, &arg);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  254  	if (objs && arg >= MAX_BPF_FUNC_REG_ARGS)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  255  		goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  256  	if (e->kind == BPF_COMPUTE_DROP) {
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  257  		handles = compute_count_args(btf, proto, info->handle[e->queue].id, &arg);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  258  		if (handles && arg >= MAX_BPF_FUNC_REG_ARGS)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  259  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  260  	}
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  261  	/* Can a landing pad call the kfunc? It must take one argument and return nothing. */
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  262  	only = btf_type_vlen(proto) == 1 && btf_type_is_void(btf_type_by_id(btf, proto->type));
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  263  
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  264  	switch (e->kind) {
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  265  	case BPF_COMPUTE_OP:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  266  	case BPF_COMPUTE_END:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  267  		/* The kfunc acts on one invocation. */
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  268  		if (objs != 1)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  269  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  270  		if (e->kind == BPF_COMPUTE_END && only)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  271  			__set_bit(i, info->pad);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  272  		break;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  273  	case BPF_COMPUTE_ENQ:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  274  		/* The invocation is in the frame. The kfunc may take it as an argument too. */
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  275  		if (objs > 1)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  276  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  277  		offers = compute_kfunc_offers(btf, proto);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  278  		if (offers != !!(e->flags & BPF_COMPUTE_E_DECLINES)) {
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  279  			compute_report(NULL, g, "kfunc %s %s a __coro_offer argument, so it %s BPF_COMPUTE_E_DECLINES",
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  280  				       e->kfunc, offers ? "has" : "does not have",
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  281  				       offers ? "needs" : "must not set");
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04 @282  			return -EINVAL;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  283  		}
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  284  		break;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  285  	case BPF_COMPUTE_DEQ:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  286  		if (objs || compute_ptr_struct(btf, proto->type) != info->handle[e->queue].id)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  287  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  288  		break;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  289  	case BPF_COMPUTE_DROP:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  290  		if (objs || handles != 1)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  291  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  292  		if (only)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  293  			__set_bit(i, info->pad);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  294  		break;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  295  	case BPF_COMPUTE_GRANT:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  296  		if (objs)
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  297  			goto bad;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  298  		break;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  299  	}
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  300  	return 0;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  301  bad:
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  302  	compute_report(NULL, g, "the arguments or the return type of kfunc %s do not fit its edge",
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  303  		       e->kfunc);
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  304  	return -EINVAL;
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  305  }
9b9b5415ac0a43 Kumar Kartikeya Dwivedi 2026-12-04  306  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

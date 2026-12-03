Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315413;
	b=t/0xK3Tv8zBJYFgktZBzSI6pDwXgIqBGnC51jAsbsbTcIGy/CbiqIGvnJUyLeLLwn/dg
	 JvLtBz5u55OecVAK1w1AtZMV2EhrBlUCwh9yayxpzJE3Z7WUi5i/PSmjFpwCEuyoxwLDf
	 vAvSHjxGr1dXSC58moQaCClkzCo96MlJU8uet5Q4mfiwJd5R/XjMOR2mKN2nPLLJSx57M
	 Hil/YnMJu9iM6oCeQa4fxsa9tamEdEv/YR9Vl8vnG8Ht757dKo/WDHpX8vVjxbOqo+H0c
	 H0RRMMz7iZqG0gkMUR59JT/wmbjl8ookTpZ+sYDnjyT+dUUUc2x3RlwEj9bYG3+qAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JnEU+Nk0pZTxo1b3xekeQzXo4RR/Y7UCa/uyxLEGb30=;
	b=OrWIREOZYJkRsCUh+SFFCirl+44fUb9/Igr3P8uecnXBtCpgTwhKS4/CDhJP1+h8iv7Y
	 3wLVF51YgWvvIB11etIp5rw8wneJP3wegdAq0UHfln7A0vZhJtAWqh4EGR91U1zaI14KH
	 rACfwYCsvwnGrWJ1VJYZOlpWPoPMOeNZ6vSHLYzMPb8N5km3Z3h5/oKzja4lL4tM+oMHj
	 KyT4p1/ZAuuIJhZs7EQwuE7GHYLcb0cJNUWupYqoF9LiwAib+oLpDuYTefCq5954fqkGX
	 yR1p3dhnISlIq9q1RAx4NURXNntVs+uC1VWshwKoTLsVSGeMwYfMOqLzxUOJynv83rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hXocOLJC;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9503606A333
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9503606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hXocOLJC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315413; x=1827851413;
  h=date:from:to:cc:subject:message-id;
  bh=JnEU+Nk0pZTxo1b3xekeQzXo4RR/Y7UCa/uyxLEGb30=;
  b=hXocOLJCZdzC8PZcF3YMtEL2WRn2AYhFEGPo2IvJOgSrBC7YVmMACRgM
   W3P9L4wqimHb9bLkyzt3/duM21U8hKQ/fk7PYZaOOkA4KapVau7FFIBgO
   BTVCSH4um5mvAoDwvhKa2k13jhVsy/LPnUbfv0Me9MjS5T7qj0a2i6wem
   BkQ2AE4dCE/eXl+NHw+WCKQNVnP04CPvyPC/FuL+QAu5cN6NMvd6F8utP
   OkI9kw/Q4riOE1yaPsWfFtHX5MemJx0GarjbdXaQaSb1yTrfTPbvNCqg6
   KAfVwqgtC0leUtw3B5eaiD2R0iOc8L1CLEwppi9z3vK6oxSJAxVIdsiNI
   Q==;
X-CSE-ConnectionGUID: xmWq1MYgTX+xcuodW9I1gQ==
X-CSE-MsgGUID: LILvG9mCSDy5Vi+rD4rgVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5218934"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5218934"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:30:12 -0800
X-CSE-ConnectionGUID: VZAeXlKJSCCGt+NGo6KxJQ==
X-CSE-MsgGUID: nJbfzMAhRCKMKdGVkqarGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13773960"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 03 Dec 2026 08:30:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9hA-000000003pG-2oeb;
	Thu, 03 Dec 2026 16:30:08 +0000
Date: Thu, 03 Dec 2026 17:29:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 2898/14229] kernel/bpf/flow.c:205:16:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203171831.6G7RzxC2-lkp@intel.com>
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

Hi Alexei,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: a784eb58f12b1a20afa3412d04faa290b79c82c3 [2898/14229] bpf: Enter and leave loops in the main pass, build flow.c
:::::: branch date: 25 hours ago
:::::: commit date: 4 weeks ago
config: nios2-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203171831.6G7RzxC2-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203171831.6G7RzxC2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203171831.6G7RzxC2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/flow.c:205:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:205:16: sparse:   also defined here
   kernel/bpf/flow.c:206:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:206:16: sparse:   also defined here
   kernel/bpf/flow.c:207:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:207:16: sparse:   also defined here
   kernel/bpf/flow.c:208:17: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:208:17: sparse:   also defined here
   kernel/bpf/flow.c:209:18: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:209:18: sparse:   also defined here
   kernel/bpf/flow.c:478:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:478:16: sparse:   also defined here
   kernel/bpf/flow.c:860:17: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:860:17: sparse:   also defined here
   kernel/bpf/flow.c:861:15: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:861:15: sparse:   also defined here
   kernel/bpf/flow.c:1017:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1017:16: sparse:   also defined here
   kernel/bpf/flow.c:1018:15: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1018:15: sparse:   also defined here
   kernel/bpf/flow.c:1020:15: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1020:15: sparse:   also defined here
   kernel/bpf/flow.c:1022:25: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1022:25: sparse:   also defined here
   kernel/bpf/flow.c:1205:16: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1205:16: sparse:   also defined here
   kernel/bpf/flow.c:1212:21: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1212:21: sparse:   also defined here
   kernel/bpf/flow.c:1213:22: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1213:22: sparse:   also defined here
   kernel/bpf/flow.c:1214:23: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1214:23: sparse:   also defined here
   kernel/bpf/flow.c:1215:22: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1215:22: sparse:   also defined here
   kernel/bpf/flow.c:1216:24: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1216:24: sparse:   also defined here
   kernel/bpf/flow.c:1217:23: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1217:23: sparse:   also defined here
   kernel/bpf/flow.c:1218:27: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1218:27: sparse:   also defined here
   kernel/bpf/flow.c:1219:23: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1219:23: sparse:   also defined here
   kernel/bpf/flow.c:1220:17: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1220:17: sparse:   also defined here
   kernel/bpf/flow.c:1374:31: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1374:31: sparse:   also defined here
   kernel/bpf/flow.c:1481:27: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1481:27: sparse:   also defined here
   kernel/bpf/flow.c:1487:13: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1487:13: sparse:   also defined here
   kernel/bpf/flow.c:1507:21: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:1507:21: sparse:   also defined here
   kernel/bpf/flow.c:2432:32: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:2432:32: sparse:   also defined here
   kernel/bpf/flow.c:2758:13: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:2758:13: sparse:   also defined here
   kernel/bpf/flow.c:2823:13: sparse: sparse: Initializer entry defined twice
   kernel/bpf/flow.c:2823:13: sparse:   also defined here

vim +205 kernel/bpf/flow.c

9075b1169d6b9c Alexei Starovoitov 2026-11-07  183  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  184  /*
9075b1169d6b9c Alexei Starovoitov 2026-11-07  185   * The order. Reverse post order is a topological order of the graph without
9075b1169d6b9c Alexei Starovoitov 2026-11-07  186   * back edges, but it may put what follows a loop between the insns of
9075b1169d6b9c Alexei Starovoitov 2026-11-07  187   * the loop. Keep the insns of a loop together, the head first: in the list of
9075b1169d6b9c Alexei Starovoitov 2026-11-07  188   * its parent the loop takes the place of the insn of it that comes first.
9075b1169d6b9c Alexei Starovoitov 2026-11-07  189   *
9075b1169d6b9c Alexei Starovoitov 2026-11-07  190   * Every cycle has a back edge of the depth first search in it and
9075b1169d6b9c Alexei Starovoitov 2026-11-07  191   * bpf_compute_loops() makes the target of such edge a loop head. So every edge
9075b1169d6b9c Alexei Starovoitov 2026-11-07  192   * that goes backwards in the order is in a loop whose head is at or before its
9075b1169d6b9c Alexei Starovoitov 2026-11-07  193   * target, loops that are not reducible included.
9075b1169d6b9c Alexei Starovoitov 2026-11-07  194   */
9075b1169d6b9c Alexei Starovoitov 2026-11-07  195  static int flow_compute_order(struct bpf_verifier_env *env, struct bpf_flow *flow)
9075b1169d6b9c Alexei Starovoitov 2026-11-07  196  {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  197  	struct bpf_insn_aux_data *aux = env->insn_aux_data;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  198  	int len = env->prog->len, i, s, n, h, top, depth;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  199  	int *next, *head, *tail, *stack;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  200  	unsigned long *linked;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  201  	u32 pos = 0;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  202  	int err = -ENOMEM;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  203  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  204  	/* lists of members are indexed by loop head, len is the function */
9075b1169d6b9c Alexei Starovoitov 2026-11-07 @205  	next = kvmalloc_array(len, sizeof(int), GFP_KERNEL_ACCOUNT);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  206  	head = kvmalloc_array(len + 1, sizeof(int), GFP_KERNEL_ACCOUNT);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  207  	tail = kvmalloc_array(len + 1, sizeof(int), GFP_KERNEL_ACCOUNT);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  208  	stack = kvmalloc_array(len + 1, sizeof(int), GFP_KERNEL_ACCOUNT);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  209  	linked = kvcalloc(BITS_TO_LONGS(len), sizeof(long), GFP_KERNEL_ACCOUNT);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  210  	if (!next || !head || !tail || !stack || !linked)
9075b1169d6b9c Alexei Starovoitov 2026-11-07  211  		goto out;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  212  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  213  	for (i = 0; i <= len; i++)
9075b1169d6b9c Alexei Starovoitov 2026-11-07  214  		head[i] = tail[i] = -1;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  215  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  216  	for (s = 0; s < env->subprog_cnt; s++) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  217  		int first = env->subprog_info[s].postorder_start;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  218  		int last = env->subprog_info[s + 1].postorder_start - 1;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  219  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  220  		head[len] = tail[len] = -1;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  221  		for (i = last; i >= first; i--) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  222  			n = env->cfg.insn_postorder[i];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  223  			/* n, then the heads of the loops around it that are not in a list yet */
9075b1169d6b9c Alexei Starovoitov 2026-11-07  224  			depth = 0;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  225  			for (h = n; h >= 0 && !test_bit(h, linked); h = aux[h].loop_header)
9075b1169d6b9c Alexei Starovoitov 2026-11-07  226  				stack[depth++] = h;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  227  			while (depth) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  228  				h = stack[--depth];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  229  				top = aux[h].loop_header >= 0 ? aux[h].loop_header : len;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  230  				__set_bit(h, linked);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  231  				next[h] = -1;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  232  				if (tail[top] < 0)
9075b1169d6b9c Alexei Starovoitov 2026-11-07  233  					head[top] = h;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  234  				else
9075b1169d6b9c Alexei Starovoitov 2026-11-07  235  					next[tail[top]] = h;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  236  				tail[top] = h;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  237  			}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  238  		}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  239  
9075b1169d6b9c Alexei Starovoitov 2026-11-07  240  		depth = 0;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  241  		n = head[len];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  242  		while (n >= 0 || depth) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  243  			if (n < 0) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  244  				n = next[stack[--depth]];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  245  				continue;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  246  			}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  247  			flow->pos[n] = pos++;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  248  			if (aux[n].loop && head[n] >= 0) {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  249  				stack[depth++] = n;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  250  				n = head[n];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  251  			} else {
9075b1169d6b9c Alexei Starovoitov 2026-11-07  252  				n = next[n];
9075b1169d6b9c Alexei Starovoitov 2026-11-07  253  			}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  254  		}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  255  	}
9075b1169d6b9c Alexei Starovoitov 2026-11-07  256  	err = 0;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  257  out:
9075b1169d6b9c Alexei Starovoitov 2026-11-07  258  	kvfree(next);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  259  	kvfree(head);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  260  	kvfree(tail);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  261  	kvfree(stack);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  262  	kvfree(linked);
9075b1169d6b9c Alexei Starovoitov 2026-11-07  263  	return err;
9075b1169d6b9c Alexei Starovoitov 2026-11-07  264  }
9075b1169d6b9c Alexei Starovoitov 2026-11-07  265  

:::::: The code at line 205 was first introduced by commit
:::::: 9075b1169d6b9c7c016c3cef266a54b630d5f7b5 bpf: Order the insns, find what stops a loop and where may_goto can go

:::::: TO: Alexei Starovoitov <ast@kernel.org>
:::::: CC: Alexei Starovoitov <ast@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

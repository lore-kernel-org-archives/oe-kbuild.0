Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=gKdmVvSpGtH2qxXiATiZYdX+rhSA+G5pY6KneEIlfyGXDT8Sj4wFAVzj/hOac3m69DBO
	 xeNFUMmVACvUYkfi1e3e+vs2yYoSpwsE1Z1krIKKZ/Vpk9cuJCw9QRN4XNQCEKsejCUoY
	 l/h4yKo7RyPkf7G4GFfopNYV+CAZh3d7PLkvycHVvJmQHlqjn5iPFDVLHHlEkZN+MT57G
	 ogKrjA1T+dtHzLNtUbH2T1Iprwf5Q6ptTcZp0Vn29lc2g9vr4rGyByZeUvifLDNAQd6AU
	 R6O+jtXBGbpI0ZAObePZrXLKASBV3vLWznNL4WSPIOTfr/Moy3OJcczJVbcZE/YcGZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GKYCIfLDtP0BSZW6rS4RhL/YwyyDGCInR0eM5fkPvpw=;
	b=oKwcPpTslP3DYT9VkPuMwGitm+DMvYMPC2L7628zCTMjgLP/8AM/wMnm0/CJGnEMLdUr
	 Z2DxatvzTp8dKets1lg1ndXyrp6ptW45W4ndaKNdUN1/e5wmwjisLcbL2HqqoE7gBEm8v
	 GL4vcGfqFqT+PPbfQswv/3Sr1ToPDhm/3IlHy3d4nb9EWGBSGwVr1mnh4HMSijF8i6ANU
	 C6VV57adGtDXDE1gYQoAeZdplYuu8Lh17rLJSuMIkoQfklmPG59hnbJ2xvJUS4/MwES+1
	 jU1A5uih5nbWthTuErFngR3aNoAmDqjrHYJ3iTZDTWP3YEFHTOgZb77O8EsDWW5rddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNyCvJOW;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D80606A338
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNyCvJOW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=GKYCIfLDtP0BSZW6rS4RhL/YwyyDGCInR0eM5fkPvpw=;
  b=LNyCvJOWVC63EMt7fdgnRGetdKZeSuUUnCKzlXax3/abHF+5AcbSRTZe
   I+RGaACOb4f/hxqmJt8HGyaW/daNf9Hx07zp76XOwxhy9NpFwGkvSf+Y0
   PCg+bDHkmL8pUHn+4CJErvDwKW+WPDaPiJQTfniI8pdBioVn2LvFwqI9g
   vywrI1Uy1mA0A6WWQth0m56IdadvsJA6Ydtsdqn2BDxBGExhqlvFTF9NS
   D9a7p14YZm9ZXeskJf1Ok61MY44sMm5TgiPKy1M3nsCfrKh2UW06MwzQA
   1k3/2CmjrK5skXuOqI3EutaFOax2v5F/6p22R/xm6DvlRClAOaw5tM6J9
   Q==;
X-CSE-ConnectionGUID: ZP8jVATrSKyPoGFDeUWY4g==
X-CSE-MsgGUID: IK/DxvWHRiW0DHsFlJDcVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455593"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455593"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: nC80CzqHS+ast8o4JICY1g==
X-CSE-MsgGUID: 1eMeWh2bTveus++7KlZyhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693640"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yr-1fnt;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [kkdwivedi:xrp-ext 158/247]
 kernel/bpf/computation_graph.c:967:27-53: opportunity for
 str_on_off(static_key_enabled ( g -> key ))
Message-ID: <20261206055916.t4rQfKzM-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   6676200223cb1ecabf4655e1ce3a3c819cc8b457
commit: 10ab13a663144ea5716ebf194b469b87c8b697f5 [158/247] bpf: Keep a static key for each computation graph
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: sh-randconfig-r2103-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206055916.t4rQfKzM-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206055916.t4rQfKzM-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/computation_graph.c:967:27-53: opportunity for str_on_off(static_key_enabled ( g -> key ))

vim +967 kernel/bpf/computation_graph.c

801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   948  
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   949  static void compute_show(struct seq_file *m, const struct bpf_computation_graph *g)
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   950  {
877389abd182ab Kumar Kartikeya Dwivedi 2026-12-04   951  	static const char * const kinds[] = { "op", "end", "enq", "park", "deq", "drop", "open" };
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   952  	static const char * const drops[] = { "complete", "handback", "abandon" };
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   953  	static const char * const fulls[] = { "decline", "fold", "drop", "wait" };
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   954  	const struct bpf_compute_derived *d = &g->info->d;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   955  	const struct bpf_compute_resource *r;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   956  	const struct bpf_compute_queue *q;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   957  	const struct bpf_compute_entry *n;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   958  	const struct bpf_compute_edge *e;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   959  	char buf[80];
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   960  	u32 i;
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   961  
47b89cc626c98e Kumar Kartikeya Dwivedi 2026-12-05   962  	seq_printf(m, "path %u %s of struct %s", g->info->path, g->name, g->obj);
47b89cc626c98e Kumar Kartikeya Dwivedi 2026-12-05   963  	if (g->capability)
47b89cc626c98e Kumar Kartikeya Dwivedi 2026-12-05   964  		seq_printf(m, " capability=%u", g->capability);
10ab13a663144e Kumar Kartikeya Dwivedi 2026-12-05   965  	seq_printf(m, " progs=%u", bpf_compute_progs[g->info->path - 1]);
10ab13a663144e Kumar Kartikeya Dwivedi 2026-12-05   966  	if (g->key)
10ab13a663144e Kumar Kartikeya Dwivedi 2026-12-05  @967  		seq_printf(m, " key=%s", static_key_enabled(g->key) ? "on" : "off");
47b89cc626c98e Kumar Kartikeya Dwivedi 2026-12-05   968  	seq_puts(m, "\n");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   969  	for (i = 0, r = g->res; i < g->nr_res; i++, r++) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   970  		seq_printf(m, "  resource %s%s ctx=%s keep=", r->name, r->borrowed ? " borrowed" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   971  			   bpf_compute_ctx_str(r->ctx, buf, sizeof(buf)));
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   972  		compute_show_ns(m, r->keep_ns);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   973  		seq_puts(m, "\n");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   974  	}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   975  	for (i = 0; i < g->nr_nodes; i++) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   976  		seq_printf(m, "  node %s%s%s holds=", g->nodes[i],
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   977  			   (d->boundaries & BIT(i)) ? " boundary" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   978  			   (d->prog_nodes & BIT(i)) ? " prog" : "");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   979  		compute_show_res(m, g, d->held[i]);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   980  		seq_puts(m, " lease=");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   981  		compute_show_ns(m, d->lease[i]);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   982  		seq_puts(m, "\n");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   983  	}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   984  	for (i = 0, q = g->queues; i < g->nr_queues; i++, q++) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   985  		seq_printf(m, "  queue %s%s%s ctx=%s", q->name,
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   986  			   (q->flags & BPF_COMPUTE_Q_ORDERED) ? " ordered" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   987  			   (q->flags & BPF_COMPUTE_Q_CUSTOM) ? " custom" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   988  			   bpf_compute_ctx_str(q->ctx, buf, sizeof(buf)));
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   989  		if (!(q->flags & BPF_COMPUTE_Q_CUSTOM))
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   990  			seq_printf(m, " cap=%u full=%s drop=%s", q->cap, fulls[q->full],
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   991  				   drops[q->drop]);
7296fa5ed8a196 Kumar Kartikeya Dwivedi 2026-12-04   992  		if (q->levels)
7296fa5ed8a196 Kumar Kartikeya Dwivedi 2026-12-04   993  			seq_printf(m, " levels=%u", q->levels);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   994  		if (q->type)
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   995  			seq_printf(m, " type=%u", q->type);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   996  		if (q->handle)
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   997  			seq_printf(m, " handle=%s", q->handle);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   998  		seq_puts(m, "\n");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04   999  	}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1000  	for (i = 0, e = g->edges; i < g->nr_edges; i++, e++) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1001  		seq_printf(m, "  %s %s %s -> %s", kinds[e->kind], e->kfunc ?: "-",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1002  			   compute_node(g, e->from), compute_node(g, e->to));
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1003  		if (e->kind >= BPF_COMPUTE_ENQ && e->kind <= BPF_COMPUTE_DROP)
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1004  			seq_printf(m, " queue=%s", g->queues[e->queue].name);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1005  		seq_printf(m, " ctx=%s", bpf_compute_ctx_str(e->ctx, buf, sizeof(buf)));
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1006  		if (e->acq) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1007  			seq_puts(m, " acq=");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1008  			compute_show_res(m, g, e->acq);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1009  		}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1010  		if (e->rel) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1011  			seq_puts(m, " rel=");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1012  			compute_show_res(m, g, e->rel);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1013  		}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1014  		seq_printf(m, "%s%s%s%s\n", (e->flags & BPF_COMPUTE_E_ABANDON) ? " abandon" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1015  			   (e->flags & BPF_COMPUTE_E_BATCHED) ? " batched" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1016  			   (e->flags & BPF_COMPUTE_E_DECLINES) ? " declines" : "",
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1017  			   test_bit(i, g->info->pad) ? " pad" : "");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1018  	}
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1019  	for (i = 0, n = g->entries; i < g->nr_entries; i++, n++)
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1020  		seq_printf(m, "  entry %s.%s at %s ctx=%s\n", n->ops, n->member,
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1021  			   compute_node(g, n->node), bpf_compute_ctx_str(n->ctx, buf, sizeof(buf)));
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1022  	for (i = 0; i < g->nr_spawns; i++) {
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1023  		seq_printf(m, "  spawn %s borrows=", g->spawns[i].child);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1024  		compute_show_res(m, g, g->spawns[i].borrows);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1025  		seq_puts(m, "\n");
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1026  	}
7e3a0d79e66df9 Kumar Kartikeya Dwivedi 2026-12-05  1027  	for (i = 0; i < g->nr_kfuncs; i++)
7e3a0d79e66df9 Kumar Kartikeya Dwivedi 2026-12-05  1028  		seq_printf(m, "  kfunc %s\n", g->kfuncs[i]);
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1029  }
801dbb20199f89 Kumar Kartikeya Dwivedi 2026-12-04  1030  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

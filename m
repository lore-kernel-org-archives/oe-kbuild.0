Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845413;
	b=poCtUj7tTerX22tQOnGxSbGeIhmuYXEpUULrGldo2OzVyoGQb7iq/WCev+lO1P3nCfTi
	 UOLAYCnCT3NiZMgwy0CSIBLD1LRa5/KspyJiTUNlqWQMwj/dttAu1LfKhqX8qwMU1xh5R
	 RPhIHg1QiUJBrKjFb4cFPKFvZnSeX1BPUa5n8qtoi3cckrK4NnkMJfAh8NiF+MbQzLMJE
	 CPkYC/Bv1nWeaK5H4fnJCLyix68GUExhPUKdaZ+sWvdnn9VfPDBN73gtpy4yXz205zr1N
	 DwR6bBI18XvcJCbCKGHZL/W9+sbU0dA/5TY7G/nRJ2PZTg5dRRVXuOBnlW5pLFTxfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5n1aMKh45qSHv3iEMio+DyRq6M4BWIryrU+C7i9PtHQ=;
	b=LPdGPpCwDHgmW5ijQAohCN2qQ0/dOImLAO2I2778NlTc9dLmJd1dXVHFFtMmD8Y5fSje
	 e8w/KAiHf8uAhupCW8AtVIwjsau9i6LEiER2dRjxPYJ9vhkQISFsiMGYPve43XipT2uqU
	 yzOgHEizMSol5m+Er173YHqAECXl8esXkIwvOsN6P+kZXHBvgyLgUVqK9o6K+D9J5ubzJ
	 S/SaRWFrTTxg6Lgx5yPha71FVtkTX4n8MfliPwVRE7QrFO33BzBGpLAW6ddrh1wsqXhAv
	 edtm+jrs3P/ZV6IDHvkfS/Y/K0aS300T6fqLaJwtwZVew32IeGurRdf/m4QF8JccIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c9Hb+Wxu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D1606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 09:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c9Hb+Wxu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797845413; x=1829381413;
  h=date:from:to:cc:subject:message-id;
  bh=5n1aMKh45qSHv3iEMio+DyRq6M4BWIryrU+C7i9PtHQ=;
  b=c9Hb+WxuT/VsNY6pFQwm60loTP2AOsqZoMcEFHzWhh8phDksSGOkwEUh
   Jwwj7e37CK58zpZZe3GFhrOs84qcZAvJR8nwQ49ICcpPuXLzsrHiBje2P
   L806OUB2bzBeI/htT85DAPthCAqHFttlp5ZAPqUM5oBsO8jfKMkCCK1bR
   aC7Cxs/dly+I3DiHgjzMcRWRMvPu5z/vC/ZHIFUNKS9GJhLxfwBwvW1Qn
   aFkmw+dKPtZK3wTajcxfywl+x7Nblx5huS6Omedvv9QEqMpHa5qq1IP2a
   0GL1yxRvVmJ51e7Doj0sbaTtXaquh5VDFQEAl5ORNFGViahIz00eKO5yA
   A==;
X-CSE-ConnectionGUID: ZNnH5mrGQP+vUWAiEwpRRg==
X-CSE-MsgGUID: lJv3/hMjQK+vCGBclYawJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7059275"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7059275"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:30:11 -0800
X-CSE-ConnectionGUID: 8lrgbD76Tjy6UGc1/xxGmg==
X-CSE-MsgGUID: E6qcKFxpROiYj2iIPcR9Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19194899"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 21 Dec 2026 01:30:10 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfZia-000000000Mr-1Veg;
	Mon, 21 Dec 2026 09:30:08 +0000
Date: Mon, 21 Dec 2026 10:29:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: kernel/bpf/diagnostics.c:1942:22-36: opportunity for
 str_plural(log -> first_seq)
Message-ID: <20261221102057.gS71bqxz-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
CC: Eduard Zingerman <eddyz87@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   64d0b2eb8742862beb59c400a33fafcf924f1165
commit: d63284e62b3185cafe40d5fab17245ee60b6cffe bpf: Report Register Type Safety errors
date:   4 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 4 months ago
config: arm64-randconfig-r2109-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221102057.gS71bqxz-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d63284e62b31 ("bpf: Report Register Type Safety errors")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261221102057.gS71bqxz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/diagnostics.c:1942:22-36: opportunity for str_plural(log -> first_seq)
>> kernel/bpf/diagnostics.c:1919:5-28: opportunity for str_true_false(event -> branch . cond_true)

vim +1942 kernel/bpf/diagnostics.c

d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1856  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1857  static void diag_print_history(struct bpf_verifier_env *env,
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1858  			       const struct bpf_diag_history_opts *opts)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1859  {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1860  	const struct bpf_diag_history_event *event;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1861  	struct bpf_diag_history_filter filter = {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1862  		.opts = opts,
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1863  	};
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1864  	struct bpf_diag_log *log;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1865  	struct diag_fmt_mark mark;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1866  	bool first = true;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1867  	int start_idx;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1868  	u32 i, visible_cnt = 0, visible_idx = 0;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1869  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1870  	if (!bpf_diag_enabled(env))
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1871  		return;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1872  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1873  	if (!env->diag)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1874  		return;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1875  	log = &env->diag->log;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1876  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1877  	diag_build_lineage(env, log, &filter);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1878  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1879  	start_idx = diag_history_start_idx(log, &filter);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1880  	for (i = start_idx; i < log->cnt; i++) {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1881  		event = &log->events[log_pos(log, i)];
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1882  		if (diag_history_event_visible(event, &filter))
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1883  			visible_cnt++;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1884  	}
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1885  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1886  	if (!visible_cnt && !log->first_seq && opts->scope == BPF_DIAG_HISTORY_SCOPE_STACK_ARG)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1887  		return;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1888  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1889  	diag_section(env, "Causal path");
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1890  	mark = diag_fmt_save(env);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1891  	for (i = start_idx; i < log->cnt; i++) {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1892  		event = &log->events[log_pos(log, i)];
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1893  		if (!diag_history_event_visible(event, &filter))
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1894  			continue;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1895  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1896  		diag_fmt_restore(env, mark);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1897  		if (visible_cnt > BPF_DIAG_HISTORY_RENDER_MAX &&
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1898  		    visible_idx >= BPF_DIAG_HISTORY_RENDER_MAX / 2 &&
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1899  		    visible_idx < visible_cnt - BPF_DIAG_HISTORY_RENDER_MAX / 2) {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1900  			if (visible_idx++ != BPF_DIAG_HISTORY_RENDER_MAX / 2)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1901  				continue;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1902  			if (!first)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1903  				diag_write(env, "\n");
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1904  			first = false;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1905  			diag_write(env, "  %u intermediate causal-history events omitted\n",
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1906  				   visible_cnt - BPF_DIAG_HISTORY_RENDER_MAX);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1907  			continue;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1908  		}
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1909  		visible_idx++;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1910  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1911  		if (!first)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1912  			diag_write(env, "\n");
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1913  		first = false;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1914  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1915  		switch (event->kind) {
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1916  		case BPF_DIAG_HISTORY_BRANCH:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1917  			bpf_diag_source(env, event->insn_idx, "branch",
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1918  					"took the %s branch of this conditional, goto %s",
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15 @1919  					event->branch.cond_true ? "true" : "false",
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1920  					event->branch.cond_true ? "followed" : "not followed");
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1921  			break;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1922  		case BPF_DIAG_HISTORY_MOD:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1923  			diag_print_mod(env, event);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1924  			break;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1925  		case BPF_DIAG_HISTORY_REF_ACQUIRE:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1926  		case BPF_DIAG_HISTORY_REF_RELEASE:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1927  			diag_print_ref_event(env, event);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1928  			break;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1929  		case BPF_DIAG_HISTORY_CONTEXT:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1930  			diag_print_context_event(env, event);
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1931  			break;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1932  		default:
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1933  			break;
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1934  		}
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1935  	}
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1936  
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1937  	if (!visible_cnt)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1938  		diag_write(env, "  no retained diagnostic events on this path\n");
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1939  	if (log->first_seq)
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1940  		diag_write(env, "  %llu older causal-history event%s not retained because diagnostic "
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15  1941  			   "event storage reached capacity\n",
d63284e62b3185 Kumar Kartikeya Dwivedi 2026-08-15 @1942  			   log->first_seq, log->first_seq == 1 ? "" : "s");

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

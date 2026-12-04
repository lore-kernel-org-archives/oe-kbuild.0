Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350480;
	b=QjKlN9AVNLTum4Du5IgAF2V6joyx060rYyOLYjYznkuMANpfnLxBJSposFft+XugnyWS
	 dm1D6KZx9ymFhBv+glJJfqA9CB1eRZ7RDYEqO5xz45AbbzefiXmgNH5oI1bO8Fg4hmv5e
	 FrF6eEJxbj0ZjH6i8J8fpFFKHo8HSFIXMFVi/rdlkPKAumcdUfV0YFk+b8RhViJC9kgLM
	 0D6Qy0oqePdRbevzdtMc/tv7ATRMlQQyK0vHYMmjcmZOV6nt6LyclST2JlE3UmP+A1Z7q
	 9fH2FdHocCEmGw345XAvUt5UHSHWUhr4fFtA58XS/Gbl8jzYamMUONRidEjZVhiOXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y1EhcGInDJuHO9sA7tkoZ4FfNzKkbUAuFnusFqyfa5c=;
	b=zE+y8ns7iyy0ksq1aqYXaH08EX+EHqlInMlQZeIXcXSLRjv4N6VabnuV9Wkz2dIQyf/N
	 mNX3+oGuqNeVBMhqSNpS0xN6iBjRkW1Rg5QTFEKTeUg1Zzn6qabRzWL67EvfZFzwFfRE7
	 4zILkZc3ah/DhuN+OmlVMrO/7qiGeFbrX2kdH3rqr9Y5+XZYyOzR5cNMiP3Q/i5zPNRoP
	 wMRlgUFPReQbXc0r0AsWTz3V3Yc+y3auol8uoV6+IUy8wxBkEwep+VmmoC5ETziSq5DT2
	 D+ay41G9p6jWl6bqudSA2WXZ63LfDEGpIkAJzJCYpj+xE/A2AIl7crhLphHL8dXExPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYaQBZWd;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3249606A696
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3249606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYaQBZWd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796350478; x=1827886478;
  h=date:from:to:cc:subject:message-id;
  bh=Y1EhcGInDJuHO9sA7tkoZ4FfNzKkbUAuFnusFqyfa5c=;
  b=KYaQBZWdTg5+okTA8BuZnJmPQrSDa5IJg16BTSqcFLXOMPQbTatyutim
   SlCcYeKnCz9cKnZUGVba9p99wDMe74dBy71RCWIQ9F9eZMZ32lO+NUI9L
   qdVn2p8PrZMSVYJYeRN2GIyAkZ2OiZPLnlnTeSM2bsjnHAHzCH3ba15bG
   ZkmmVj5djEKV7OH1SIHGsDBWw07MkMUs9ojI5jL6cFkckwdscZHso2QMc
   Hde+UMf2jPMikWtd1pCRNtW7PMhdeI5Ul0fp/2twON7vuETfJrgKMlvFB
   h3yIS5b/3ET5zngwgFIXHK//B6GximMQj1DXERsNojsmIZmONi4MUlB6d
   A==;
X-CSE-ConnectionGUID: zFRbFKVwSHKaEl6ktkFqkw==
X-CSE-MsgGUID: G5VrnGe/RXyu1g27CBQCQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5344656"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5344656"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:14:38 -0800
X-CSE-ConnectionGUID: Jk1KlyF7SgObUrecrCyi0w==
X-CSE-MsgGUID: 9rFyraQATeOMbMtSQs6oFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15610412"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 18:14:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIok-00000000480-1jNT;
	Fri, 04 Dec 2026 02:14:34 +0000
Date: Fri, 04 Dec 2026 03:14:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 4467/15362]
 drivers/bluetooth/btintel_pcie_debug.c:480:14: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261204031139.4sC8IxD8-lkp@intel.com>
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
TO: Ajaykv <ajay.k.v@intel.com>
CC: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 68e0925f16c028ad1849f4ebce9a8d8a2da5d514 [4467/15362] Bluetooth: btintel_pcie: Add yoyo support for config set TLV
:::::: branch date: 7 hours ago
:::::: commit date: 3 weeks ago
config: loongarch-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204031139.4sC8IxD8-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204031139.4sC8IxD8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204031139.4sC8IxD8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/bluetooth/btintel_pcie_debug.c:480:14: sparse: sparse: Initializer entry defined twice
   drivers/bluetooth/btintel_pcie_debug.c:480:14: sparse:   also defined here
   drivers/bluetooth/btintel_pcie_debug.c:492:21: sparse: sparse: Initializer entry defined twice
   drivers/bluetooth/btintel_pcie_debug.c:492:21: sparse:   also defined here

vim +480 drivers/bluetooth/btintel_pcie_debug.c

19a13d870f040e2 Ajaykv 2026-10-15  427  
68e0925f16c028a Ajaykv 2026-11-11  428  static int btintel_pcie_yoyo_parse_config_set(struct btintel_pcie_yoyo_ctx *ctx,
68e0925f16c028a Ajaykv 2026-11-11  429  					      const struct btintel_pcie_tlv_config_set *tlv,
68e0925f16c028a Ajaykv 2026-11-11  430  					      u32 len)
68e0925f16c028a Ajaykv 2026-11-11  431  {
68e0925f16c028a Ajaykv 2026-11-11  432  	struct btintel_pcie_yoyo_config_set *cs;
68e0925f16c028a Ajaykv 2026-11-11  433  	u32 fixed_size = sizeof(*tlv) - sizeof(struct btintel_pcie_tlv_hdr);
68e0925f16c028a Ajaykv 2026-11-11  434  	u32 pairs_bytes, num_pairs, domain, version, time_point, config_set_type;
68e0925f16c028a Ajaykv 2026-11-11  435  
68e0925f16c028a Ajaykv 2026-11-11  436  	if (len < fixed_size) {
68e0925f16c028a Ajaykv 2026-11-11  437  		BT_WARN("YoYo: config set tlv too short or Invalid");
68e0925f16c028a Ajaykv 2026-11-11  438  		return -EBADMSG;
68e0925f16c028a Ajaykv 2026-11-11  439  	}
68e0925f16c028a Ajaykv 2026-11-11  440  
68e0925f16c028a Ajaykv 2026-11-11  441  	domain = get_unaligned_le32(&tlv->dbg_hdr.domain);
68e0925f16c028a Ajaykv 2026-11-11  442  	version = get_unaligned_le32(&tlv->dbg_hdr.tlv_data_version);
68e0925f16c028a Ajaykv 2026-11-11  443  	if (domain != BTINTEL_PCIE_DOMAIN_BT ||
68e0925f16c028a Ajaykv 2026-11-11  444  	    version != BTINTEL_PCIE_CONFIG_SET_TLV_VERSION) {
68e0925f16c028a Ajaykv 2026-11-11  445  		BT_WARN("YoYo: unsupported domain/version (%u/%u)",
68e0925f16c028a Ajaykv 2026-11-11  446  			domain, version);
68e0925f16c028a Ajaykv 2026-11-11  447  		return 0;
68e0925f16c028a Ajaykv 2026-11-11  448  	}
68e0925f16c028a Ajaykv 2026-11-11  449  
68e0925f16c028a Ajaykv 2026-11-11  450  	time_point = get_unaligned_le32(&tlv->time_point);
68e0925f16c028a Ajaykv 2026-11-11  451  	if (time_point != BTINTEL_PCIE_TP_EARLY) {
68e0925f16c028a Ajaykv 2026-11-11  452  		BT_WARN("YoYo: config set unsupported time_point %u, skipping",
68e0925f16c028a Ajaykv 2026-11-11  453  			time_point);
68e0925f16c028a Ajaykv 2026-11-11  454  		return 0;
68e0925f16c028a Ajaykv 2026-11-11  455  	}
68e0925f16c028a Ajaykv 2026-11-11  456  
68e0925f16c028a Ajaykv 2026-11-11  457  	config_set_type = get_unaligned_le32(&tlv->config_set_type);
68e0925f16c028a Ajaykv 2026-11-11  458  	if (config_set_type != BTINTEL_PCIE_CFGSET_CSR &&
68e0925f16c028a Ajaykv 2026-11-11  459  	    config_set_type != BTINTEL_PCIE_CFGSET_PERIPH_MAC &&
68e0925f16c028a Ajaykv 2026-11-11  460  	    config_set_type != BTINTEL_PCIE_CFGSET_DEVICE_MEM) {
68e0925f16c028a Ajaykv 2026-11-11  461  		BT_WARN("YoYo: config set unsupported config_set_type %u, skipping",
68e0925f16c028a Ajaykv 2026-11-11  462  			config_set_type);
68e0925f16c028a Ajaykv 2026-11-11  463  		return 0;
68e0925f16c028a Ajaykv 2026-11-11  464  	}
68e0925f16c028a Ajaykv 2026-11-11  465  
68e0925f16c028a Ajaykv 2026-11-11  466  	/* Malformed pair data: skip this TLV, keep parsing the rest. */
68e0925f16c028a Ajaykv 2026-11-11  467  	pairs_bytes = len - fixed_size;
68e0925f16c028a Ajaykv 2026-11-11  468  	if (pairs_bytes % sizeof(struct btintel_pcie_addr_value)) {
68e0925f16c028a Ajaykv 2026-11-11  469  		BT_WARN("YoYo: config set has an incomplete addr/value pair, skipping");
68e0925f16c028a Ajaykv 2026-11-11  470  		return 0;
68e0925f16c028a Ajaykv 2026-11-11  471  	}
68e0925f16c028a Ajaykv 2026-11-11  472  
68e0925f16c028a Ajaykv 2026-11-11  473  	num_pairs = pairs_bytes / sizeof(struct btintel_pcie_addr_value);
68e0925f16c028a Ajaykv 2026-11-11  474  
68e0925f16c028a Ajaykv 2026-11-11  475  	if (!num_pairs) {
68e0925f16c028a Ajaykv 2026-11-11  476  		BT_WARN("YoYo: config set with no addr/value pairs, skipping");
68e0925f16c028a Ajaykv 2026-11-11  477  		return 0;
68e0925f16c028a Ajaykv 2026-11-11  478  	}
68e0925f16c028a Ajaykv 2026-11-11  479  
68e0925f16c028a Ajaykv 2026-11-11 @480  	cs = kzalloc(sizeof(*cs), GFP_KERNEL);
68e0925f16c028a Ajaykv 2026-11-11  481  	if (!cs) {
68e0925f16c028a Ajaykv 2026-11-11  482  		BT_WARN("YoYo: failed to allocate config set entry, disabling YoYo");
68e0925f16c028a Ajaykv 2026-11-11  483  		/* -ENOMEM is fatal: load_and_parse() discards the whole configuration */
68e0925f16c028a Ajaykv 2026-11-11  484  		return -ENOMEM;
68e0925f16c028a Ajaykv 2026-11-11  485  	}
68e0925f16c028a Ajaykv 2026-11-11  486  
68e0925f16c028a Ajaykv 2026-11-11  487  	cs->time_point = time_point;
68e0925f16c028a Ajaykv 2026-11-11  488  	cs->config_set_type = config_set_type;
68e0925f16c028a Ajaykv 2026-11-11  489  	cs->addr_offset = get_unaligned_le32(&tlv->addr_offset);
68e0925f16c028a Ajaykv 2026-11-11  490  	cs->num_pairs = num_pairs;
68e0925f16c028a Ajaykv 2026-11-11  491  
68e0925f16c028a Ajaykv 2026-11-11  492  	cs->pairs = kmemdup(tlv->addr_pair, pairs_bytes, GFP_KERNEL);
68e0925f16c028a Ajaykv 2026-11-11  493  	if (!cs->pairs) {
68e0925f16c028a Ajaykv 2026-11-11  494  		kfree(cs);
68e0925f16c028a Ajaykv 2026-11-11  495  		BT_WARN("YoYo: failed to allocate config set pairs, disabling YoYo");
68e0925f16c028a Ajaykv 2026-11-11  496  		return -ENOMEM;
68e0925f16c028a Ajaykv 2026-11-11  497  	}
68e0925f16c028a Ajaykv 2026-11-11  498  
68e0925f16c028a Ajaykv 2026-11-11  499  	BT_DBG("YoYo: config set tp=%u type=%u pairs=%u offset=0x%x",
68e0925f16c028a Ajaykv 2026-11-11  500  	       cs->time_point, cs->config_set_type,
68e0925f16c028a Ajaykv 2026-11-11  501  	       cs->num_pairs, cs->addr_offset);
68e0925f16c028a Ajaykv 2026-11-11  502  
68e0925f16c028a Ajaykv 2026-11-11  503  	list_add_tail(&cs->list, &ctx->config_set_list);
68e0925f16c028a Ajaykv 2026-11-11  504  	return 0;
68e0925f16c028a Ajaykv 2026-11-11  505  }
68e0925f16c028a Ajaykv 2026-11-11  506  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

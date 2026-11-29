Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964302;
	b=OibLFcqc63Mxpe/Sq5oEZQKqxBESrv5N+YmRgs/71RkEQvXx9GODuWiI/kbULL5N+a9c
	 hR6UYf4QetDshZD6xgYId1IxW1KcCzGurLG0qG0ZZ8PrLypK2on7Zi223lHkXjF/SsTAT
	 h2jbdWNavQyUlOJIwZ7nWxIYvFqkQxLCBYDiAAzX42VBEFQopWevhgDA/BFroBJZvEcAe
	 EnFSrJve4uUzy1XB1daFVLKNDss8K2nGjKB+G5ZwcQJaz7ScOkTGKXaKAk+YAWFVGmltB
	 X2QsOJ/Ia6YYIQTAz9ajzhz2gpgiIJuGjxKrB68FlPpfJhy28Qzf8Kl1rGc4ndxk6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964302;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VRMq0Vhj/SJQbW6oAKqHWx1WtQeyKoY9ilwF4mE1VFI=;
	b=N0dXjMF+k2jOiJXRRanhZ3HaDSNaJnYKNKC9AVrWpqmKhbaz0w8lIy2FedWFXhfySSZl
	 5ORIZODHhX/sLilDWQPat6qP7xlovWuzqzUjFCRCWLtmXmL4Ur6/RNyRoNQ1SvX9H6g+d
	 0yqOMnsqIENwfC3QaEtNW/Kl3qFMxv1PgUQ5wf8MBtI65UqEgN8aHz8U36oAIf6t5EmF9
	 QLL/XYvhzlfpy9Rc0pobsQxBaHMVIiDQ/yK/ZCuEDf9psorYTNEWZKJ+HN2EaWHvlZXRk
	 yVXOw/MJWhWiRMZsax34lZfQ5afDbKbMLXvIx3XvabpAQXkLKMwiJ3pPEvYxgehbO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdJj15bh;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E18606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 14:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E18606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdJj15bh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795964301; x=1827500301;
  h=date:from:to:cc:subject:message-id;
  bh=bgZxEERmbNeK4M+/0pa3cKTzpGjDT1JEAYw9DwArekg=;
  b=AdJj15bhm7A+tbGw9tWTD/nuTiggOGC8kcRYO+ieoJiDE8JzkfDzHtIh
   8zCYB7RboCqv69yAk5ckaVuFBVQ25TB/1zcaffAefRseZNDrEb12TNH1p
   qkvQJnN4y6rTddrFvs0cuYPyZ2xTyD6dYXCqr+pO1St1r+VSxhBxvOgb1
   THwiDxtOqwzlot75ozXJ6lm4ttRf2c5GlmzCxXQgtG5pYO/x+0oUDRrjO
   NddthdocB0wcdY9o8gnV/6kAzUtwluAO4wNhFyuhurSkEVvR+6qU1FxzL
   whWPKw4YENgYNJXQpWADkl7ooRxLoWIAfb7sLqp5sI+pTMiavLmQGeTQP
   g==;
X-CSE-ConnectionGUID: 7wMWjqSaT/eC+eAX/g2E2g==
X-CSE-MsgGUID: kg3ODzztQFiRINvEu3e0pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4797198"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4797198"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 06:58:20 -0800
X-CSE-ConnectionGUID: uiFIDg5HRpClTTFcu9m8aA==
X-CSE-MsgGUID: RkBL3+NESWaQFVEtwZUAIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14751897"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Nov 2026 06:58:19 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXgM5-0000000015G-0xE3;
	Sun, 29 Nov 2026 14:58:17 +0000
Date: Sun, 29 Nov 2026 15:58:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 53/250] csky-linux-ld:
 memcontrol.c:undefined reference to `bpf_memcg_high_policy'
Message-ID: <20261129155540.pSvYycc4-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   343877146c4c695d103e5a7daf6c2a759a963c3f
commit: 3e016ddbafeaf29b30351e39c4918de15f176da6 [53/250] memcg_ext: allow BPF to defer memory.high enforcement
:::::: branch date: 2 hours ago
:::::: commit date: 2 days ago
config: csky-randconfig-r2101-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129155540.pSvYycc4-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129155540.pSvYycc4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129155540.pSvYycc4-lkp@intel.com/

Note: the kkdwivedi/reclaim-ext HEAD 343877146c4c695d103e5a7daf6c2a759a963c3f builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   csky-linux-ld: mm/memcontrol.o: in function `try_charge_memcg':
   memcontrol.c:(.text+0xe4fc): undefined reference to `bpf_memcg_high_policy'
>> csky-linux-ld: memcontrol.c:(.text+0xe540): undefined reference to `bpf_memcg_high_policy'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

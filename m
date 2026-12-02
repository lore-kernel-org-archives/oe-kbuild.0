Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243186;
	b=r1CNdw9MqXpKDccmrHwTrC6OHkwDSaS78DlOOulGDrM/cXugDvUSpxDBKD8DHOzAuexg
	 B6fH61HH7cjDsxfE8gu1hHdmKm/ZqEMv1zRU8Mnln6DdSEvljILpuhkcvDtfDOmriAe01
	 p39W9ioD7WCC4udwjsc6ABYGSruFJa3KxZeb1zFSiwrYkGnPCvm894YEhHDTazeyskce9
	 3g++UH5CyRZsWL1EJbGLjDcZZjWICCgttM12dZlTAgXd7WBrJdcXNw4d1ZQMnx3Gqhz8B
	 HtzSoT15pMUpoHcIWGxM7z3Wvjf5oSMlmGiy1A9jQVTgHq+aESfUmgRe6V97jn9TxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qk74k4JCu4ZOFFAjx3s5Sw365LpKrM48teZJwLwRN7o=;
	b=HekR7oEirskW6bo6LNIih0yJa7ih+SO4HvXAg3YmcLUidcwWpWWRGq+6eEqz3B+UrOSw
	 xD8XCRAuAzzBPxjaIK2M0hcm2zTXSdMLuLXq4vq9f7y3AlzOH0oaWOIufl6wVUi3VlWAK
	 yzjOf7JOmH1NIIYZkKCjynUywqQu8sc/vYMpO43/Wbo6Cc1HrgF6dDhu7EWMTVTDjNJY7
	 dCdp7DG6ppwbqw7ugUYExxtqOSwEDuwR6U++C6WIy+695WzNWTsg7FP4Zg3XI2Z9bBLnJ
	 ljuXWXd5UCs0xty84eiKRp8l+g8+ACXZMOExm88nTnFdGdg5PR5bFFMl3OWFqICvLHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RyBByoSI;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC51606A332
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 20:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC51606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RyBByoSI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796243186; x=1827779186;
  h=date:from:to:cc:subject:message-id;
  bh=qk74k4JCu4ZOFFAjx3s5Sw365LpKrM48teZJwLwRN7o=;
  b=RyBByoSI5FrGC67PH+6GgONUf18PEB1L4l/IvsFVj9+YILWJUgfsoy6H
   RjpbkEV0/9/vG2WJrayWBQfv62RFqI8Ynn6kumVn+dU1IMpDJ5dSfFuEI
   mLDRnWqg7dfRo/t3XGQ8KLURuyw+0gfLAJQ5XhTZ+MIVwdGEDzbs+HxEf
   UT3V5WbAcNdGxZcdg1jJaryiLTtkyYRNnQinhpaUPPLEXcWTWz6c0/Gfj
   n6Z9lBHGfF6Q1+l+jm5NtbGfzTiRq6C23n1Ms/eZfldTWSEI20eX9Ov8V
   YqcqGUEbZD1yVdO3zodR2eyV8lKKI/LuHrGZWbfE1ZDT0iZYS//jrMo0j
   A==;
X-CSE-ConnectionGUID: 1JR/KAcRQzq8KN0tmjF2QQ==
X-CSE-MsgGUID: T9y9h1n+Syi1NZgK34yEtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5068499"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5068499"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:26:26 -0800
X-CSE-ConnectionGUID: Wp5NDGLuRZWSLK+xGALDTg==
X-CSE-MsgGUID: BO3bzE4tQO6vtG/VmloiQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13720361"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 12:26:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYquE-000000003C2-1PmI;
	Wed, 02 Dec 2026 20:26:22 +0000
Date: Wed, 02 Dec 2026 21:25:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bpf-next:master 57/113] include/linux/bpf_unwind.h:126:48:
 sparse: error: undefined identifier '__builtin_dwarf_cfa'
Message-ID: <20261202211750.o8GGJwJ1-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/bpf_unwind.h:126:48: sparse: error: undefined identifier '__builtin_dwarf_cfa'"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
CC: Alexei Starovoitov <ast@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
head:   f7d8db28387ba2732c541caae20b5362b7dd5b7c
commit: 70a298bb131647abc1a0b594aa463c94f77674b4 [57/113] bpf: Give the helpers that call a callback an unwind label
:::::: branch date: 23 minutes ago
:::::: commit date: 15 hours ago
config: x86_64-randconfig-r2305-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202211750.o8GGJwJ1-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202211750.o8GGJwJ1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202211750.o8GGJwJ1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/bpf/arraymap.c: note: in included file:
>> include/linux/bpf_unwind.h:126:48: sparse: error: undefined identifier '__builtin_dwarf_cfa'
>> include/linux/bpf_unwind.h:126:32: sparse: error: cast from unknown type
--
   kernel/bpf/hashtab.c: note: in included file:
>> include/linux/bpf_unwind.h:126:48: sparse: error: undefined identifier '__builtin_dwarf_cfa'
>> include/linux/bpf_unwind.h:126:32: sparse: error: cast from unknown type
>> include/linux/bpf_unwind.h:126:32: sparse: error: cast from unknown type

vim +/__builtin_dwarf_cfa +126 include/linux/bpf_unwind.h

b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  115  
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  116  /*
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  117   * Make the function that this is inlined into return to the target of the unwind_goto after its
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  118   * call. The return address is the word below the canonical frame address. Nothing checks that a
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  119   * target was found: after 'unwind_goto +0' the target is the return address itself, because the
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  120   * JIT emits no code for unwind_goto.
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  121   * The store is the last thing before the return, into the frame of the function itself, so a
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  122   * compiler may take it for a dead store. Hence WRITE_ONCE().
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  123   */
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  124  static __always_inline void bpf_unwind_leave(void)
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  125  {
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01 @126  	unsigned long *slot = (unsigned long *)__builtin_dwarf_cfa() - 1;
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  127  
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  128  	WRITE_ONCE(*slot, bpf_unwind_target(*slot));
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  129  }
b75ba6758ed06a Kumar Kartikeya Dwivedi 2026-12-01  130  

:::::: The code at line 126 was first introduced by commit
:::::: b75ba6758ed06a3c9079a352f8738e7f32f50150 bpf: Let a helper call its callback with an unwind label

:::::: TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
:::::: CC: Alexei Starovoitov <ast@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

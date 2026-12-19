Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694410;
	b=t6NkiOfd9Dy9G65r6toeoCAW8X8IjmZomPf02+ZtJVI/SKaofm9NlZ0fadaZs8n1AOVp
	 Y0Kw6nrbfApxNr7YqW/wSNOULqPno2AIJypJo3GBFq01eG8NCSrXjMULWk1T8r6lG7NkV
	 TqMWIgdLr3EvQZZ+vWTJ+fjKmNPOnm95LVz2CHHNteySqPx9hnd36Mz1qNwb4BWhvQNvN
	 VsuYoU5m5VDZP/fbQxC1e7p6neewlVe67m69qyhuXN3/xZAsHPc173ODB232Qus+vFKK3
	 e8bSKxUMR1nW1yxs0PmQqO5l8Ggjl7VLYNL+TUhtL1POu3LCt4a8OY15PZ9T6MWc4DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+GmmbHEpX9leZpMYJQ0LVZAGlfLZyrtpHnwrdkxB+6g=;
	b=myDqhIMPW14CbI4Cf/TDdN/Pyd1cmToH33YdoQvtlptQl8OA4xTB3TbaoZlMmfE4Lq1/
	 1iq8B/znpCKT1rCbaer+yI3v3i843l1ENCC3zKIe3Zf4oz3OhStCIq3UCmaErG74RSDSe
	 Ukoqg2S87D5f61hyCIes6VtlXlJoxuvwo849kZQ8Yjz2PCAkfQFfjN/2Pm48Bz+paI5/G
	 I1+J5nA2CJMdWnRbvDQOyrL4tDFvXY0P5M4+kqv+P5jeBPIEseR3C2qgSDqDqy2Pl1KPH
	 clfdjEZnf1h8W8O/e4wQLwNPZyN6ANC0/x2ke5fObgjOQ7W2/shTILoF8DJEcjHE8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTtyt6lF;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11C7606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 15:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTtyt6lF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797694408; x=1829230408;
  h=date:from:to:cc:subject:message-id;
  bh=+GmmbHEpX9leZpMYJQ0LVZAGlfLZyrtpHnwrdkxB+6g=;
  b=TTtyt6lFGldzBMaCPQuI2/ZoSwtydsWzuEfNggfJpAw/5JHbPzoy01vi
   IUiO49Vlb6l2Yv53EEs+l3SjCwoqLMRcI6RiijmqUTtTp96JgX7+eQU9x
   j3BddAHuGiFBRMoOHxfvymCrlcBnzgNkS4mobie5e9TT0+iA+319ytGCM
   g5V5K+4EwnCZZbFp0QYjyQQonBm4AU1Tp8X8fFMQ39lFn7VHMCNoilchS
   ZleQampAWXsPUAUmRTLMJ/0wrAL6FN8v5M5avSAaL3L8gW9WWthA+oRWE
   IFEU4mmG8m2KVw+0i4V5ea4G6LZJgXtR6CGLMayjD2NBwQGRrSxKm4J9H
   g==;
X-CSE-ConnectionGUID: Tdx7bFa4T9K4iZZ10g+xqQ==
X-CSE-MsgGUID: 8CFbK3ZtRGKxx8IYV02MeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6720999"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6720999"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 07:33:28 -0800
X-CSE-ConnectionGUID: ap07J1aKRIG7xP5LAWNq7g==
X-CSE-MsgGUID: cXuPxb4hS+GnBmVFv9o1GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18300816"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 07:33:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xewR3-000000004zJ-0NmE;
	Sat, 19 Dec 2026 15:33:25 +0000
Date: Sat, 19 Dec 2026 16:32:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 9189/23168]
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.o: warning: objtool:
 gfx_v13_0_ring_emit_fence+0x6c: unreachable instruction
Message-ID: <20261219163109.nWNr3C9Y-lkp@intel.com>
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
:::::: Manual check reason: "loongarch: unreachable instruction"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Frank Min <Frank.Min@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Likun Gao <Likun.Gao@amd.com>
CC: Hawking Zhang <Hawking.Zhang@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
commit: bffef1cc5b3d97e503c87f51759a31249d4a3d1e [9189/23168] drm/amdgpu: Add gfx v13 ip block
:::::: branch date: 23 hours ago
:::::: commit date: 3 weeks ago
config: loongarch-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219163109.nWNr3C9Y-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219163109.nWNr3C9Y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219163109.nWNr3C9Y-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/amd/amdgpu/gfx_v13_0.o: warning: objtool: gfx_v13_0_ring_emit_fence+0x6c: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

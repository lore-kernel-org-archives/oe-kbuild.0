Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961300;
	b=LJgj4/u84lAtncivLL9kBYhssk/5orqkPwJbdFAOV3YRef/1I7/Tr2tOf0VEwQTgb9IH
	 YKwWQP9DASm92huijzE+f9VX0e3hvZMznOrB1hi37sG6V95KHCk6HpP5icaFTYNdYnVsg
	 9S22b9X39ZYxjm1CiUX2W6RDJoGjHNSh4Mrh5yAgX5KMclyFJQVS6IP5AFtzjtUF/AGxg
	 3oD+B67OesY5w8DltSyeudaGAZ3wA5kV/1bIwPUV5fh4P37T97H4PWelHAcajjyiaWDuX
	 saAA9p1TuBGq7Zr3NWCzsklpFLa2wXhw0dsq0iKBs1cEAnuVsPSMCCiQ6GFr2BYCvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KVP310zQLfhPFxXXAQhYxOIaG3XhpEqSjLHb9c0spVs=;
	b=zkeGl7vfTJ532x9raQBQLOPpKcx3MoJryqRc3dMStwmpDYf1iZ2J8d1rcIUxzkQCyemh
	 yWBbNK7PKTRLH/t3JZIUrB1JXdBJGUbr5MBBxm8vIpNT5KCB1aM6ZEuRb40t9Tc/gSBD0
	 z1+upXhOSG8VzIqg4HOpixvtC96Dk/rUVdDFjJpSrEAAOLqIC/3xYvorMMQK+l4Kthb4S
	 cJFaOUnzYShO5jjr3KITOITtvbreuJG2xuVjZC0GJja3RZmJ38gSRN4cNqubLIWNzusuH
	 kXM/woYO82K/MC8D1oO/+/q3G4QV/PnChZA8hnkEiW1HIerVamilevTg9jpBj9o5q9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMVbx3+u;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC38606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 14:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC38606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMVbx3+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795961300; x=1827497300;
  h=date:from:to:cc:subject:message-id;
  bh=MvM9RvU/3oiT9x1xHM+AVmyXmLj22apunKWD+oC3Otk=;
  b=ZMVbx3+u7vHjZI43EbFkL2edGcq3tSCvDWT2KZKJibGM/kt7IwW5yG2p
   kxU1BzPpzq2hTUR0C9bP2UtcDW9LMkJsBHXjsaHtYp12Z2oDzPGt7Wta3
   JhyA9fZEQ5NF9O7UpLEr9lbO/IszX2iZNuCZuSoa7ju15KN94uMn5q7UA
   7qwXMWdBO3kMCQLUIt8PmcckH/dnwk4vye3HVGZTUpYVsDe5rit53gldv
   VEALeB1TaQV1seheZ6XSUFcNnqaA/moj6PK2PRA9k8qBEA3MY2OKIozdA
   SHc/3/iB840IxikoUY3/G0QM3R49Zog5iPJ//y+c13nkVRPzSngxCHInK
   w==;
X-CSE-ConnectionGUID: 5B6daY8RTKanocFjpBnBDQ==
X-CSE-MsgGUID: xz+u9PP3Su2kTvG3vBFWOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4784211"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4784211"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 06:08:20 -0800
X-CSE-ConnectionGUID: EZ11sUnnQIaoTgWGu39ajA==
X-CSE-MsgGUID: PbgW2fUfSpKBv3pydHJi1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12751117"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 29 Nov 2026 06:08:19 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXfZg-00000000150-1xBq;
	Sun, 29 Nov 2026 14:08:16 +0000
Date: Sun, 29 Nov 2026 15:07:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 166/249] memcontrol.c:(.text+0xa1f4):
 relocation truncated to fit: R_NIOS2_CALL26 against `bpf_memcg_high_policy'
Message-ID: <20261129150145.jMhBcwz1-lkp@intel.com>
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
head:   6b721024b59ae84266e5c2b29fd390ba4fa9c362
commit: 3e016ddbafeaf29b30351e39c4918de15f176da6 [166/249] memcg_ext: allow BPF to defer memory.high enforcement
:::::: branch date: 13 hours ago
:::::: commit date: 2 days ago
config: nios2-randconfig-r2110-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129150145.jMhBcwz1-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129150145.jMhBcwz1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129150145.jMhBcwz1-lkp@intel.com/

Note: the kkdwivedi/reclaim-ext HEAD 6b721024b59ae84266e5c2b29fd390ba4fa9c362 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   nios2-linux-ld: mm/memcontrol.o: in function `try_charge_memcg':
   memcontrol.c:(.text+0xa1f4): undefined reference to `bpf_memcg_high_policy'
>> memcontrol.c:(.text+0xa1f4): relocation truncated to fit: R_NIOS2_CALL26 against `bpf_memcg_high_policy'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

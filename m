Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965622;
	b=2zxKj3GHRLoEuFUTji9QcaFh3VUtWb6KfxX0Ea+IgHoxW2B1uOlz7ylS0vXLaNjJMEzT
	 AuH5jREs+ciOZdmQwjmLMaSk8WncB0gKF9HpShEg5jKdsT7ptriqG59QkaKoxfb3KCmLI
	 C0XDG2fJt9UJ6yvQw6WquEUVusIc4FRfwHRuFqEWO0jdlEHrVJqpiDvaZECb/LDBrdZz/
	 IXU1M9VOvGjnwJ/MuC8sB2G41ZracqmtAT0N4gUAVn+ZRkebSOC/cnwihPLk3DwGvLr5P
	 BiSOH88ZW+fiKz8uo8drnvjLG08xJyul2il/PYBNmN11G6K5+Uy1wfkPrNuVZb2dowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fNXewovZYavYYgnCY6XFkbp9zu5ojLC2p1MANOC94v8=;
	b=x+UT6Na5P+E1Xz+J73BE4S7aqjpiqvChj3PYDUz7sQxISS7i5SligxSJoicBFHriDNjn
	 MlO+DVNPhGSCkPhIAq6sFDRYMexE78aavlEsLHJz+PfdBjqw22L5HRWmgBuWGp7Mrjs8a
	 RgjxtqZ1AMpmd9a87j/iJjvk7+bH8z3j1vBx1gbBVOYoq7Gfwh6lRnPeKzudfokghIZYG
	 qufMSt4qPbOOMvea43/AP+e9iYmHkw12mdh5T45N3tfe4PZmitaAfdxpKVDOO0qQ9HMww
	 vprEcrRPzoMnJI4nsKRax6xo0NCzdH9eUvm90drCIz2iMNxqL+922mXRI+GbV7nG+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m11lT91s;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F24606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 15:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F24606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m11lT91s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795965622; x=1827501622;
  h=date:from:to:cc:subject:message-id;
  bh=XfluCkr4NpIUGSCymtUx0GfEDCQA97Smr6L+78q0i6A=;
  b=m11lT91s5mmj3xLwVIM79nnwIDshLpp2i7Tkp6ftVGjkmbX8I5jyQ9FU
   2K2ujVhA7jrQDvZRmqdGbu8jfskMMw+yHrSsKGllhadEGoTiwaMusSO5M
   elaX0gpM3FcSQ9AsFlEu61PqcuDnsLcMm4AEpaEAagMD73CDaIpDUTaqt
   /P/mT+JfwguPe5O5wiMgACf+Nn5Q1DVCtB060n9XfsVNDPFJ5lwP3HagI
   4pP7J6YO6cVKkBSKE9P/VArQPVv65KfOhJC+pLkKKV8mZ1ro34mpyGITn
   DgZRJ5R90elHgV4nwdry+9DiiMu7Uh/nX7lUk1T+V7lwwXPIZG0aAynlE
   w==;
X-CSE-ConnectionGUID: EOfcXnWwRGmFM837c7jkwg==
X-CSE-MsgGUID: tkWVyTKkRQOhXKlIy7/vFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4691688"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4691688"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 07:20:21 -0800
X-CSE-ConnectionGUID: cLMgh70LQmSLFx1FfkJi1g==
X-CSE-MsgGUID: SpILhsCmQEOjbExutvlhaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12783367"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 07:20:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXghN-0000000015a-2KQY;
	Sun, 29 Nov 2026 15:20:17 +0000
Date: Sun, 29 Nov 2026 16:19:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 53/250] memcontrol.c:(.text+0x2f90):
 dangerous relocation: unsupported relocation
Message-ID: <20261129160933.qjk8s4w8-lkp@intel.com>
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
:::::: branch date: 3 hours ago
:::::: commit date: 2 days ago
config: arm-randconfig-2002-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129160933.qjk8s4w8-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 14.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129160933.qjk8s4w8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129160933.qjk8s4w8-lkp@intel.com/

Note: the kkdwivedi/reclaim-ext HEAD 343877146c4c695d103e5a7daf6c2a759a963c3f builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: mm/memcontrol.o: in function `try_charge_memcg':
   memcontrol.c:(.text+0x2f90): undefined reference to `bpf_memcg_high_policy'
   arm-linux-gnueabi-ld: (bpf_memcg_high_policy): Unknown destination type (ARM/Thumb) in mm/memcontrol.o
>> memcontrol.c:(.text+0x2f90): dangerous relocation: unsupported relocation

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938398;
	b=TgntAk2qXJSy90gm+/Hnq5D8JIU0gNlxbXDggdajwf3/33opd1ld1Uvix2PgIxNIJnlE
	 0nijSexWn+QEVosSN1CCI2viFxxbNopTBb71DPbb3z4sPLNYDS89sYCMMQNmzBnZIBuNI
	 59CsA4S7iPZ9MC5dooClym9DxW2NZ/3ZrofDH6z64BIND9gNNaKCOsSgKFbqXHN/M2GgU
	 am93cnmDpgVaTkYG0iUiKa/KXEzgzBIJFpW0kzyADGdtAyqR2LJ5rGn0kdHjgcQ5ijWKU
	 iK3qqIe/CTM4glxUS7yTWMb8mO9zuM0oV+YgrAb6DtObj1PjqwK4O3EQV6i5zsYyF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=06/rAGJ3pa4ky/JmzGwh+fV137twjrvHy6DKJL5KPuI=;
	b=BH7dp1O1F6Ewgj+gTfqJ4qzhBv15Srd16OoatpZELDNxI4958KMCBHXB43SjTqoCIC3e
	 614fD6YEmnPCdY2o0rnU3DdG43D8g90JWmmxByfvtBN3Irfkkrq6UPtEDWw5TtGydtKi+
	 EaejocIo8UEsYOVRW2Xuv32jURMMhEa6P5YIBBTo05/ClqcUbZgc8bCw+Cvf04U0JQb2y
	 8dA64NGcfDNh0zC9UiT7BEkrDbJ+o6mubjy6Tgglq0cV0oCQJKm7L8lQ1lSc2zZz4jiDl
	 Ggw6Mha/EOFoz6JuPZSHWVM72PYh2mrCtLCZ3U65MQ/YHSIYhB04AcPh/JevFkfrLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWRn85hn;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E024606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 11:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E024606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWRn85hn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938398; x=1829474398;
  h=date:from:to:cc:subject:message-id;
  bh=06/rAGJ3pa4ky/JmzGwh+fV137twjrvHy6DKJL5KPuI=;
  b=UWRn85hn9zYamn4R0f6XbKvef7ROyb9xorpFUtbPRNPW5SHWTWho9XKc
   s1LpRqqx/ZNwLb3XXFUAAJvewm7BlcMvWyVe1eFLjveRFofxHmdeie/uY
   fTphKOw5Y5phzNcspw8p3q8zlfl5cB0hfKT79KuyY5nYzmJ4Cwik0UI4l
   XdelwxCE/fQO/97sCrYQeXSWLZgfZIsGhHyTNEF+580TAiQq+tPlYRO0c
   jsEmLFwwg96wp749bwPWHYkxSgWz888rdD56IlD0uEAA1kkcrUjrTBhRo
   K2xUIFC9Av4mwAN8gq11tEc3FLDqMBFOK9Qd27vwq8lSjYI7w+MudehRN
   Q==;
X-CSE-ConnectionGUID: mJhtH2xBQYaTVSYCsjOxTw==
X-CSE-MsgGUID: Cg59hRq9R1mJXGCBWSedqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7067378"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7067378"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:19:58 -0800
X-CSE-ConnectionGUID: JAUCjXWFQXKJR5QKoLBtMQ==
X-CSE-MsgGUID: PBHca7ECSoKWavK35xkEmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18955832"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 22 Dec 2026 03:19:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxuM-000000000nn-3BET;
	Tue, 22 Dec 2026 11:19:54 +0000
Date: Tue, 22 Dec 2026 12:19:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:20: *** missing separator.  Stop.
Message-ID: <20261222121818.ndHmnQYM-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Deepak Gupta <debug@rivosinc.com>
CC: Paul Walmsley <pjw@kernel.org>
CC: Charlie Jenkins <charlie@rivosinc.com>

Hi Deepak,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: d30c1683aaecb93d2ab95685dc4300a33d3cea7a kselftest/riscv: add kselftest for user mode CFI
date:   11 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 11 months ago
config: riscv-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261222/20261222121818.ndHmnQYM-lkp@intel.com/config)
compiler: riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222121818.ndHmnQYM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d30c1683aaec ("kselftest/riscv: add kselftest for user mode CFI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222121818.ndHmnQYM-lkp@intel.com/

All errors (new ones prefixed by >>):

>> Makefile:20: *** missing separator.  Stop.


vim +20 Makefile

87d599fc3955e59 Masahiro Yamada 2022-12-13  17  
121c2a137767df5 Masahiro Yamada 2020-05-11  18  $(if $(filter __%, $(MAKECMDGOALS)), \
121c2a137767df5 Masahiro Yamada 2020-05-11  19  	$(error targets prefixed with '__' are only for internal use))
121c2a137767df5 Masahiro Yamada 2020-05-11 @20  

:::::: The code at line 20 was first introduced by commit
:::::: 121c2a137767df5f9f301795e7d3757d1af04b21 kbuild: error out if targets prefixed with '__' are directly run

:::::: TO: Masahiro Yamada <masahiroy@kernel.org>
:::::: CC: Masahiro Yamada <masahiroy@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

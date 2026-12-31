Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700096;
	b=BN2ptbmnuBB36nQwyHE94E9YdRHz1rqFTJ7SNzXRsmHeK1G4BDObG+aqaoi4DA8yiFEI
	 Uh6vPBXnrC25o/0UxQF9vkyzt8pe1W0foEpQZgEe04QKOu3dEidCk5kFo7SkG4Y9eZn3y
	 /dOaqW8ORl5DY9NBWYrVU94nF7GDoW/udXDXf+JSnZAEkyfEHTe/xjQdHj5bCwJdO1e+f
	 E76CdEeC5Xw1lYdmG1W4ALXZelVdyQE0qJiIdcOL7oFTb94Japivl3CJu4MtCRCbYUphV
	 ewZfSjoluEfJbXQ0pIu7+KKf9nRLDgYt+B58uaGNLANeb7IKXqQYXVzv1VZ8ExtgDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700096;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NU1gLlRutD0WHXeEw6QMgZwTloS0w0qfaYWPtQaHZ3I=;
	b=erPwSg4KTgiRaEthkoeUmn8a/86FY0Afv1ycWUl0JLF1CMQ5ALBygx5jHrnY8dSqCm+v
	 sNXqsSkPw1FQMyPHDbwAvJN+3KpbmC2n+XnvQga6YCbmVuckiDc2/OPHSefdf45zk8BqW
	 wM1NFyhO/oLgIeEAcgqeG3JZrzMRR0pbryFijYvpgnn8Oi6KlKKMWsa7B7nrwJ4nU+Gho
	 YCYD1U5J0fqn3leaFnUdEVxK2QDpqENiO2sy9/xvfQoGaoAA3jRHVZ7jLLfFiL80ebG4u
	 iLqg5bckWdN/hf93X+zLhDfyc6d163jBi4rDZs97mjYYazJiTj13pwqx1PGlk+7b4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Y/6i9QOK";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC25606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 06:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y/6i9QOK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798700096; x=1830236096;
  h=date:from:to:cc:subject:message-id;
  bh=NU1gLlRutD0WHXeEw6QMgZwTloS0w0qfaYWPtQaHZ3I=;
  b=Y/6i9QOKBiSb+oHjHJ4HOgQ7OnGZl4ccGmhXQM9fQsjsNMCxDymuKst3
   1R0Dbu2HazlO4B18x3lbPlU6m4JGPUjLgFxxWteJJxLvrq9UzcgHeWwK3
   y4ZZSbFR/Xxsv37QbRjETno2nyHuGmBuWI/V+AHcmu/V6FQqLs0LCf+DA
   fdwuSQEGvazPbCXmajnE4jfcVbNCDishl3pbqJ7KXyH3uw3XKgbpGSK/m
   PMz4g3aa7kHZewSwcVcCI5uHcyNEuATuo1AfaSIJqHm6oHRKdVD4uQr+p
   5guQHUZwpFQkcs2KIPZDZHOqHUu/EpdjGFZ2YjijSTMyH1XqGR1J6uesa
   Q==;
X-CSE-ConnectionGUID: NjoKLpEUTqOqBfKQ0xeKlA==
X-CSE-MsgGUID: HyIRmApdQtC5UCwV6mirqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7580624"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7580624"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:54:55 -0800
X-CSE-ConnectionGUID: 63+Nw3EhRJiZ5G+qs4ajbw==
X-CSE-MsgGUID: AlRI5iRqTsqs5i8UXclnjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22811029"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 22:54:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjA3o-000000000Jt-0P52;
	Thu, 31 Dec 2026 06:54:52 +0000
Date: Thu, 31 Dec 2026 07:54:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:20: *** missing separator.  Stop.
Message-ID: <20261231075053.LSnVn45a-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: d30c1683aaecb93d2ab95685dc4300a33d3cea7a kselftest/riscv: add kselftest for user mode CFI
date:   11 months ago
:::::: branch date: 30 hours ago
:::::: commit date: 11 months ago
config: riscv-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261231/20261231075053.LSnVn45a-lkp@intel.com/config)
compiler: riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231075053.LSnVn45a-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d30c1683aaec ("kselftest/riscv: add kselftest for user mode CFI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231075053.LSnVn45a-lkp@intel.com/

All errors (new ones prefixed by >>):

>> Makefile:20: *** missing separator.  Stop.


vim +20 Makefile

87d599fc3955e5 Masahiro Yamada 2022-12-13  17  
121c2a137767df Masahiro Yamada 2020-05-11  18  $(if $(filter __%, $(MAKECMDGOALS)), \
121c2a137767df Masahiro Yamada 2020-05-11  19  	$(error targets prefixed with '__' are only for internal use))
121c2a137767df Masahiro Yamada 2020-05-11 @20  

:::::: The code at line 20 was first introduced by commit
:::::: 121c2a137767df5f9f301795e7d3757d1af04b21 kbuild: error out if targets prefixed with '__' are directly run

:::::: TO: Masahiro Yamada <masahiroy@kernel.org>
:::::: CC: Masahiro Yamada <masahiroy@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

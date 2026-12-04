Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345436;
	b=JsjMXOMRlrijx/+Q+AzjERZBQm4lNDu9QnRJlxEOtFVLzaVDiT81OAbDia+MvfRvkb/3
	 czuxUJ0WVaTExMKejtpOcDL3dnkfNGf+IHtSvHhkbIR8NbPXyBo22GLfdYRf8fH6oJZg/
	 RvmslD66BbmirDVBrZjjY9g01md3oFSuLG9LUjDVBm1vA0mL/i0XmLM6Zx4mvvjhEKJ+t
	 YXAyCFqKRlqNpTHSE5bvaS5IpPm0R7VlyEKQ/963smuqaWjkiHQkf5pjt+rpoaUZvL08K
	 633vzjEcHiOQn8/LFGJTtSbCu4G2R16vRtqZm6LkPqkGtUyOGA6hddTwhjaFj80dc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/Fbn34DB91UPVeKmK0/98o0wMZGp3yvRidVSDxzjR4E=;
	b=i0cWwpWRwKPcNP7RnCGqnXsIHH3pr42HA3bOc0kBNCg+O0hkIJ3H+R9YT3Ys4L+sNbBC
	 D7K0Lwplorn6eXVyUs9QC7JoupW4CvNs3IFQqB1MczqNYaKebQWNJoj1/wf3N3kukI2nV
	 K/cTj8MPhVVxPEAnTt3CTLNE4E2nOPIe5M1emWU1fDu0/L5MUzRTHBDuQRcSQYQVpmCMm
	 RSMVKDvsWNNvucQfbb+hy+oQ3owhKCx2osLc3aUb0Y0Fpl+a4yUEwabbzi1ExjGTaPjoZ
	 l6EDVTfpRNPqznUY3r59NSFKIwvW/Awipok58Mbh41Q31NxhAxtXtpMIsvOyJHxZGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9KfgS8q;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E833606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E833606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9KfgS8q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796345436; x=1827881436;
  h=date:from:to:cc:subject:message-id;
  bh=/Fbn34DB91UPVeKmK0/98o0wMZGp3yvRidVSDxzjR4E=;
  b=j9KfgS8qiwuNXpZlut0nPJrxUkJM+Mj0q9WKj2NZRdZag+9g5Xi58QOC
   GmcXrwNZJdMwT7zHnzM+na9wpLfCBv8piIBfXZzr6c65aITiXZWHX8Sd8
   88wdY1Ynbs6u8FtYo/CzxvzaZ5z5J2xNijr20IkjCZPIr1k7VyH4bhMzX
   puUKP0gonDU1BSclBJLqjR4u+kIIAbrPNN/JWSIdchye0VMM3negi4gKn
   rhz66K8pdF9fn5X9k+OFakxJo08MwKVlkX4DPh7A/RyGQ9qOX8PLADLbR
   nY3R9Az74QrwzI+51QTmjp2C+Rn01jNQJaB/s+ddGUeuCkaaYV3kSG3Ds
   A==;
X-CSE-ConnectionGUID: UgwzesqcS9iXVt6t+GIcoQ==
X-CSE-MsgGUID: BinwGyUJTIaMPYPCxRJwVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5318269"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5318269"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:50:35 -0800
X-CSE-ConnectionGUID: crdwr772SPyNsnu0ZvziRQ==
X-CSE-MsgGUID: Pe+6fmuVS6Wtmd0Uc49A6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13734354"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 16:50:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHVQ-00000000466-1G1H;
	Fri, 04 Dec 2026 00:50:32 +0000
Date: Fri, 04 Dec 2026 01:49:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xdp-round 60/158] kernel/bpf/task_park.c:107:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261204014229.pRnBrbQj-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xdp-round
head:   361f52ba3cbe52e09f9c24068695693baef5ba3c
commit: c25aa1620a9d3ac9bc15708fecdf8ddda9f8323b [60/158] bpf: Defer bpf_task_wake() to irq_work when IRQs are disabled
:::::: branch date: 13 hours ago
:::::: commit date: 14 hours ago
config: m68k-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204014229.pRnBrbQj-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204014229.pRnBrbQj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204014229.pRnBrbQj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/task_park.c:107:9: sparse: sparse: Initializer entry defined twice
   kernel/bpf/task_park.c:107:9: sparse:   also defined here

vim +107 kernel/bpf/task_park.c

c25aa1620a9d3ac9 Kumar Kartikeya Dwivedi 2026-10-22  105  
c25aa1620a9d3ac9 Kumar Kartikeya Dwivedi 2026-10-22  106  static DEFINE_PER_CPU(struct irq_work, bpf_task_wake_work) =
c25aa1620a9d3ac9 Kumar Kartikeya Dwivedi 2026-10-22 @107  	IRQ_WORK_INIT_HARD(bpf_task_wake_deferred);
c25aa1620a9d3ac9 Kumar Kartikeya Dwivedi 2026-10-22  108  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

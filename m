Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118537;
	b=rL+WD2DWLBsmdD++RSxXFaS6YMfR2kHCKxqtLJPHLM6hEA2K6q/PkzA3WRVl8WmGK7Gg
	 lpux2vJx8yQZqYXVm60NiHTh3DXbvi7MMiHWTdWzWrYbTfSfY+ZLE31/7sKIYAOJ5SeKX
	 3ATFSNO2nTPK04L5PeVPDDW8W97AqHWYNqm/H+Fy8X+P2Jm5a2AeqvdtSvnEz8uhh2Ui2
	 5Bez5RRCaCCfXaYirx9hAPYOgmxPOWVfN8Xr9ZuXOTRuYMPeAeOYOGMODXi4jRTrNkmTV
	 bXB20FlEx2pkykpLyNCVrgkJ37K/xodyKGG9R2rCi35ICrkRBeoO1IxmEyKCTLy3yVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=JL9Ak9EPsHkfX6RqwInS3OH3/4ooCkyVXwWceMNJUQc=;
	b=XBR8Fo5aZ2rGckMSlpfKKcmC3TMQMDb0jt31TUsVumjXxFBS/vd8vQHgzO9vT64Fx8la
	 JnNzZk8ysRp0arTlksocaCN56OsN4Ub5H5vssrM7/9NVT3JKScxyolttbwi9IoDuAOnyr
	 DwlH180P4iCzw3BkSY9pBsTO5SA5XwsPwMF6jan9voxv5wa1lT5/ZvsOtWOrIKoacD9hs
	 zbCcgvmO6T2Sw64NAgjdyhykLy6nnuq0Y0zt7LgLkas5CaPNL+eWvp/PRq/QTRRDSVbKs
	 wRz1IgT8fxxegRg4vBdsUEJtccLdRK/EndeLltFjM7RfjPtvc37EueI1nDxCG9x5WOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTWwu0DP;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C90606A338
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 09:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C90606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTWwu0DP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796118537; x=1827654537;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=JL9Ak9EPsHkfX6RqwInS3OH3/4ooCkyVXwWceMNJUQc=;
  b=dTWwu0DPB5Wsi47SYgNupaduTni4FLxbqAAnF4QpF8EjAhHi+Vc1R+X4
   Q/g5uOh8UcmLwxxgrWRwWYOyw6Kv6PgxXmLpNqtMEPG2ZfHN49geZ1wT9
   o/PXKGAfXhilVkmCb1MEYkR/Q6Y+1XXfHXN20Ntb1fkTAMiPqgJgpfJQM
   kiBx8bKngC3A7nw2ItNHa7k0wOkN2dVbRCfJtMIz9F8fmpveGWoSO2h7m
   9h+YmMv+SdjAJuaLWCu9OVcajD+fIC+P+66c12zBlzecag0kvGz6uC+vh
   8lbx0KjFxA36zr+Roe/G4AOEEbPj2catOXVCNjzs1nk+ub327JqUIiBQ/
   w==;
X-CSE-ConnectionGUID: NAxjA7UgRgyZ36Pt5GZXQg==
X-CSE-MsgGUID: FISmmEShQuu9t0SMARPsEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4892927"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4892927"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 01:48:56 -0800
X-CSE-ConnectionGUID: 63Jo0/tlQXy8JRB/pbGApg==
X-CSE-MsgGUID: Ds53767bT8a8N1T2vgucuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13422114"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 01 Dec 2026 01:48:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYKTl-000000001cE-1Bw2;
	Tue, 01 Dec 2026 09:48:53 +0000
Date: Tue, 1 Dec 2026 10:48:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261201104616.6fEEutPZ-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261126130004.127155-6-gmonaco@redhat.com>
References: <20261126130004.127155-6-gmonaco@redhat.com>
TO: Gabriele Monaco <gmonaco@redhat.com>
TO: linux-kernel@vger.kernel.org
TO: linux-trace-kernel@vger.kernel.org
TO: bpf@vger.kernel.org
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Gabriele Monaco <gmonaco@redhat.com>
TO: Masami Hiramatsu <mhiramat@kernel.org>
CC: Alexei Starovoitov <alexei.starovoitov@gmail.com>
CC: Nam Cao <namcao@linutronix.de>
CC: Wen Yang <wen.yang@linux.dev>
CC: Tobias Schaffner <tobias.schaffner@siemens.com>
CC: Viktor Malik <vmalik@redhat.com>
CC: Peter Zijlstra <peterz@infradead.org>
CC: John Ogness <john.ogness@linutronix.de>

Hi Gabriele,

kernel test robot noticed the following build errors:

[auto build test ERROR on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Gabriele-Monaco/sched-Add-task-enqueue-dequeue-trace-points/20261126-135947
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261126130004.127155-6-gmonaco%40redhat.com
patch subject: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and BPF kfuncs
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: sparc-randconfig-r2109-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201104616.6fEEutPZ-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201104616.6fEEutPZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201104616.6fEEutPZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o: in function `bpf_rv_event_monitor':
>> rv_bpf.c:(.text+0x80): undefined reference to `__traceiter_event_monitor'
   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o: in function `bpf_rv_error_monitor':
>> rv_bpf.c:(.text+0x180): undefined reference to `__traceiter_error_monitor'
   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x8): undefined reference to `__tracepoint_event_monitor'
   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x14): undefined reference to `__tracepoint_error_monitor'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

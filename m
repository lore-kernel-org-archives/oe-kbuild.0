Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172570;
	b=Ao5KyDp2s4bc4AgxKmwc+qod7btNjiCrRbAl3EoQWo8boPzUB1geobAo04D0u3+fH5Z4
	 8hBlVEfz0q/NaG+UIoNza1R3aTZTxn+KTTfuKitE4WMVG77YVmeu3e6PDzWmF/MDvHOag
	 PS6g/Fs6K4TIV/MymLcNlOTyvYfVBbYe2oDreljXla2oL+ClFceIMgMUYxf9/Ntqw5FlJ
	 3hoJwTUCZfrSwNn+gejzNBtPzInlyQmvQ6YCeuThtMAJlg0w1SRVULcZ9N3jIkCgtsTHA
	 UQ8hwfz1Ku9xSJTHqScALua7h8+8H/k0/Q0V2bfOOQ6f63u5+2mLPjZYTv/NbADkpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172570;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=7yYThNxn85ZThYBYXOfYlkHqKj1XCO7ikeIGC3+GpzI=;
	b=4SvptgW1MLTuEc3YZrroswYjU6/no16quiHhiA5IdBNIrJeTz28fb2fUJ8Uyd295e7zc
	 KA0DmAlOL80XKbpzv0NnWbV2NuhKd23YDW2cqujuvz0+21MMQCHCbd8a+RljghEX0j4wd
	 wanX6qY5uBHBJi7+godqR2YN6Sci4MgVw2pNNOP73hPHkIj7xKcVa1y6qkHU1/me2BtWo
	 Q86BRNoDLKCMxEYZlmct/R11C7Tm+wPqYbxI0ra2jVLaU/dmzqUAMRHr1mCXGa+pYslJq
	 aL27aUBL6DJT/9z7Ysn2O0DY/4CDyGlnsEJNPacisWdVhkYmPgTUogj3iM+5BmU+L3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ctsfE9QS;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891B0606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 00:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ctsfE9QS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796172570; x=1827708570;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=7yYThNxn85ZThYBYXOfYlkHqKj1XCO7ikeIGC3+GpzI=;
  b=ctsfE9QS29vcXznpCWKpKXHcUfQqD8aQSXFgGmfLIdFDnC8JtlWHEBRf
   ealz5LpAOoAHyBd+pE+Pj/KIV/QzpM6ppfwtS5fSMrmpCqwayvkXFYans
   fGDhEsUIE20ddCydbqktY6PELbz0mHSV+K9vHeODgjPtM6IbggE1bl9cg
   sW/5T4tu0DO11mjtCkCQTgF9qT3a+X2RGLNbZKzLGNlslR6WC0M4wP7BF
   K5yBbD+Wg0/9Gky4spO2pl5AtQ6I5Fs5vwpFM1NGh1FecumIxFGisbC14
   yhxHK3T9oMpcIBxjR4YdciB0kf2ZJZd1Fj1eReWWRW8VzWPcmvxI1WPjf
   g==;
X-CSE-ConnectionGUID: o/O94lydR5if+pH8/dilGQ==
X-CSE-MsgGUID: OF99Yz+YQUewkK9qIMHrTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4980813"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4980813"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:49:30 -0800
X-CSE-ConnectionGUID: wVDHYYpTRpiGfswJtQ0Law==
X-CSE-MsgGUID: 5/cZxJVnS1CPtGYwLZrHGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13625861"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 16:49:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYYXG-000000002bS-0Ct9;
	Wed, 02 Dec 2026 00:49:26 +0000
Date: Wed, 2 Dec 2026 01:48:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261202014624.XiO4eGWw-lkp@intel.com>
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
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: openrisc-randconfig-r2310-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202014624.XiO4eGWw-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202014624.XiO4eGWw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202014624.XiO4eGWw-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: kernel/trace/rv/rv_bpf.o: in function `bpf_rv_event_monitor':
   rv_bpf.c:(.text+0x140): undefined reference to `__traceiter_event_monitor'
>> rv_bpf.c:(.text+0x140): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__traceiter_event_monitor'
   or1k-linux-ld: kernel/trace/rv/rv_bpf.o: in function `bpf_rv_error_monitor':
   rv_bpf.c:(.text+0x24c): undefined reference to `__traceiter_error_monitor'
>> rv_bpf.c:(.text+0x24c): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__traceiter_error_monitor'
>> or1k-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x8): undefined reference to `__tracepoint_event_monitor'
>> or1k-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x14): undefined reference to `__tracepoint_error_monitor'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

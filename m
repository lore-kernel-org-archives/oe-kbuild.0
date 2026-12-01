Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126520;
	b=dklKZyjqmVM+FWADExcRUVVDJ8ZsSbwejZ4UG1tLjIXv4wEuZ959K2CGO9ZzH+0wsxdK
	 7MVTMmS29TmdfL4bNbVka/V2KBBJ+p3FTLWCzn7m0cr5nB3p6VvqXtAeQvNjRpHCoL6SU
	 via6J6JZ0f/iFD9bUsZYbDmHXPs4S/PkYIghQmScSsnXIr8MqqK/CgZnjhdm539IExx2q
	 YqE0XuoRKrQSbPjbe1r6jZmnQ7rmkivXYRSf4rtLPG4cXKxLEFmLphWj0c7cFh00Vx5sJ
	 ELqjY8VcKMreGSTaImhXoS44gNYPZ5cz2hLMuJNZRg23be8ddBqPUowLah/UFADTaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=BuTy5c6pBO+bFIJDSlUrhVIGflM/125METjaCQTFZFw=;
	b=b98d2BFPMRiLGdDN3W33G0LIOZ7QamFkRbIQZOv/CcwPh/Tdjzh0wnkV5C498btk6vhP
	 glnGJKUcZHfg+/TtMKoIt+auhn+tpSp9ZLWJyrjliBszOJdVvrOuaMOJE0Blo6jsufKMc
	 QJ+KfM9G37A1FRcUUI5/XYHRecKO+E/WTaDRPz7DJ2hK1U4geLgH+Z7Iovckgd3zyhhrd
	 Gz/o1nFBDAFe6wlMF+TRI42iUUB2xGRk96I18ZTC0je+qxYCFaL6qsnXJPnorN2kVjzt9
	 LGxcDHRvyOjwMHJewnKmAoaByVA1JOHUImcgWJikhFs7eHvqZjZRPCmtQjziZbSCu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KECGcGd4;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55FC606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 12:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KECGcGd4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796126520; x=1827662520;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=BuTy5c6pBO+bFIJDSlUrhVIGflM/125METjaCQTFZFw=;
  b=KECGcGd44rv/r8XEPnDcJKMQW6I6ux4S8aC/P13AZCaup1ax+XtZRbwo
   zNiqPqRMmj/L8OmA+FujpUQ8vuYuAoy3AeJ8S9iIYw0Ok+8rHPUjl0ufO
   QqBAPLWeVI3NkJQ0FPxH6y5Z7RKXQun6asIp4Hu1T4HH6vujLSdxBtlTA
   /cNne/v3WVVy/tQ4FXEr5UFWEllP4mT6chEX/NFA3OL0sng+BinkNhJa5
   E0eCQ8zinW5Rl3k0yHLink9FJ+r0x3PUiNHnkygS12/BiGFNFR2GbJxSA
   KKzKulKgmvKnjVhhApR3iKRrm1ePN/hcWCItAgjyRmePemzWxOgDh/54T
   A==;
X-CSE-ConnectionGUID: 21U8SF7DS9WyvA94tBqAAA==
X-CSE-MsgGUID: jlpiSfIaSkOPh9pbsiICcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5096997"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5096997"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:02:00 -0800
X-CSE-ConnectionGUID: CQd59P1HTVSk8Do+Iv8quA==
X-CSE-MsgGUID: N8/vEOcjRce+FZ8b/tRCIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13167891"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 04:01:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYMYW-000000001de-21c9;
	Tue, 01 Dec 2026 12:01:56 +0000
Date: Tue, 1 Dec 2026 13:01:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261201125603.XQS8t33E-lkp@intel.com>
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
CC: llvm@lists.linux.dev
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
config: arm64-randconfig-2000-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201125603.XQS8t33E-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201125603.XQS8t33E-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201125603.XQS8t33E-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: __traceiter_event_monitor
   >>> referenced by rv_trace.h:324 (kernel/trace/rv/rv_trace.h:324)
   >>>               kernel/trace/rv/rv_bpf.o:(bpf_rv_event_monitor) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: __traceiter_error_monitor
   >>> referenced by rv_trace.h:328 (kernel/trace/rv/rv_trace.h:328)
   >>>               kernel/trace/rv/rv_bpf.o:(bpf_rv_error_monitor) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: __tracepoint_event_monitor
   >>> referenced by rv_bpf.c
   >>>               kernel/trace/rv/rv_bpf.o:(__jump_table+0x8) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: __tracepoint_error_monitor
   >>> referenced by rv_bpf.c
   >>>               kernel/trace/rv/rv_bpf.o:(__jump_table+0x18) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

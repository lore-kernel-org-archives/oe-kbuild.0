Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114820;
	b=t8NtJN4m5rFyL0d9eFOhYYYXSvPHxN6LSOddj8KI+0Y/WY4helyP3gkDx663v9eIgzHd
	 qEMrvlsQXQqWDj+2jOXKvoXcuvCFHrEmzuO1dkQS9O/9rLU0RvTlIfqJp0YkK7eyICbeO
	 W2zUAoJXKEi+x0IF4HzXhce2Ye+Zqe95SPHkb3KmNuHHaY98fwwll2SEVc6AkVI3xvWQx
	 j9aav9lcnwMYer6MKc6wgzBnobMNBUQp1KjgjtmAlyrFKCg8HtMpaunzU2lP5+mKXw/HT
	 2NfbyYUXDT3drRnbTtacwFWuo49xvToWH7mq1nst0dI8xp2SVPONiZ4Ezw6wJFdtyTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Dxh+QS2vdm1HQL+GIm5vfgCST2PZOgwslWEVw183Xp0=;
	b=Xz9/U752HpkKjbxCyZTt4uOgO4uouE+qYcMjV2pD/9oywqZ7KAbX35XHTX+uciyOdXLg
	 bx9/eL5zto0wG7RKJ3tfebu3PE0Lr8p4H+6N/u5EZiRU1hARHRLUZdWHc0lhSJLDDGcOt
	 ZGM2kIR+j0Yv9RRTYjd04CvW44ccZ9Opy1k6Jiz+ARhd/V2ooSfRWreFy9//+0OxW9uKJ
	 j5d+a/Mg2PjmQGGg631YTMrWuMFUVHMlF+ybTZvq+9tIiCORIK+CpmWqo8LfdIWoDTb0U
	 AXCMKsN4rpQxrFuHPvEMV3azcbHXtt9YxFBhHsC37ORT/QF8prh2bLa1RPlQOy+QGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgB2hi2F;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C372606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 08:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C372606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgB2hi2F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796114821; x=1827650821;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Dxh+QS2vdm1HQL+GIm5vfgCST2PZOgwslWEVw183Xp0=;
  b=mgB2hi2FnJiWe0BuSsxJGLrC0n+u8JTT7HKgk6Ni3Oe0q3HkSKLE+Tco
   VnZ6sO0S4HoEA3gVX951oMX/aeK6cQ74K+3qTGK29S6ZzSqAkD8FTMlCj
   D2fgbRYw/1YIY2oAIH2xmO4MTfUpLovlwjPqZtXrOyZvqkjtt1p8WCXYH
   wRGhQ2WvjGk87eHBk0NNO3lyey/CjrPCHHcvpTwvxtU/bjisxtISKDe+g
   IbgGfSsUlEogECfrbCtqd825ozploAehFVjcAn5Enuybh1fAzcogWiK8S
   Z5SQb1yYWJYjxMUntNj3NQW3CIcrUtpiM+q4ydRbZZqOTvW/YwTV6aqxB
   Q==;
X-CSE-ConnectionGUID: DaL7INWyQ+CC0SmderAtug==
X-CSE-MsgGUID: yRBaQhqTRXaU9gRoLZIStQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4943636"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4943636"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:46:58 -0800
X-CSE-ConnectionGUID: TGsTbQ6SRQulQMk2ADpAbA==
X-CSE-MsgGUID: 4AFOIXv0QuKpgdCRdXmGHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4644514"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 00:46:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJVk-000000001bm-31c6;
	Tue, 01 Dec 2026 08:46:52 +0000
Date: Tue, 1 Dec 2026 09:46:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261201093802.iHcEQnfX-lkp@intel.com>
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
config: sparc64-randconfig-2000-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201093802.iHcEQnfX-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201093802.iHcEQnfX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201093802.iHcEQnfX-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_event_monitor':
>> kernel/trace/rv/rv_trace.h:324:(.text+0xec): undefined reference to `__traceiter_event_monitor'
   sparc64-linux-ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_error_monitor':
>> kernel/trace/rv/rv_trace.h:328:(.text+0x1c4): undefined reference to `__traceiter_error_monitor'
>> sparc64-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x8): undefined reference to `__tracepoint_event_monitor'
>> sparc64-linux-ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x14): undefined reference to `__tracepoint_error_monitor'


vim +324 kernel/trace/rv/rv_trace.h

2cccfcaae412db5 Gabriele Monaco 2026-11-26  323  
2cccfcaae412db5 Gabriele Monaco 2026-11-26 @324  DEFINE_EVENT(event_template_monitor, event_monitor,
2cccfcaae412db5 Gabriele Monaco 2026-11-26  325  	TP_PROTO(const char *mon, const int *id, const char *msg),
2cccfcaae412db5 Gabriele Monaco 2026-11-26  326  	TP_ARGS(mon, id, msg));
2cccfcaae412db5 Gabriele Monaco 2026-11-26  327  
2cccfcaae412db5 Gabriele Monaco 2026-11-26 @328  DEFINE_EVENT(event_template_monitor, error_monitor,
2cccfcaae412db5 Gabriele Monaco 2026-11-26  329  	TP_PROTO(const char *mon, const int *id, const char *msg),
2cccfcaae412db5 Gabriele Monaco 2026-11-26  330  	TP_ARGS(mon, id, msg));
2cccfcaae412db5 Gabriele Monaco 2026-11-26  331  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

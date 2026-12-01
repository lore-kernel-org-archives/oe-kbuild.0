Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124661;
	b=vd9H5i3ZEFOTSNaUR0IiF4KYv+3vb+LHLMX997mIExHyMgRAu4CdTUe5SqkvZw7VspEw
	 S3XU/RpMiTXSPC4/uD2BimroJtdo3ob3E8E5Vj5Sz0cyBkLXY68zOy0icQirWvPZDN0mr
	 6tLkTyD/I4P+mpFBLg1vip4+ZAkDgz9i8jEUkgyST+2LSnsoL8Pit7h6sNlPLjP5TkMbB
	 Dxpzwph1FZKr67skUjZxNTYLt4QPS5y1o+1IqSYhfnmwSeI6W5grSja3qPNXo9KIyIQiv
	 hmYZdxZaPrhKW9PNPTFn+Bw1jjIOpWDfRwjxNmn5chew8sfHWCSwi17BRcaAkAIeJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124661;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=utdZi6V9aakvw5LhEJTFa77mGGu3qj0mbaSTq2PCjw4=;
	b=o+QBJoBGtyOFpLIc65NXZiena26JTxN0BAsLUclaVumsIOWrrnMsTreeRKLb63I9cvj+
	 ZnoTUujQFVzDDOhyHKmnHcIMKUn2ZoRc6wWuV75fsKjbmF2RAfvDdM0+nhwdZoW+K5TMe
	 p5k62xpo7peG5a5G3EP35oaepoNinjxBnKYk8VbscEt4vvi2zzNm8JCTkVzdOfIst8O0T
	 srpmeOLa8oLna2CWvs/DOBSF/wu/DuLnw4F3lnrmnt3FIEOSOCsEkrU/6aCaVjHSsQSol
	 w5YPuhSvbC1YdOm96qtH3Q3JoDgBQSlwjfwI62TVk2wWRgUx+V675lexLe0b3qwut3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RtsoWUsD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF79606A320
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 11:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RtsoWUsD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796124662; x=1827660662;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=utdZi6V9aakvw5LhEJTFa77mGGu3qj0mbaSTq2PCjw4=;
  b=RtsoWUsDvfKZVXmoU2ZMAV/e8hzoc/nVDFfyl7DgidYhCtBO4Nwl958z
   5XS1xFp12YoUWNpX9JKCxwW3mOKsSmKnqAnz6Yx9SRWNIB8E8EPl9+Mnc
   rXf+L4NI5Io5hAgHEIR34vNKP6gcgmAjQnDbvv4Em2MG4siZujiskOqYM
   PcBNFGPCKQjX6lR4KIxhT7E4MOSTwILVs4sltuwEBx7qMXp82KjOIZoUU
   YuS24rNITFXPkpFu9RsFYk1T4t4PkOUBkhqFzgGqeEq2vd2TKojla8PJE
   gSliZZeQUY1xQdBZH3rMBGA4+zvF8BNscaUimtUd102xYsukhvO1NyMqh
   g==;
X-CSE-ConnectionGUID: qkSfwZPwTv6dpebiIbnm6g==
X-CSE-MsgGUID: Jnaeq3HURq+lTL+FQAXnQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5093431"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5093431"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:30:59 -0800
X-CSE-ConnectionGUID: n1fjH9J9Saicllq7Wtb5Ww==
X-CSE-MsgGUID: 0y8cM66bSnusilhtAzmCgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14947398"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 03:30:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYM4V-000000001dW-2TTV;
	Tue, 01 Dec 2026 11:30:55 +0000
Date: Tue, 1 Dec 2026 12:30:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261201122207.l1s5KQ1A-lkp@intel.com>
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
config: x86_64-randconfig-2302-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201122207.l1s5KQ1A-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201122207.l1s5KQ1A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201122207.l1s5KQ1A-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: kernel/trace/rv/rv_bpf.o: in function `arch_atomic_read':
>> arch/x86/include/asm/atomic.h:23:(.text+0x157): undefined reference to `__tracepoint_event_monitor'
>> ld: arch/x86/include/asm/atomic.h:23:(.text+0x176): undefined reference to `__tracepoint_event_monitor'
   ld: arch/x86/include/asm/atomic.h:23:(.text+0x181): undefined reference to `__tracepoint_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_event_monitor':
   kernel/trace/rv/rv_trace.h:324:(.text+0x198): undefined reference to `__tracepoint_event_monitor'
   ld: kernel/trace/rv/rv_trace.h:324:(.text+0x1ad): undefined reference to `__tracepoint_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o:kernel/trace/rv/rv_trace.h:324: more undefined references to `__tracepoint_event_monitor' follow
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_event_monitor':
>> kernel/trace/rv/rv_trace.h:324:(.text+0x1ef): undefined reference to `__SCT__tp_func_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o: in function `arch_atomic_read':
>> arch/x86/include/asm/atomic.h:23:(.text+0x27a): undefined reference to `__tracepoint_error_monitor'
>> ld: arch/x86/include/asm/atomic.h:23:(.text+0x299): undefined reference to `__tracepoint_error_monitor'
   ld: arch/x86/include/asm/atomic.h:23:(.text+0x2a4): undefined reference to `__tracepoint_error_monitor'
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_error_monitor':
   kernel/trace/rv/rv_trace.h:328:(.text+0x2bb): undefined reference to `__tracepoint_error_monitor'
   ld: kernel/trace/rv/rv_trace.h:328:(.text+0x2d0): undefined reference to `__tracepoint_error_monitor'
   ld: kernel/trace/rv/rv_bpf.o:kernel/trace/rv/rv_trace.h:328: more undefined references to `__tracepoint_error_monitor' follow
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_error_monitor':
>> kernel/trace/rv/rv_trace.h:328:(.text+0x312): undefined reference to `__SCT__tp_func_error_monitor'
   ld: kernel/trace/rv/rv_bpf.o:(.static_call_sites+0x4): undefined reference to `__SCK__tp_func_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o:(.static_call_sites+0xc): undefined reference to `__SCK__tp_func_error_monitor'


vim +23 arch/x86/include/asm/atomic.h

5abbbbf0b0cd4a Brian Gerst    2010-01-07  11  
5abbbbf0b0cd4a Brian Gerst    2010-01-07  12  /*
5abbbbf0b0cd4a Brian Gerst    2010-01-07  13   * Atomic operations that C can't guarantee us.  Useful for
5abbbbf0b0cd4a Brian Gerst    2010-01-07  14   * resource counting etc..
5abbbbf0b0cd4a Brian Gerst    2010-01-07  15   */
5abbbbf0b0cd4a Brian Gerst    2010-01-07  16  
8bf705d130396e Dmitry Vyukov  2018-01-29  17  static __always_inline int arch_atomic_read(const atomic_t *v)
5abbbbf0b0cd4a Brian Gerst    2010-01-07  18  {
ac605bee0bfab4 Dmitry Vyukov  2018-01-29  19  	/*
ac605bee0bfab4 Dmitry Vyukov  2018-01-29  20  	 * Note for KASAN: we deliberately don't use READ_ONCE_NOCHECK() here,
ac605bee0bfab4 Dmitry Vyukov  2018-01-29  21  	 * it's non-inlined function that increases binary size and stack usage.
ac605bee0bfab4 Dmitry Vyukov  2018-01-29  22  	 */
37f8173dd84936 Peter Zijlstra 2020-01-24 @23  	return __READ_ONCE((v)->counter);
5abbbbf0b0cd4a Brian Gerst    2010-01-07  24  }
5abbbbf0b0cd4a Brian Gerst    2010-01-07  25  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

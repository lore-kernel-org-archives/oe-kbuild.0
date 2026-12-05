Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=H0d4uTFJ9ZXwVxp6IDFuizryZ2qgFTX50H4iPggwRQGHzQFrrG8rSMrA8qZi5vpN66Lh
	 hxi3C1AhHnT2IJ6fmCdBzF8/Af9weLIRCGC7h7VjG8kHhIoMgZ/xLr71roc49xYFOm3lu
	 qmAHhDDrxZbUgVlkhg6Sat5omhuPo3GdmbkzFKOp49COatBq/HZ/c0FIxGsDEK5dfRSw+
	 ZXV7kiJ6glxvZywKYTcKXExQFmijHFAjua4UAxR+aJ7Rt83ZZs3C29aDCm/fB94yQYbfn
	 oh6vXJQQq9yjJEhWuih276M7rrLXHWbVxwqDNNiD1h4g3UfQZqpz0Hxj7Ff2FR8JOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=wyE+6Myw4Eh/ArWWjoEm9OjNLAW8I77631SP7hEiaPw=;
	b=HV7dMHojqU9zIBQvGVXOAHcKBPsufZUZHXFGASLLo53lsfCKmAvW7qSugDgh1RIoR5nY
	 sEHDTeHQg+Ur3dbQpbhjmWC2OjCLydd0hVm9BFvSavPs72NhyFbF2mL81afVNaRZhyfKh
	 UJrHOLIGsMML+8qCSGyOSaI+fQelkNNBcE6NMCYig+HhepeyiIflvwIULCL2fM63x6RaV
	 TodyoxFdggjLJ6BiwGH4tcSoNR52yRkNlHqTXhuW2wV7oCSNS1Zihw0Zt248n8U1qYuaV
	 U38q29xOGh4e0jF0qbiUhpoJuAV3JVLrVFgvCPdxP6C7Zhr0HI7moYgy4zVV/eL/xPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y8oKe5qX;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DAF606A33C
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DAF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y8oKe5qX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wyE+6Myw4Eh/ArWWjoEm9OjNLAW8I77631SP7hEiaPw=;
  b=Y8oKe5qXIz8drmVeUkuJQymwuxiLkqD/MQDbPqL3F7KnTZ24tFqT0OTL
   TF/IwO/jSkVGZ2/zwbuYdkS6RbwgfO4FeeeA96jEFb+3LmTcinL1olM4U
   wet0RctzKranUm//MslvUjUtI/GTuLmwemnO6HXEYCMo5EEJVYfdjXaCv
   8xPLjGC5MQC3iAo6ARaKpA+7cFYTb23rGAmFGJCckGX+8c+ze7HolBeOp
   v4i22sGSgiVyiMBuFle7uHS/v/pSF0go2kZXJC4KiF4iK0vby2ezxNvNa
   LY5umI67GkumSLlnRCVHYIFiuG03F4XEWN0lhU9jlAJBIuxsUQUKGTOLm
   A==;
X-CSE-ConnectionGUID: rMEuo631R8WDcveFrq25ZQ==
X-CSE-MsgGUID: oFMoPcqTQF2HniEay3I1Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442057"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442057"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: kO4ubp1lSZmCdXY9b1ktzw==
X-CSE-MsgGUID: y80NSLhOQ/qojocAWi1R3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292209"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m26-0LTX;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:19 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
Message-ID: <20261205035845.BGvjUosK-lkp@intel.com>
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
In-Reply-To: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
References: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
TO: Viktor Malik <vmalik@redhat.com>
TO: bpf@vger.kernel.org
CC: Alexei Starovoitov <ast@kernel.org>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: Andrii Nakryiko <andrii@kernel.org>
CC: Eduard Zingerman <eddyz87@gmail.com>
CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>
CC: Martin KaFai Lau <martin.lau@linux.dev>
CC: Song Liu <song@kernel.org>
CC: Yonghong Song <yonghong.song@linux.dev>
CC: Jiri Olsa <jolsa@kernel.org>
CC: Emil Tsalapatis <emil@etsalapatis.com>
CC: Ihor Solodrai <ihor.solodrai@linux.dev>
CC: John Fastabend <john.fastabend@gmail.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Borislav Petkov <bp@alien8.de>
CC: Peter Zijlstra <peterz@infradead.org>
CC: Josh Poimboeuf <jpoimboe@kernel.org>
CC: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
CC: Ingo Molnar <mingo@redhat.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>
CC: x86@kernel.org
CC: "H. Peter Anvin" <hpa@zytor.com>
CC: Valentin Schneider <vschneid@redhat.com>
CC: Tomas Glozar <tglozar@redhat.com>
CC: Viktor Malik <vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]
[also build test ERROR on linux-review/Xu-Kuohai/bpf-Invalidate-freed-prog-pack-memory-without-holding-pack_mutex/20261203-140921 next-20261203]
[cannot apply to bpf/master tip/x86/core linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-CPUs-that-have-executed-a-BPF-program/20261204-144401
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF program
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: mips-ath25_defconfig (https://download.01.org/0day-ci/archive/20261205/20261205035845.BGvjUosK-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205035845.BGvjUosK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205035845.BGvjUosK-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: bpf_pred_flush_enabled
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced by flow_dissector.c
   >>>               net/core/flow_dissector.o:(bpf_flow_dissect) in archive vmlinux.a
   >>> referenced 13 more times
--
>> ld.lld: error: undefined symbol: bpf_prog_ran
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced 23 more times

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

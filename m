Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108719;
	b=LnzQCcOwR9FAPQju8nlERr/sI0h1qyWDJS6GO1i6cOV6IIxrh/Jf/JRmA+bg8pRVHuvh
	 SyhPsULVRca8tO2cHsbXZaifKbVNvHl0G8BOsc0zjLIRHZ5osivjIiJwLlVB+amWRpOTW
	 hkad5OjLSWnybd8r7Z+HVQ9MFEE9e5giWogsnCWm2y/Ygcvh1FHFoisLlW8JSv7ILZi5z
	 FMe2fcp8E4cC5pmxCLXZ9AA1tsbZLCWPvrPaAaS5mzkUGfC7XpUn2eT2TPjcsRb0u05dl
	 hYR1kFGPMjoZKR/EAGR+C7daeVHskj3ws9oqA1T1ja2SGOOiOjFEoH5EvW9gmn01s6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=C5++4dd6v3xPh6sMczXlyz+IRXpfOpPi5T4Xz2dLXgA=;
	b=yLS4tShWXeU15altMfZcHtDXYvTOyr3AII1he6CAzt3GXoI4WsHxlDSoRIgCH0qAz97a
	 dC3+M+lvPbXY5YfZrBxbEdTiYPM7mKcXQS+KUyQFwHWpzrIFoxg5cptQ+rNQ80stH+iSX
	 rkvZCrJn+OE2IN0Tb9fo2CDeXFbtl1wuyuz+4KUjaJywxcFTZZYgtfaSRnuY1ZY8sIb4v
	 HlQ4tZ2jZzfQUBk0IFAt7FncnDUkqli2TnMukloHzHDSbf072EZ8il8Y4/BE76VBUEJWF
	 MiQgJtAfhkxpZ6clJoPsHxhF7JHbVy6cHrbbgE4zjYUCovFnKFn3ndG1kr27UXFN7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGeQ4EFo;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDEF606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 20:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGeQ4EFo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797108719; x=1828644719;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=C5++4dd6v3xPh6sMczXlyz+IRXpfOpPi5T4Xz2dLXgA=;
  b=iGeQ4EFoWUaqNXEyjXzl0Q1LA0+j/UQyxjjjaTs3Cl/ts/IHbdb55fm2
   HAh21bBfeDWIjZV8dzGd55pOU9DdRYZkQWJedponLCB0otDdTVnfRdT1E
   EqMk1VLH3itfZxxyD4AuEwbaKGnpORHtRyirImq/REedT8jDzj0SkRe9n
   Q6MARrTrkPJ/BuEWFCqkLkcHd6Ch7bZH7dfAolYrY4bVYNklKBOIgH4aI
   ZJ0Jw5LP7e6PVQyDdfGdY+yUWHQmDmAmT/2Hj4KirHPKu/prdEaO8S5CM
   jNaSNaMc5jlcXifwSC34K6Ja6uiUld2GyTlYs2hUmOXrQJ1IHH55BG8pL
   Q==;
X-CSE-ConnectionGUID: TtAA2tYlSA+znJt553w+9Q==
X-CSE-MsgGUID: 3V6eltVXR0qaaPS6DyfZxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6169294"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6169294"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 12:51:58 -0800
X-CSE-ConnectionGUID: 3PCXOydQRN2U6feF8MOLfg==
X-CSE-MsgGUID: ZMsNKvotTMGXx6XMr2cDrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16092712"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 12 Dec 2026 12:51:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcU4Q-00000000DeN-3YQg;
	Sat, 12 Dec 2026 20:51:54 +0000
Date: Sun, 13 Dec 2026 04:51:45 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <20261213044350.BiqY1SwX-lkp@intel.com>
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
In-Reply-To: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
References: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
TO: Viktor Malik <vmalik@redhat.com>
TO: bpf@vger.kernel.org
CC: Alexei Starovoitov <ast@kernel.org>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: John Fastabend <john.fastabend@gmail.com>
CC: Andrii Nakryiko <andrii@kernel.org>
CC: Eduard Zingerman <eddyz87@gmail.com>
CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>
CC: Martin KaFai Lau <martin.lau@linux.dev>
CC: Song Liu <song@kernel.org>
CC: Yonghong Song <yonghong.song@linux.dev>
CC: Jiri Olsa <jolsa@kernel.org>
CC: Emil Tsalapatis <emil@etsalapatis.com>
CC: Ihor Solodrai <ihor.solodrai@linux.dev>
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
CC: "Anna-Maria Behnsen" <anna-maria@linutronix.de>
CC: Frederic Weisbecker <frederic@kernel.org>
CC: Viktor Malik <vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-unprivileged-classic-BPF-programs/20261211-154253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
:::::: branch date: 30 hours ago
:::::: commit date: 30 hours ago
config: i386-defconfig (https://download.01.org/0day-ci/archive/20261213/20261213044350.BiqY1SwX-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213044350.BiqY1SwX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213044350.BiqY1SwX-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: bpf_flush_pred_local
   >>> referenced by bpf_filter.c
   >>>               io_uring/bpf_filter.o:(__io_uring_run_bpf_filters) in archive vmlinux.a
   >>> referenced by inet6_hashtables.c
   >>>               net/ipv6/inet6_hashtables.o:(inet6_lookup_run_sk_lookup) in archive vmlinux.a
   >>> referenced by inet_hashtables.c
   >>>               net/ipv4/inet_hashtables.o:(inet_lookup_run_sk_lookup) in archive vmlinux.a
   >>> referenced 11 more times

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

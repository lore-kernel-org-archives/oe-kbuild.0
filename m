Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089659;
	b=Wn14el2z1KXA3Yy1wgiMpnjG6nhAoqYcFZyb1T8UIssSLjvLoEi7tzuevVuwW6cyc7I9
	 txKnrtM0AQuV0Tyj16bNgbaIA43eYzfsvx6dEEigenk33y5AUevXUqqsafdGyzzhK0ogB
	 d99/Ep0rpKomJMUe22pBk3tagXKHatNo4dPMRocPAvJ+XW2Qt1juFeyO1hB8xUFg7sixg
	 fmpEH5vqPI5QqiR3pT3IkzowyORyD2KsDjfF20OfXqtgyW0lVL8AeB1QTZjDA7LGeTrSd
	 /5drb5izWxMIJqNH+PJ2pplLTuj0rpW/f+079uFHj2HSCMmqKmYGN5QH81kz9ArVDyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089659;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=kfYy1H+bXESOQ7RU0PGYpYOn+fYIBeJRfm4NcGGTpmI=;
	b=oay4GLmpjjVq8oYUYemQTI4n1TazDnSFsRfbhEDgcvg4fBXJyVZi9q1ALl4q77laqtGc
	 xMMj1g+naM80VklOZDVZU2bz/MKC2iMLXQVz57ChxlpTp8NM/ZTDYUksjSMKLpgLe0tws
	 1EegWMJRgrvk66Jm9XZEiUAVIYm1M7cFu/3HLSLl1e1Tz+gQzos1iCiY1AUjdIVOfmQWb
	 cuABgbXe5aoX7I21crLnzvxJ3ATbRFkPooEtNPbg86B5HG82fseFGthFPy6Vm6UH4m2c+
	 o2MI5EHDIGEODeD9aV8JLnU3OH3m7BRPIknTeiN1XMLW59rmhTrUbfvgEasAKZG5BBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dx1kDyBL;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C519606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 15:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C519606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dx1kDyBL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797089658; x=1828625658;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=kfYy1H+bXESOQ7RU0PGYpYOn+fYIBeJRfm4NcGGTpmI=;
  b=dx1kDyBLx7KioPgBZL/4Howh84d4XzfcewqvUgJXDOAbbJL/zQqteB8a
   zdrd70SOPwnrJJHDnHVx7kB2dsYdL1qwTdzyPxfIlzKw9xb2QV/4yanj5
   TLN9MuqNctA9qTC07DCVLl2D0CW8CYZLqmHsdbLQxTVbf2tLEfrArqgJy
   WnYEvXHh3LoInprGTiF6peTiT4qnGRDMWnsSTnN1DDV7feT/jvBUZ6qYg
   Jrz5nsOAUYcBkoPWB06ZLOV6ZVFD2Vu3Wn4qygRSETstmXnbax/yeyTfY
   HpVG+CEtPbtF945fOW6tH2vJMEIuINHN//H01JBm05YawpIkiIj4SAAI3
   Q==;
X-CSE-ConnectionGUID: HPcQgq+JT7G169d3fVQCTA==
X-CSE-MsgGUID: KmvfcuiuQjSFrC0AQwUTFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6165302"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6165302"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 07:34:18 -0800
X-CSE-ConnectionGUID: P0QsHVpdQs+hxWexM3qF5w==
X-CSE-MsgGUID: St29xfBLR/OETUInV+Pi5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16132113"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 12 Dec 2026 07:34:16 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcP70-00000000D8R-0Wtf;
	Sat, 12 Dec 2026 15:34:14 +0000
Date: Sat, 12 Dec 2026 23:33:40 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <20261212232540.yTVfnHW1-lkp@intel.com>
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
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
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

kernel test robot noticed the following build warnings:

[auto build test WARNING on bpf-next/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-unprivileged-classic-BPF-programs/20261211-154253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: m68k-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212232540.yTVfnHW1-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212232540.yTVfnHW1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212232540.yTVfnHW1-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from kernel/extable.c:14:
>> include/linux/filter.h:962:13: warning: 'bpf_flush_pred_local' used but never defined
     962 | static void bpf_flush_pred_local(const struct bpf_prog *prog);
         |             ^~~~~~~~~~~~~~~~~~~~


vim +/bpf_flush_pred_local +962 include/linux/filter.h

cbcb676c6a6810 Alexei Starovoitov      2026-12-09  951  
fdf214978a71b2 Daniel Xu               2022-09-20  952  extern struct mutex nf_conn_btf_access_lock;
6728aea7216c0c Kumar Kartikeya Dwivedi 2022-11-15  953  extern int (*nfct_btf_struct_access)(struct bpf_verifier_log *log,
6728aea7216c0c Kumar Kartikeya Dwivedi 2022-11-15  954  				     const struct bpf_reg_state *reg,
b7e852a9ec9663 Alexei Starovoitov      2023-04-03  955  				     int off, int size);
fdf214978a71b2 Daniel Xu               2022-09-20  956  
fb7dd8bca0139f Andrii Nakryiko         2021-08-15  957  typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
fb7dd8bca0139f Andrii Nakryiko         2021-08-15  958  					  const struct bpf_insn *insnsi,
fb7dd8bca0139f Andrii Nakryiko         2021-08-15  959  					  unsigned int (*bpf_func)(const void *,
fb7dd8bca0139f Andrii Nakryiko         2021-08-15  960  								   const struct bpf_insn *));
fb7dd8bca0139f Andrii Nakryiko         2021-08-15  961  
5e9669d04208bf Viktor Malik            2026-12-11 @962  static void bpf_flush_pred_local(const struct bpf_prog *prog);
5e9669d04208bf Viktor Malik            2026-12-11  963  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

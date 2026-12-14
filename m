Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240374;
	b=iFso5sxWS3Q9TCVBHp6vI0EfFkTaH9gZCAHh5VW6lXDkiLgkZDGfXPMUhyjZODfOdpvO
	 Yoczfy+9c5BHjdXlAJPARLMm8WmeAW9El0+iZBMr6/YKvDuoGlJGkzgR0tKgINEWpEYWY
	 CfIKFXbhuTR0Glogc4uIh0vI/3emxQQ5a/xtWlWUW9+iPNIcwoJpmwLE4PE2WBs6Hs3zi
	 zh24lB4uYnAYUhafTbSMVzeu5TwbGILQHXjSSnkck/pEJBmCa2f8wmGr9Ra0Qpwne2Lfc
	 RK22Ht6Q6TFEK2VFrkvowanBHrp7nT9eCvLN1QV7IRlcidSVXfoBioc/jB2Oc8Ive5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240374;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lwtWQCncG4albio38m4qEIbkvW8EvqG09q/GOhvafk0=;
	b=RCPVKnrL5IgYbYMpW9DHtqH9uhlg1bDhTNCU/2e7MrIEH/SmNgL00CRqJdZNxnUG08Jx
	 pELWALAE1GC5q8liQKvnoRrEt1PX5DUCHqfbg1KGEyFdIeVlh4qfbSysHrK48v8BdPNnl
	 c8pK8nzpeY14hF0rVxnJc9bILKU+2c/dGTcY6jlZOFEZsf37H7C6xv162LmKbWAyXbxAL
	 3tdD6u18b1afOQXRtoUop6NGaBP8VZyir++7wjyghDeQlmezTwvK1bJEfmm/iIOyzG5Bc
	 4lVhw6RfivbtkQoiQBMKQfirnu7L2oa0H7V0YWH9XEhL92UR7ywQ9k4097oaXm6fNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzmkZh2k;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F42606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 09:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzmkZh2k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797240374; x=1828776374;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lwtWQCncG4albio38m4qEIbkvW8EvqG09q/GOhvafk0=;
  b=OzmkZh2k07BsxI3eHaIHXQwRIzqROTEuY1Kb1P/4St35LTf3WkR1jwgn
   Lu3AnVhvJxkM53WbpB6NqdD7Yn/8I6ynpp++WZ/C4JlGBP0uNJ+S71rt0
   PJJaooEm1PSi0JUU8+wqNlDpheZ8dXa/VggOINT3NuLVgYvDksDhIJQSx
   LQraPMStQyoGXS3GeeCE/mLJk7e2GK7ElonpilToRA07RiOTu0Jg23soO
   4G1eGlp0XMzf8J47I3/Oer2wvGWuDUFthvAZobYKPn72WGB6kMgeXuk58
   IESUid8bJwwfygyZRtqBqFl4DwlPVm3/o6W5QTe7LCLDhtJ39ygW4QGxA
   Q==;
X-CSE-ConnectionGUID: PVrvmo2vSje5+K7digj2Jg==
X-CSE-MsgGUID: HdSIwHz1QEKclMfJzpBu8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6135735"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6135735"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:26:13 -0800
X-CSE-ConnectionGUID: 3AtUH0DlT9KMkQKHTLAd8w==
X-CSE-MsgGUID: ARPCh1O2S+2AZQUf17LWEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17186108"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 01:26:11 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd2Jt-00000000GPn-2w2I;
	Mon, 14 Dec 2026 09:26:09 +0000
Date: Mon, 14 Dec 2026 17:25:54 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <20261214171213.HWfEBz7R-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214171213.HWfEBz7R-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214171213.HWfEBz7R-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214171213.HWfEBz7R-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/net/ethernet/engleder/tsnep.ko: symbol 'bpf_flush_pred_local' undefined!
>> ERROR: modpost: drivers/net/ethernet/freescale/fec.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/ethernet/marvell/mvneta.ko: symbol 'bpf_flush_pred_local' undefined!
>> ERROR: modpost: drivers/net/ethernet/marvell/mvpp2/mvpp2.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/ethernet/mediatek/mtk_eth.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/ethernet/microchip/lan966x/lan966x-switch.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/ethernet/socionext/netsec.ko: symbol 'bpf_flush_pred_local' undefined!
>> ERROR: modpost: drivers/net/ethernet/stmicro/stmmac/stmmac.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/team/team_mode_loadbalance.ko: symbol 'bpf_flush_pred_local' undefined!
ERROR: modpost: drivers/net/tun.ko: symbol 'bpf_flush_pred_local' undefined!
WARNING: modpost: suppressed 8 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

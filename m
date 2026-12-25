Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198846;
	b=U8PgDC07qz9FIy1l2Uqw3rZln4e/N5hvKESgzY4R+8c6f9KwF5Fn5GyhHxzGd1sGuDLi
	 isDzTLDjUOSDCQwPR2ZRUjfvpSi6KLJFtoY1lly0D8XBX90N5XXCQPNIBvXnJWdqJ1yjT
	 sKuwqdhe4rlH3MS3VYA0X9VHhUxAHc4VfGvXQ4uh1mTnzH+zeRKP+MrTiANl92ChVsc3/
	 KT9OtN9qbMxddc/DkRBBx1LPRHsCvrneAYCtQFeD4V4hZ081L9IVcc+CVSL0GaAn8Ne8K
	 /Onagaho9IfZCfZmsRPPTFnvJb33yHMU7xIRXSYRGEh2hA25pqTwOvbEuDpWJyJHH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198846;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S98cpq9UnzXYuyWKXRv8HCafZEySHT4CrZW89Y8gnKE=;
	b=yh8wlqBuHIBjMuesTEexSiraIIP20VDq4kcXiwjx98FiKBIt0akCKByRYqKDrnmGd3KA
	 d9L0snYZfgCz9jhR2rHavtaxn4QCytGpZSFB82Q58aQ1vBMKLJpnROWYv15MOO5Uhty/Q
	 ZrEhwq5ai6RK+cYnMj/KohQXYMsQwrk0qBfLQuHuiTRIT4vwXzv2tjti5J13gvYYKHAPP
	 VEHUfL694b+4mK0ACdbYITMCbB895ABDOkZ+NWC5iZnIYsS0aP60E3jKtL2hMsaJin40c
	 c2PAYS8zjRfZqaFdbQXr8uWUAbGIIlFSpH145lxIsf3Loi/hkxG2zUOiMQnrFWGPBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7spT3uE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DC9606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 11:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7spT3uE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798198845; x=1829734845;
  h=date:from:to:cc:subject:message-id;
  bh=S98cpq9UnzXYuyWKXRv8HCafZEySHT4CrZW89Y8gnKE=;
  b=F7spT3uEIf89krFGRqs+0oMa+AdePAS1nevKTaA0FfkTx8vB94lxPnEC
   sHOrT13BjlqP+K92poUZWtviqYjg9xnTimbpKxCYfxyerPSdE3LA+0DE/
   0NE0ILEKxGifUwbb3v9ck+OFV78cDmies0nczQZASct5j7rufxXuCrbtJ
   VU5FGlyY8Fp8jSDybq91Y5C+ejifp6tbdZfKoGc7JJeH2HaTyGrUqeU8L
   LwVOp8V0IGVMez4KJKlqz8w6Ch5AjFWdV9XLp4tUvUFU2mObIQp6eZFXX
   fqD75yPqQdjA8G97EwA4mVairIKSKw+65inROCOa9RB+1L8w5qtOcJ/YB
   A==;
X-CSE-ConnectionGUID: AsfmgaD7Rz6x841F+VkoJA==
X-CSE-MsgGUID: 0f1lTNy+Q1+k+Uft2wO1FA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7271266"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7271266"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 03:40:44 -0800
X-CSE-ConnectionGUID: CtA5cVIGSRylAwT3vI8ktw==
X-CSE-MsgGUID: WNsG4wG4Ts6seVMTPwXI8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19479026"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 25 Dec 2026 03:40:42 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh3f6-000000002M3-1AXq;
	Fri, 25 Dec 2026 11:40:40 +0000
Date: Fri, 25 Dec 2026 12:40:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to
 use reserved word 'return' as identifier
Message-ID: <20261225123141.RDeCJrqC-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to use reserved word 'return' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 7 months ago
config: powerpc-randconfig-r2304-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225123141.RDeCJrqC-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225123141.RDeCJrqC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225123141.RDeCJrqC-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/cpumask.h:884:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:884:1: sparse: sparse: got }
   include/linux/cpumask.h:898:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:898:1: sparse: sparse: got }
   include/linux/cpumask.h:911:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:911:1: sparse: sparse: got }
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1267:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1267:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1270:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1270:1: sparse: sparse: got }
   include/linux/cpumask.h:1275:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1275:1: sparse: sparse: got }
   include/linux/cpumask.h:1280:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1280:1: sparse: sparse: got }
   include/linux/cpumask.h:1285:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1285:1: sparse: sparse: got }
   include/linux/cpumask.h:1290:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1290:1: sparse: sparse: got }
   include/linux/cpumask.h:1295:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1295:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:201:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:201:57: sparse: sparse: got func
   include/linux/smp.h:217:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:217:1: sparse: sparse: got }
   include/linux/smp.h:224:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:224:1: sparse: sparse: got }
   include/linux/smp.h:238:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:238:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock_up.h:29:51: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock_up.h:29:51: sparse: sparse: got *
   include/linux/spinlock_up.h:33:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:33:1: sparse: sparse: got }
   include/linux/spinlock_up.h:39:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:39:13: sparse: sparse: got ->
>> include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock_up.h:42:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:42:16: sparse: sparse: got oldval
   include/linux/spinlock_up.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:43:1: sparse: sparse: got }
   include/linux/spinlock_up.h:48:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:48:13: sparse: sparse: got ->
   include/linux/spinlock_up.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1039:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:54: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec8.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec8.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec8.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec8.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec8.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec8.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec8.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec8.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:75:19: sparse: sparse: got wd2
   lib/raid/raid6/powerpc/altivec8.c:76:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:76:19: sparse: sparse: got wd3
   lib/raid/raid6/powerpc/altivec8.c:77:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:77:19: sparse: sparse: got wd4
   lib/raid/raid6/powerpc/altivec8.c:78:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:78:19: sparse: sparse: got wd5
   lib/raid/raid6/powerpc/altivec8.c:79:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:79:19: sparse: sparse: got wd6
   lib/raid/raid6/powerpc/altivec8.c:80:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:80:19: sparse: sparse: got wd7
   lib/raid/raid6/powerpc/altivec8.c:81:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:81:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec8.c:87:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec8.c:87:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec8.c:87:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec8.c:87:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:87:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec8.c:87:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:87:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec8.c:89:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:90:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:91:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:92:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:93:42: sparse: sparse: No right hand side of '*'-expression
--
   include/linux/cpumask.h:884:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:884:1: sparse: sparse: got }
   include/linux/cpumask.h:898:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:898:1: sparse: sparse: got }
   include/linux/cpumask.h:911:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:911:1: sparse: sparse: got }
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1267:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1267:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1270:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1270:1: sparse: sparse: got }
   include/linux/cpumask.h:1275:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1275:1: sparse: sparse: got }
   include/linux/cpumask.h:1280:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1280:1: sparse: sparse: got }
   include/linux/cpumask.h:1285:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1285:1: sparse: sparse: got }
   include/linux/cpumask.h:1290:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1290:1: sparse: sparse: got }
   include/linux/cpumask.h:1295:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1295:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:201:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:201:57: sparse: sparse: got func
   include/linux/smp.h:217:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:217:1: sparse: sparse: got }
   include/linux/smp.h:224:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:224:1: sparse: sparse: got }
   include/linux/smp.h:238:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:238:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock_up.h:29:51: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock_up.h:29:51: sparse: sparse: got *
   include/linux/spinlock_up.h:33:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:33:1: sparse: sparse: got }
   include/linux/spinlock_up.h:39:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:39:13: sparse: sparse: got ->
>> include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock_up.h:42:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:42:16: sparse: sparse: got oldval
   include/linux/spinlock_up.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:43:1: sparse: sparse: got }
   include/linux/spinlock_up.h:48:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:48:13: sparse: sparse: got ->
   include/linux/spinlock_up.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1039:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:54: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec4.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec4.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec4.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec4.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec4.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec4.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:75:19: sparse: sparse: got wd2
   lib/raid/raid6/powerpc/altivec4.c:76:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:76:19: sparse: sparse: got wd3
   lib/raid/raid6/powerpc/altivec4.c:77:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:77:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec4.c:83:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec4.c:83:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec4.c:83:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec4.c:83:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:83:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec4.c:83:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:83:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec4.c:85:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:86:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:87:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:88:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec4.c:88:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec4.c:88:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec4.c:88:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:88:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec4.c:88:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:88:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec4.c:90:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:91:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:92:44: sparse: sparse: No right hand side of '*'-expression
--
   include/linux/cpumask.h:884:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:884:1: sparse: sparse: got }
   include/linux/cpumask.h:898:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:898:1: sparse: sparse: got }
   include/linux/cpumask.h:911:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:911:1: sparse: sparse: got }
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1267:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1267:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1270:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1270:1: sparse: sparse: got }
   include/linux/cpumask.h:1275:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1275:1: sparse: sparse: got }
   include/linux/cpumask.h:1280:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1280:1: sparse: sparse: got }
   include/linux/cpumask.h:1285:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1285:1: sparse: sparse: got }
   include/linux/cpumask.h:1290:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1290:1: sparse: sparse: got }
   include/linux/cpumask.h:1295:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1295:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:201:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:201:57: sparse: sparse: got func
   include/linux/smp.h:217:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:217:1: sparse: sparse: got }
   include/linux/smp.h:224:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:224:1: sparse: sparse: got }
   include/linux/smp.h:238:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:238:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock_up.h:29:51: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock_up.h:29:51: sparse: sparse: got *
   include/linux/spinlock_up.h:33:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:33:1: sparse: sparse: got }
   include/linux/spinlock_up.h:39:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:39:13: sparse: sparse: got ->
>> include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock_up.h:42:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:42:16: sparse: sparse: got oldval
   include/linux/spinlock_up.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:43:1: sparse: sparse: got }
   include/linux/spinlock_up.h:48:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:48:13: sparse: sparse: got ->
   include/linux/spinlock_up.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1039:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:54: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec1.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec1.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec1.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec1.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec1.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec1.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:74:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec1.c:80:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:80:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec1.c:80:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec1.c:80:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:80:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec1.c:80:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:80:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec1.c:82:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:82:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec1.c:82:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec1.c:82:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:82:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec1.c:82:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:82:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec1.c:90:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:90:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:92:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec1.c:92:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec1.c:93:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:93:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:98:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:98:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got {
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ) in function declarator
--
   include/linux/cpumask.h:884:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:884:1: sparse: sparse: got }
   include/linux/cpumask.h:898:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:898:1: sparse: sparse: got }
   include/linux/cpumask.h:911:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:911:1: sparse: sparse: got }
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1267:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1267:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1270:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1270:1: sparse: sparse: got }
   include/linux/cpumask.h:1275:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1275:1: sparse: sparse: got }
   include/linux/cpumask.h:1280:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1280:1: sparse: sparse: got }
   include/linux/cpumask.h:1285:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1285:1: sparse: sparse: got }
   include/linux/cpumask.h:1290:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1290:1: sparse: sparse: got }
   include/linux/cpumask.h:1295:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1295:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:201:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:201:57: sparse: sparse: got func
   include/linux/smp.h:217:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:217:1: sparse: sparse: got }
   include/linux/smp.h:224:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:224:1: sparse: sparse: got }
   include/linux/smp.h:238:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:238:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock_up.h:29:51: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock_up.h:29:51: sparse: sparse: got *
   include/linux/spinlock_up.h:33:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:33:1: sparse: sparse: got }
   include/linux/spinlock_up.h:39:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:39:13: sparse: sparse: got ->
>> include/linux/spinlock_up.h:42:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock_up.h:42:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:42:16: sparse: sparse: got oldval
   include/linux/spinlock_up.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:43:1: sparse: sparse: got }
   include/linux/spinlock_up.h:48:13: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock_up.h:48:13: sparse: sparse: got ->
   include/linux/spinlock_up.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock_up.h:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1039:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:54: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec2.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec2.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec2.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec2.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec2.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec2.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:75:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec2.c:81:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:81:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec2.c:81:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec2.c:81:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:81:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec2.c:81:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:81:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec2.c:83:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:84:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:84:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec2.c:84:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec2.c:84:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:84:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec2.c:84:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:84:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec2.c:86:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:99:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:99:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:101:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:101:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec2.c:102:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:102:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec2.c:103:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:103:29: sparse: sparse: got *

vim +/return +42 include/linux/spinlock_up.h

fb1c8f93d869b34 Ingo Molnar     2005-09-10  34  
0199c4e68d1f028 Thomas Gleixner 2009-12-02  35  static inline int arch_spin_trylock(arch_spinlock_t *lock)
fb1c8f93d869b34 Ingo Molnar     2005-09-10  36  {
fb1c8f93d869b34 Ingo Molnar     2005-09-10  37  	char oldval = lock->slock;
fb1c8f93d869b34 Ingo Molnar     2005-09-10  38  
fb1c8f93d869b34 Ingo Molnar     2005-09-10  39  	lock->slock = 0;
386afc91144b36b Linus Torvalds  2013-04-09  40  	barrier();
fb1c8f93d869b34 Ingo Molnar     2005-09-10  41  
fb1c8f93d869b34 Ingo Molnar     2005-09-10 @42  	return oldval > 0;
fb1c8f93d869b34 Ingo Molnar     2005-09-10  43  }
fb1c8f93d869b34 Ingo Molnar     2005-09-10  44  

:::::: The code at line 42 was first introduced by commit
:::::: fb1c8f93d869b34cacb8b8932e2b83d96a19d720 [PATCH] spinlock consolidation

:::::: TO: Ingo Molnar <mingo@elte.hu>
:::::: CC: Linus Torvalds <torvalds@g5.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

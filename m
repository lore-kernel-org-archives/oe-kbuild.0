Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491872;
	b=R4Ao96zk2L2vJPIrFlopJ+4UAvvELXGF5ESO6njBPJUjDLIkG3PnWm7ylmiLM9J5iG0r
	 RCzOohAkVtULDhAbJxx92FKZUKPppvgD9T5g3rdt+v6HHLaJy5yR5j3+bj7x/V+9jOm8n
	 T7JuW8J9RNwnNB0tsNA4GQ+aehEAWfbk3h5RHz/y3/5nL+MO1mIsVvzHuh1Gik+r6KUFn
	 2uTsQw9iJ48Gt5OwAscXVHNsk5rBJdh8wIg8tz7DihEaGDD7P1giCygm3Sy+U4AQ3yvfv
	 J1XVwfkmZQ2hv+K5AWn5etduWfXZYg/3uy5m8P1XASPQcZPSxn8+iUn1gEkFARO5mcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NJREY2yAh06F8nUJmowpO3g9GbXWg8fVw3W4cW43Cl4=;
	b=w9gmRuHZw+VTj3PtITuwH43poMCLfeqR75y7k0TqHQAuy8WR/IvjVzWBlqoOoseT36C4
	 dS93ESun8YKlci019Ksgi2VckfY+P2NM1Sg/JbSXzXQ4C0OCA28hY9IFFBtuEg1p73v02
	 KV/qvK1IXrmhJ/+II5fIK9obG9bDl2G45qwvSAd8HJ2k0vXJXagY6PZ19sv8T6i/fTLQv
	 gCyBxbxcWMqtxf9/3axCJ8boEr/5v+NCw65UEFLLoBtMkRA+GpbUcg/5u28WyDhZR+muF
	 A2c9bOSFO6Lc0vr8M1Lh2A1h2YxCjyD69e+2CECQjEgW5cVZ+x9Qeve2So7zxzDgLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MMfHIoXy;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EA9606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 07:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MMfHIoXy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797491872; x=1829027872;
  h=date:from:to:cc:subject:message-id;
  bh=NJREY2yAh06F8nUJmowpO3g9GbXWg8fVw3W4cW43Cl4=;
  b=MMfHIoXy5aBm8UeRU6rBrdGPHtBFwijCHYfrxCEdCzTlKCJ6PMbqUwCQ
   NEgZV1oGZr7kzRHvj/YqBzNxFSnqeK0QXB4WDT81CWtnYCnMVBQjQPVKp
   lkXUUTm30QUXOqJBDUOc89wO5olqvfScgO6v7HJ2tJHnBSPiSpraVTw4L
   Q0CX4sWCk05jfqFIf3uV3zJrDRcuN1HCMu6KRV59CFzGNpETEhNLXVo7Z
   rmvdPOT9TQ1N0xmjGqy5zNXa1cWS8C7sz2CaEOE72KdZKePkrj2mBiXz6
   ktCTnAw3/gdQZ0hb2gQomOtnub5SyWIkLqbHbZ44sOXQHQrrhU4uBJS9d
   w==;
X-CSE-ConnectionGUID: Z+Ls48BOTjiWl/lyXg9X4A==
X-CSE-MsgGUID: iRkdl6z1Q5aOdDHWXR7QjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6481976"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6481976"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:17:51 -0800
X-CSE-ConnectionGUID: 5KsLgwzgRmKrsfN/9dufTw==
X-CSE-MsgGUID: R2Gya4KOTbyd1YIWzHEQVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17836603"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 23:17:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5kJ-0000000044z-1NeM;
	Thu, 17 Dec 2026 07:17:47 +0000
Date: Thu, 17 Dec 2026 08:17:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/rwlock.h:45:9: sparse: sparse: Trying to use
 reserved word 'if' as identifier
Message-ID: <20261217081515.1HvVG8yv-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: include/linux/rwlock.h:45:9: sparse: sparse: Trying to use reserved word 'if' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Bart Van Assche <bvanassche@acm.org>
CC: Peter Zijlstra <peterz@infradead.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   db76e4b3b62c3466ba829ce49da26324be6ae1f2
commit: ba420d5fc5d3d43d62272b3075fee3ac5d89193f locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock()
date:   12 days ago
:::::: branch date: 14 hours ago
:::::: commit date: 12 days ago
config: powerpc-randconfig-r2311-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217081515.1HvVG8yv-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217081515.1HvVG8yv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ba420d5fc5d3 ("locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217081515.1HvVG8yv-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:188:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:188:24: sparse: sparse: got &
   include/linux/spinlock.h:189:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:189:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:189:9: sparse: sparse: got {
   include/linux/spinlock.h:190:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:190:1: sparse: sparse: got }
   include/linux/spinlock.h:197:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:198:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:198:17: sparse: sparse: got do
   include/linux/spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:200:16: sparse: sparse: got ret
   include/linux/spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:201:1: sparse: sparse: got }
   include/linux/spinlock.h:206:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:206:26: sparse: sparse: got &
   include/linux/spinlock.h:207:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:207:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:207:9: sparse: sparse: got {
   include/linux/spinlock.h:208:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:208:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/rwlock.h:45:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:46:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:46:17: sparse: sparse: got do
>> include/linux/rwlock.h:48:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:48:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:48:16: sparse: sparse: got ret
   include/linux/rwlock.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:49:1: sparse: sparse: got }
   include/linux/rwlock.h:57:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:58:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:58:17: sparse: sparse: got do
   include/linux/rwlock.h:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:60:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:60:16: sparse: sparse: got ret
   include/linux/rwlock.h:61:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:61:1: sparse: sparse: got }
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
   include/linux/sched.h:828:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:828:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:828:41: sparse: sparse: got *
   include/linux/sched.h:830:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:830:9: sparse: sparse: got }
   include/linux/sched.h:831:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:831:1: sparse: sparse: got }
   include/linux/sched.h:944:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:944:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:944:41: sparse: sparse: got *
   include/linux/sched.h:945:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:945:41: sparse: sparse: got *
   include/linux/sched.h:946:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:946:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1001:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1001:66: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1003:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1003:55: sparse: sparse: got :
   include/linux/sched.h:1006:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1006:41: sparse: sparse: got :
   include/linux/sched.h:1023:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1023:60: sparse: sparse: got :
   include/linux/sched.h:1025:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1025:55: sparse: sparse: got :
   include/linux/sched.h:1029:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1029:50: sparse: sparse: got :
   include/linux/sched.h:1030:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1030:50: sparse: sparse: got :
   include/linux/sched.h:1032:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1032:56: sparse: sparse: got :
   include/linux/sched.h:1039:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:53: sparse: sparse: got :
   include/linux/sched.h:1046:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1046:60: sparse: sparse: got :
   include/linux/sched.h:1048:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1048:47: sparse: sparse: got :
   include/linux/sched.h:1051:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1051:53: sparse: sparse: got :
   include/linux/sched.h:1063:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1063:51: sparse: sparse: got :
   include/linux/sched.h:1075:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1075:56: sparse: sparse: got :
   include/linux/sched.h:1698:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1698:1: sparse: sparse: got }
   include/linux/sched.h:2123:44: sparse: sparse: No right hand side of '*'-expression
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
--
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:188:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:188:24: sparse: sparse: got &
   include/linux/spinlock.h:189:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:189:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:189:9: sparse: sparse: got {
   include/linux/spinlock.h:190:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:190:1: sparse: sparse: got }
   include/linux/spinlock.h:197:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:198:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:198:17: sparse: sparse: got do
   include/linux/spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:200:16: sparse: sparse: got ret
   include/linux/spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:201:1: sparse: sparse: got }
   include/linux/spinlock.h:206:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:206:26: sparse: sparse: got &
   include/linux/spinlock.h:207:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:207:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:207:9: sparse: sparse: got {
   include/linux/spinlock.h:208:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:208:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/rwlock.h:45:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:46:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:46:17: sparse: sparse: got do
>> include/linux/rwlock.h:48:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:48:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:48:16: sparse: sparse: got ret
   include/linux/rwlock.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:49:1: sparse: sparse: got }
   include/linux/rwlock.h:57:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:58:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:58:17: sparse: sparse: got do
   include/linux/rwlock.h:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:60:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:60:16: sparse: sparse: got ret
   include/linux/rwlock.h:61:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:61:1: sparse: sparse: got }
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
   include/linux/sched.h:828:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:828:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:828:41: sparse: sparse: got *
   include/linux/sched.h:830:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:830:9: sparse: sparse: got }
   include/linux/sched.h:831:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:831:1: sparse: sparse: got }
   include/linux/sched.h:944:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:944:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:944:41: sparse: sparse: got *
   include/linux/sched.h:945:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:945:41: sparse: sparse: got *
   include/linux/sched.h:946:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:946:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1001:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1001:66: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1003:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1003:55: sparse: sparse: got :
   include/linux/sched.h:1006:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1006:41: sparse: sparse: got :
   include/linux/sched.h:1023:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1023:60: sparse: sparse: got :
   include/linux/sched.h:1025:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1025:55: sparse: sparse: got :
   include/linux/sched.h:1029:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1029:50: sparse: sparse: got :
   include/linux/sched.h:1030:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1030:50: sparse: sparse: got :
   include/linux/sched.h:1032:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1032:56: sparse: sparse: got :
   include/linux/sched.h:1039:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:53: sparse: sparse: got :
   include/linux/sched.h:1046:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1046:60: sparse: sparse: got :
   include/linux/sched.h:1048:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1048:47: sparse: sparse: got :
   include/linux/sched.h:1051:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1051:53: sparse: sparse: got :
   include/linux/sched.h:1063:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1063:51: sparse: sparse: got :
   include/linux/sched.h:1075:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1075:56: sparse: sparse: got :
   include/linux/sched.h:1698:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1698:1: sparse: sparse: got }
   include/linux/sched.h:2123:44: sparse: sparse: No right hand side of '*'-expression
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
--
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:188:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:188:24: sparse: sparse: got &
   include/linux/spinlock.h:189:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:189:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:189:9: sparse: sparse: got {
   include/linux/spinlock.h:190:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:190:1: sparse: sparse: got }
   include/linux/spinlock.h:197:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:198:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:198:17: sparse: sparse: got do
   include/linux/spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:200:16: sparse: sparse: got ret
   include/linux/spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:201:1: sparse: sparse: got }
   include/linux/spinlock.h:206:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:206:26: sparse: sparse: got &
   include/linux/spinlock.h:207:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:207:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:207:9: sparse: sparse: got {
   include/linux/spinlock.h:208:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:208:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/rwlock.h:45:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:46:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:46:17: sparse: sparse: got do
>> include/linux/rwlock.h:48:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:48:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:48:16: sparse: sparse: got ret
   include/linux/rwlock.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:49:1: sparse: sparse: got }
   include/linux/rwlock.h:57:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:58:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:58:17: sparse: sparse: got do
   include/linux/rwlock.h:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:60:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:60:16: sparse: sparse: got ret
   include/linux/rwlock.h:61:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:61:1: sparse: sparse: got }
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
   include/linux/sched.h:828:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:828:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:828:41: sparse: sparse: got *
   include/linux/sched.h:830:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:830:9: sparse: sparse: got }
   include/linux/sched.h:831:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:831:1: sparse: sparse: got }
   include/linux/sched.h:944:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:944:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:944:41: sparse: sparse: got *
   include/linux/sched.h:945:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:945:41: sparse: sparse: got *
   include/linux/sched.h:946:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:946:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1001:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1001:66: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1003:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1003:55: sparse: sparse: got :
   include/linux/sched.h:1006:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1006:41: sparse: sparse: got :
   include/linux/sched.h:1023:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1023:60: sparse: sparse: got :
   include/linux/sched.h:1025:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1025:55: sparse: sparse: got :
   include/linux/sched.h:1029:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1029:50: sparse: sparse: got :
   include/linux/sched.h:1030:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1030:50: sparse: sparse: got :
   include/linux/sched.h:1032:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1032:56: sparse: sparse: got :
   include/linux/sched.h:1039:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:53: sparse: sparse: got :
   include/linux/sched.h:1046:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1046:60: sparse: sparse: got :
   include/linux/sched.h:1048:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1048:47: sparse: sparse: got :
   include/linux/sched.h:1051:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1051:53: sparse: sparse: got :
   include/linux/sched.h:1063:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1063:51: sparse: sparse: got :
   include/linux/sched.h:1075:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1075:56: sparse: sparse: got :
   include/linux/sched.h:1698:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1698:1: sparse: sparse: got }
   include/linux/sched.h:2123:44: sparse: sparse: No right hand side of '*'-expression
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
--
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:188:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:188:24: sparse: sparse: got &
   include/linux/spinlock.h:189:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:189:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:189:9: sparse: sparse: got {
   include/linux/spinlock.h:190:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:190:1: sparse: sparse: got }
   include/linux/spinlock.h:197:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:198:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:198:17: sparse: sparse: got do
   include/linux/spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:200:16: sparse: sparse: got ret
   include/linux/spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:201:1: sparse: sparse: got }
   include/linux/spinlock.h:206:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:206:26: sparse: sparse: got &
   include/linux/spinlock.h:207:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:207:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:207:9: sparse: sparse: got {
   include/linux/spinlock.h:208:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:208:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/rwlock.h:45:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:46:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:46:17: sparse: sparse: got do
>> include/linux/rwlock.h:48:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:48:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:48:16: sparse: sparse: got ret
   include/linux/rwlock.h:49:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:49:1: sparse: sparse: got }
   include/linux/rwlock.h:57:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/rwlock.h:58:17: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:58:17: sparse: sparse: got do
   include/linux/rwlock.h:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/rwlock.h:60:16: sparse: sparse: Expected ; at end of declaration
   include/linux/rwlock.h:60:16: sparse: sparse: got ret
   include/linux/rwlock.h:61:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:61:1: sparse: sparse: got }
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
   include/linux/sched.h:828:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:828:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:828:41: sparse: sparse: got *
   include/linux/sched.h:830:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:830:9: sparse: sparse: got }
   include/linux/sched.h:831:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:831:1: sparse: sparse: got }
   include/linux/sched.h:944:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:944:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:944:41: sparse: sparse: got *
   include/linux/sched.h:945:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:945:41: sparse: sparse: got *
   include/linux/sched.h:946:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:946:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1001:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1001:66: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1003:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1003:55: sparse: sparse: got :
   include/linux/sched.h:1006:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1006:41: sparse: sparse: got :
   include/linux/sched.h:1023:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1023:60: sparse: sparse: got :
   include/linux/sched.h:1025:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1025:55: sparse: sparse: got :
   include/linux/sched.h:1029:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1029:50: sparse: sparse: got :
   include/linux/sched.h:1030:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1030:50: sparse: sparse: got :
   include/linux/sched.h:1032:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1032:56: sparse: sparse: got :
   include/linux/sched.h:1039:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1039:53: sparse: sparse: got :
   include/linux/sched.h:1046:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1046:60: sparse: sparse: got :
   include/linux/sched.h:1048:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1048:47: sparse: sparse: got :
   include/linux/sched.h:1051:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1051:53: sparse: sparse: got :
   include/linux/sched.h:1063:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1063:51: sparse: sparse: got :
   include/linux/sched.h:1075:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1075:56: sparse: sparse: got :
   include/linux/sched.h:1698:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1698:1: sparse: sparse: got }
   include/linux/sched.h:2123:44: sparse: sparse: No right hand side of '*'-expression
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

vim +/if +45 include/linux/rwlock.h

ef12f10994281e2 Thomas Gleixner 2009-11-07  30  
ef12f10994281e2 Thomas Gleixner 2009-11-07  31  #ifdef CONFIG_DEBUG_SPINLOCK
f16a802d402d735 Marco Elver     2025-12-19  32   extern void do_raw_read_lock(rwlock_t *lock) __acquires_shared(lock);
38e18d825f7281f Bart Van Assche 2026-02-25  33   extern int do_raw_read_trylock(rwlock_t *lock) __cond_acquires_shared(true, lock);
f16a802d402d735 Marco Elver     2025-12-19  34   extern void do_raw_read_unlock(rwlock_t *lock) __releases_shared(lock);
b97c4bc16734a2e Luca Barbieri   2010-03-11  35   extern void do_raw_write_lock(rwlock_t *lock) __acquires(lock);
38e18d825f7281f Bart Van Assche 2026-02-25  36  extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lock);
b97c4bc16734a2e Luca Barbieri   2010-03-11  37   extern void do_raw_write_unlock(rwlock_t *lock) __releases(lock);
ef12f10994281e2 Thomas Gleixner 2009-11-07  38  #else
77baf13e3631653 Bart Van Assche 2026-12-04  39  # define do_raw_read_lock(rwlock)	do {__acquire_shared(rwlock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  40  static inline int do_raw_read_trylock(rwlock_t *rwlock)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  41  	__cond_acquires_shared(true, rwlock)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  42  {
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  43  	int ret = arch_read_trylock(&(rwlock)->raw_lock);
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  44  
ba420d5fc5d3d43 Bart Van Assche 2026-12-04 @45  	if (ret)
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  46  		__acquire_shared(rwlock);
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  47  
ba420d5fc5d3d43 Bart Van Assche 2026-12-04 @48  	return ret;
c4d3b8c77d85082 Bart Van Assche 2026-03-13  49  }
77baf13e3631653 Bart Van Assche 2026-12-04  50  # define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(rwlock); } while (0)
77baf13e3631653 Bart Van Assche 2026-12-04  51  # define do_raw_write_lock(rwlock)	do {__acquire(rwlock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  52  static inline int do_raw_write_trylock(rwlock_t *rwlock)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  53  	__cond_acquires(true, rwlock)
c4d3b8c77d85082 Bart Van Assche 2026-03-13  54  {
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  55  	int ret = arch_write_trylock(&(rwlock)->raw_lock);
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  56  
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  57  	if (ret)
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  58  		__acquire(rwlock);
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  59  
ba420d5fc5d3d43 Bart Van Assche 2026-12-04  60  	return ret;
c4d3b8c77d85082 Bart Van Assche 2026-03-13  61  }
77baf13e3631653 Bart Van Assche 2026-12-04  62  # define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lock); __release(rwlock); } while (0)
ef12f10994281e2 Thomas Gleixner 2009-11-07  63  #endif
ef12f10994281e2 Thomas Gleixner 2009-11-07  64  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

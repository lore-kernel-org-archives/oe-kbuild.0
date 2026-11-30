Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043429;
	b=M5KpKKJgSVHCC/h9R+7KmikOHYDJ5W9nnJvCrDeyFdIoP/nsdiSCnv5tGo8wBMKuVEdn
	 JhDsn8XuXqYzydacirAF9eR9Gb3+IpYmeTD6cgB4p3dVO+RFkEd489/4Md1ORNCWY0LIp
	 WMGhwlCcdM+pSmxRITklmjHzG0JFpRMUyvxDjsE+UgYmC+SpBR1vJfMamJoNn4VIjc++b
	 QKpx6y8nE1ZerYXGEgDgeuLnyBUIk7h6ySudoTWDc7WZGOSvE6SfmIhPkDDvEI1Q6J6DE
	 eMihofUe5Ab4B0m5n3S8qrSrZ6VTysF05PpRsErb7d0yeNqTrNJKAMGHn9rDV42nTLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043429;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y9KI+p+aPgANPjyEUumkBU1qNG0QUW3i805UX8bWf48=;
	b=2wylNYK3fDFZPrqeyeeQ/GI+tlpLZL4nuv2t1TOV4k3hP3IFCrpAIR7oR/lUxpe/3oMq
	 cGVC/bAYfXXZ0SZz/M95hmIlW4LYofauf7Q9EYIOPJIOBcrGn0/e1cCySA/IHyMH0WQAe
	 BQWypdfbgIoyx4/zOpMQ524bOrD2cxs9bKALfilFjW5eAVvrmIHMnJjhMj+Jzazox5Hd4
	 AY28OngFYdrFxGZTc7J607+ho8Qof28qf363dUMwWUSyu3s7MvWfy1GZBKGtMeMP3ZYvJ
	 MWQ05DY7daRyPUdLW4lf2HcoNDxdFuSy9oDkY5+ba3Lm5CWSy/m5sULoH8nyzE4k0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpFFi0yY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4EA606A32E
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 12:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4EA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpFFi0yY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043429; x=1827579429;
  h=date:from:to:cc:subject:message-id;
  bh=Y9KI+p+aPgANPjyEUumkBU1qNG0QUW3i805UX8bWf48=;
  b=jpFFi0yYRCKih/wpqNvchtJ4fP7Whzs8sVyYp+YaqjbcpoD9ZrfauJFp
   agv6HzBCSo4HUaixIB37NJhtBvaX/LvmKekDFKKKBXtABNmxwxkQ4d9bZ
   KS1ay+cQtv44eoCqd3WBGHyqQcZFuq8sLq1hzW/lKPsLE9se4BnyFnFg/
   o3F65EUG09IMvcjg2TkhWpdl0xAKsL7F5R1X1jMq2HuJmr1zF1Z8un9n/
   Lw9MgYiuj+KM7hsL2UkP5KHXQ/hd7U9QCtWrIqfJCCT43FQPAk21nqvi0
   KHu2XgZy+ua4l0zINkj5WDsSVQS5rLUH+Bmg9g5DJvcc5GKpmQ3hFW34+
   Q==;
X-CSE-ConnectionGUID: fw7oqw46TringciSXVmW1g==
X-CSE-MsgGUID: Yp84uLUYTxixj76laK6J2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4762844"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4762844"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:57:09 -0800
X-CSE-ConnectionGUID: WWZCtOi7SPqFZvWNJswcGw==
X-CSE-MsgGUID: Uf85R3vtQHCI/5NYLT9LpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14615091"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Nov 2026 04:57:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY0wM-000000001N4-0jAS;
	Mon, 30 Nov 2026 12:57:06 +0000
Date: Mon, 30 Nov 2026 13:56:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [akpm-mm:mm-nonmm-unstable 195/202]
 lib/percpu-refcount.c:55:10: sparse: sparse: index out of bounds in
 initializer
Message-ID: <20261130135051.57tpMtij-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: lib/percpu-refcount.c:55:10: sparse: sparse: index out of bounds in initializer"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Egor Shalashnov <shalasheg@gmail.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   87ffe1d768dce89729caba4829db89bbd96ca9b6
commit: 169524120399a44ea3d7dd457d6653241b639cd5 [195/202] percpu_ref: replace the global switch lock with hashed locks
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: openrisc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130135051.57tpMtij-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130135051.57tpMtij-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130135051.57tpMtij-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> lib/percpu-refcount.c:55:10: sparse: sparse: index out of bounds in initializer

vim +55 lib/percpu-refcount.c

169524120399a4 Egor Shalashnov 2026-11-30  47  
169524120399a4 Egor Shalashnov 2026-11-30  48  /*
169524120399a4 Egor Shalashnov 2026-11-30  49   * Ensure each lock is in a separate cacheline on SMP.
169524120399a4 Egor Shalashnov 2026-11-30  50   */
169524120399a4 Egor Shalashnov 2026-11-30  51  static struct {
169524120399a4 Egor Shalashnov 2026-11-30  52  	/* Serializes mode switching and teardown within this hash bucket. */
169524120399a4 Egor Shalashnov 2026-11-30  53  	spinlock_t lock;
169524120399a4 Egor Shalashnov 2026-11-30  54  } ____cacheline_aligned_in_smp percpu_switch_lock[NR_LOCKS] = {
169524120399a4 Egor Shalashnov 2026-11-30 @55  	[0 ... NR_LOCKS - 1] = {
169524120399a4 Egor Shalashnov 2026-11-30  56  		.lock = __SPIN_LOCK_UNLOCKED(percpu_switch_lock.lock),
169524120399a4 Egor Shalashnov 2026-11-30  57  	},
169524120399a4 Egor Shalashnov 2026-11-30  58  };
169524120399a4 Egor Shalashnov 2026-11-30  59  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

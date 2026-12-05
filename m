Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=XeKKmwyLXX0wCRfeA+IYaSYkKYJYhOo3HqN2DjV3Mpwlq3HDjrYXwUkDJu/PmF4J6ppt
	 ZzXgYOyoH1wCmxB8fSRhLpQchcdEJhX8ni+jbC5u3oEK/d+a15JDhBnSd956YV1RK+XR6
	 ddjrknxNL9h0SYK6sLkZ+16vhZw/JV3KSouNOzGYRHwWh9l26jf65MxFQw/1wtmQtnqNH
	 6rfdENTAxVfGhCoVA+oG9QJ4YYI/+m0MY0/auWSLn9oqZ5uj9y+uN6KIekkkqs8wOBczy
	 dAOW5Xt+vCqtwQpzwCoTUG7bEdHy8N8XPHqqVVJB2HX69kJwRuBnAmxWP8CLl5RxXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=dDUZnGXvCgkf2+tI+R3MiW+fVjAlACXg9x8neNd+100=;
	b=IxEVtN9KPJehcb3cRQXuFkQswLVvIVVrIheKuGorSbTtRnNTq55UlPlOgi9QQp4gXfMm
	 /tF1G09DQmBSW1MkLCos91SfJ2tQJXM+HYrB4wMQbu5klA4hdX0OIfce8hno1p5aVTXTe
	 PwjV6udOcCU+nNlh9qm9fp+jyoF540RmDfsp9wsXiZlObhVlpE99R/Nz4J4kYFi04Q9yL
	 z4XaCxP+40ugv9KykKnTuojXet8AwpQrLH501h021+GqXrBM1Br9RAxdItQC/FArei2x9
	 S84k+l6YzMnV5+fcky50r1FQKzbS+G/3hUHAWg6T6ZjSpnwpSKvAqN04kbb7QDS+DZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grFaycNV;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11158606A686
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11158606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grFaycNV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=dDUZnGXvCgkf2+tI+R3MiW+fVjAlACXg9x8neNd+100=;
  b=grFaycNVLMeFrADri4HKypjU10M2SHassKnx+ov8uTC639miqozKWpY5
   dAzBohev8C+6eqtOj5PTmnSA4mO2EQBv+TElkhVxIcYClkqDqXlWX6BJJ
   AZHlOz3YUETwjhT3HMi/SsVEfgXjKCzNdzlxhvWzU6Qx5T3gAQcEKpnEU
   KQhbOBcLrsiZH7bt4DNeQwoDpD+DSUiy1BR5gb+5Ot/Y0crb7SdF0rtTY
   tp5/vbz4DilhuzdDoYE1wQoBy1Vmu+T7wroC4C0ifdubWUK/nuaitUrHR
   AKUf/kJfV0n6bSZ3aBqiPMoB3BENPVbq11kv7Ta7Hx5SPjCsTt3lO2ZZG
   A==;
X-CSE-ConnectionGUID: YSrjfnzrTHK/fdVDU2pTSg==
X-CSE-MsgGUID: qmt5o2mVSsOU3EFzSn1Yqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442067"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442067"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 3gsYFLD6TpGVGCSSGLtBJw==
X-CSE-MsgGUID: iYM5dUZ9RfWFEvcZj52rHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292230"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2o-1oLC;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:43 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205094459.tmprxlxp-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Ingo Molnar <mingo@redhat.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Darren Hart <dvhart@infradead.org>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Arnd Bergmann <arnd@arndb.de>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: Waiman Long <longman@redhat.com>
TO: Ryan Houdek <Sonicadvance1@gmail.com>
TO: Florian Weimer <fweimer@redhat.com>
TO: Thomas Gleixner <tglx@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: linux-kselftest@vger.kernel.org
CC: linux-api@vger.kernel.org
CC: kernel-dev@igalia.com
CC: libc-coord@lists.openwall.com
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-11-743d68d488b5%40igalia.com
patch subject: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: hexagon-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205094459.tmprxlxp-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205094459.tmprxlxp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205094459.tmprxlxp-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/hexagon/kernel/syscalltab.c:29:
>> ./arch/hexagon/include/generated/asm/syscall_table_32.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'; did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_set_robust_list
   arch/hexagon/kernel/syscalltab.c:14:37: note: expanded from macro '__SYSCALL'
      14 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~
   include/linux/syscalls.h:584:17: note: 'sys_set_robust_list' declared here
     584 | asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
         |                 ^
   1 error generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

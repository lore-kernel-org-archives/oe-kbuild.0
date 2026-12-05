Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464561;
	b=RKtQiunWvyWyOc2YgV2b9lwYG49lC+uGVqPWZkkmi7GXP1DEDF98EJm7pZnQqgjZnmr8
	 DxXp74lMxGD586kgCkOKEV9zoxoZFZ/0R7bge3iZMJVsfwAn8I7jHZ2GqhBb9YxinSVY6
	 enUrUPYY9S5OcFgrw6ZxiSAoMyaomuJerpBf0e88syDRwjz2j/RRQ9AIrydFhQMkfVZbS
	 PxMk9TPwxX30a5tkL0zVskYnc6NyzDQYAdAZngRqyvqUrs/aoIO+AvMekMYN5vW3C/czi
	 5OcFkd0O5paID6wTNW3WEWHgrwN1g47Z6rwPbSYEDqLFJdbH9yoFicsicL4V+eMhAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=WPvNOEckmK9y0l+Y1LvQ0bLxCQ42R5iQj7Slr8oaoX8=;
	b=RCopExduNurHk76WwufVc86emM+ocgZSPoVkdJ+RF1AQO8RbJDlfwwR5ydSC+lS0A18S
	 yDCubLVcD3JIePp4rDJMp1GVWWPgOfBJWh+aPrFpYQRmpQIR52yL9VIsylzoEV9jMvNiY
	 q4fKprNXubH5V9dsPa7/FVch5lMEodH/TXL5qeoCkivDRp9GswZId31fgx8PGAQpTTf8w
	 GilBlXv8xORoqAoTe0jc1diWLM7hqgK20JR2QfMmSJtom1K4LA5OMSiAtaPQFVrIpb5MH
	 9xHct3nC+kO7Z30as+culrKFJY3t5g6LZmRYtQReyp5DsQpb9CJHwH2Hqph3xHkq55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AiINY6pF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C613606A335
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C613606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AiINY6pF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=WPvNOEckmK9y0l+Y1LvQ0bLxCQ42R5iQj7Slr8oaoX8=;
  b=AiINY6pFUTf7XVcIY/WHDFEpJVR1g7VoNIfx2LqkVs7n06j2SupB+YAk
   82fjlWh9Pc/ECejnHBegKQy9B8jUnvZHiS1rzQkJ8OpCtdbxKffmQn4E7
   7iRT1Mc+myZjv/FKwo1bCnDxY/6euLDbxv4DGTSADAsk+rsnngYMibcds
   RtwnYwffygtSil0LEQVw/HFIOqAM+2lwENNJ+8dencw9utxag9tvWka83
   YHqVZtbsyXAOTJm6kQqbOZSKIqqSp5ETx1in65uq+oSaKzjZJmpO9S10U
   pPruHmeIJBQX+Zcp6SvCj6gIS3jk+nlbngKkyeqjtSIniy8NMxGeVy/qh
   w==;
X-CSE-ConnectionGUID: +Gn1vdPiS4CABgYiTr9jdg==
X-CSE-MsgGUID: bNEoqJ7SSQGkGt10C43goA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457042"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457042"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: WPTcBwZORqusH5PUWNi+6g==
X-CSE-MsgGUID: 3xRTPoaPTPKjVgd3TFmfPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169162"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2a-1A53;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:29 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 05/14] futex: Create exit_robust_lists() for
 multi-robust list
Message-ID: <20261205060307.npUP8f8x-lkp@intel.com>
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
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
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
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-5-743d68d488b5%40igalia.com
patch subject: [PATCH v9 05/14] futex: Create exit_robust_lists() for multi-robust list
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: hexagon-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205060307.npUP8f8x-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205060307.npUP8f8x-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205060307.npUP8f8x-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/futex/core.c:1500:4: error: call to undeclared function 'exit_robust_list32'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1500 |                         exit_robust_list32(tsk, head);
         |                         ^
   1 error generated.


vim +/exit_robust_list32 +1500 kernel/futex/core.c

7010c39d8fc5063 Thomas Gleixner 2026-06-02  1479  
53323289ae96226 André Almeida   2026-12-04  1480  static void exit_robust_lists(struct task_struct *tsk)
53323289ae96226 André Almeida   2026-12-04  1481  {
53323289ae96226 André Almeida   2026-12-04  1482  	uintptr_t *rl = tsk->futex.robust_lists;
53323289ae96226 André Almeida   2026-12-04  1483  	unsigned int idx;
53323289ae96226 André Almeida   2026-12-04  1484  
53323289ae96226 André Almeida   2026-12-04  1485  	if (!rl)
53323289ae96226 André Almeida   2026-12-04  1486  		return;
53323289ae96226 André Almeida   2026-12-04  1487  
53323289ae96226 André Almeida   2026-12-04  1488  	tsk->futex.robust_lists = NULL;
53323289ae96226 André Almeida   2026-12-04  1489  
53323289ae96226 André Almeida   2026-12-04  1490  	for (idx = 0; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
53323289ae96226 André Almeida   2026-12-04  1491  		uintptr_t entry = rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_MASK;
53323289ae96226 André Almeida   2026-12-04  1492  
53323289ae96226 André Almeida   2026-12-04  1493  		if (!entry)
53323289ae96226 André Almeida   2026-12-04  1494  			continue;
53323289ae96226 André Almeida   2026-12-04  1495  
53323289ae96226 André Almeida   2026-12-04  1496  		if (IS_ENABLED(CONFIG_64BIT) && (rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)) {
53323289ae96226 André Almeida   2026-12-04  1497  			struct robust_list_head32 __user *head;
53323289ae96226 André Almeida   2026-12-04  1498  
53323289ae96226 André Almeida   2026-12-04  1499  			head = (__force struct robust_list_head32 __user *)entry;
53323289ae96226 André Almeida   2026-12-04 @1500  			exit_robust_list32(tsk, head);
53323289ae96226 André Almeida   2026-12-04  1501  		} else {
53323289ae96226 André Almeida   2026-12-04  1502  			struct robust_list_head __user *head;
53323289ae96226 André Almeida   2026-12-04  1503  
53323289ae96226 André Almeida   2026-12-04  1504  			head = (__force struct robust_list_head __user *)entry;
53323289ae96226 André Almeida   2026-12-04  1505  			exit_robust_list(tsk, head);
53323289ae96226 André Almeida   2026-12-04  1506  		}
53323289ae96226 André Almeida   2026-12-04  1507  	}
53323289ae96226 André Almeida   2026-12-04  1508  
53323289ae96226 André Almeida   2026-12-04  1509  	kfree(rl);
53323289ae96226 André Almeida   2026-12-04  1510  }
53323289ae96226 André Almeida   2026-12-04  1511  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

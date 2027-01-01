Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845959;
	b=AekYDINb+yOL130LehpcWWDkKxn19bCCwPYg6FutyrkuIzVf/7N952X4Gm3D+CumT0ci
	 Z0KerHnrfYWBq/D1ucQEY0sadowXvyV77Opmv3mPos75gXv1Ck8To1wC86E0dn8AHrTPZ
	 aNwKLpDVxm9ktXS4T0VakkaQ50t9G64sK0uxeiymUi0T66BV9NOxwArj7GhSGgKREsWMp
	 RDc/aeRDO4GanX03y7ORSS5N/iIXqJGpliXmRsxQels41D5Er+b+niNi/0mSpAE0OO0UK
	 Y97rasFLXUD2MCYL4Zz3XQ5OjOKU+oJ/YpO3CkfYveyhP2+RU9gGWpBDrKRWnOHjodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=D3B7gTpMy9uDYRLaewpJAwwklE/jsVrNr81wrbiVB4k=;
	b=JcV7COs5Vb5XPvCxES843aDnF62X6mkhF1Y/jl8GrTLIta8y492jF9NZwv1fTL/ktwqV
	 g9czF4vp+g+8HZXgvI0OSX2xcOmRLWRCI8QLCCEj7DxZJKVkrGLujU9znhtvQu5Vt4JhU
	 Y9k49GVzUtvZuY8X3ui44Q/pdDV1JQzu+wEk/qa0RHvzBKxh7ZDxgd3/GRSt5oTnzAMg3
	 5AZXBQHSnZiglPYtQXsXDqcci13syOGD4kpJN0zGSqI1pXwtGWSx1LlonkC3fBNd6L2pb
	 BIxdEEzuF6UOZe7QuUK9GhgLUcxXyWGZJrZtiBYd82tB5UTTKWzCUmzqiTEse62xNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OTab3ewp;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD232606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 23:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD232606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OTab3ewp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798845959; x=1830381959;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=D3B7gTpMy9uDYRLaewpJAwwklE/jsVrNr81wrbiVB4k=;
  b=OTab3ewp02/uTwUzwECqu64lOxz1mL6Ht0u2CZWq/DZPK8FvHWeva9IA
   RviAI8IImxDq2YEoiSneU0OMfKvtY6ljT2a+6aCcPy7JsdU0midmKA9np
   TwOrO0XjV4sWr9sLLEApasRXE2MbvVzbGlloGedonZZXDwB4TbJEZkXgl
   bWM/9VcqKl/s8q6qzrhhffvp1XizF25iTlDgRKDB0LCbQYUeMoreECCQG
   IlvLarIu8dctARDEPJBrgXRiadSfavER9JcOpB5CGC8ldOE3OqFG0ffv4
   ij2QJnf2LmQ1QhzjWKycufdO1ihjMIsUfst+W5wxu4ZRjeE972BFM8iwu
   g==;
X-CSE-ConnectionGUID: qpoRtL8XSdK0VXhQB5n7RA==
X-CSE-MsgGUID: y0U5PM1aQNqpZeKc9KKUSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7692435"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7692435"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 15:25:58 -0800
X-CSE-ConnectionGUID: E3ru05e/Q7qNKKavBjLIDw==
X-CSE-MsgGUID: aG2361AcQh60eDXM5FTa4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="20791622"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 01 Jan 2027 15:25:55 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjm0P-00000000147-2vcd;
	Fri, 01 Jan 2027 23:25:53 +0000
Date: Sat, 2 Jan 2027 00:25:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v2] locks: skip the blocked list walk when no conflict is
 possible
Message-ID: <20270102001546.1di6f0BZ-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223-lockq-v2-1-dd084df08f4f@qq.com>
References: <20261223-lockq-v2-1-dd084df08f4f@qq.com>
TO: yuting liu via B4 Relay <devnull+2509741240.qq.com@kernel.org>
TO: viro@zeniv.linux.org.uk
TO: cel@kernel.org
TO: brauner@kernel.org
TO: alex.aring@gmail.com
TO: jack@suse.cz
TO: jlayton@kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-fsdevel@vger.kernel.org
CC: NeilBrown <neil@brown.name>
CC: yuting liu <2509741240@qq.com>

Hi yuting,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 741be8d29b7ed4f9410ff8e70589e93b816f150a]

url:    https://github.com/intel-lab-lkp/linux/commits/yuting-liu-via-B4-Relay/locks-skip-the-blocked-list-walk-when-no-conflict-is-possible/20261223-031408
base:   741be8d29b7ed4f9410ff8e70589e93b816f150a
patch link:    https://lore.kernel.org/r/20261223-lockq-v2-1-dd084df08f4f%40qq.com
patch subject: [PATCH v2] locks: skip the blocked list walk when no conflict is possible
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102001546.1di6f0BZ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102001546.1di6f0BZ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/locks.c:739:1-20: locks_insert_global_blocked() asserts &blocked_lock_lock is held but lacks __must_hold(&blocked_lock_lock) or __must_hold_shared(&blocked_lock_lock)
   fs/locks.c:746:1-20: locks_delete_global_blocked() asserts &blocked_lock_lock is held but lacks __must_hold(&blocked_lock_lock) or __must_hold_shared(&blocked_lock_lock)
>> fs/locks.c:888:1-20: locks_may_be_blocked() asserts &blocked_lock_lock is held but lacks __must_hold(&blocked_lock_lock) or __must_hold_shared(&blocked_lock_lock)
>> fs/locks.c:914:1-20: locks_note_blocked() asserts &blocked_lock_lock is held but lacks __must_hold(&blocked_lock_lock) or __must_hold_shared(&blocked_lock_lock)
   fs/locks.c:1207:1-20: posix_locks_deadlock() asserts &blocked_lock_lock is held but lacks __must_hold(&blocked_lock_lock) or __must_hold_shared(&blocked_lock_lock)

vim +888 fs/locks.c

308df816c2015a yuting liu 2026-12-23  874  
308df816c2015a yuting liu 2026-12-23  875  /*
308df816c2015a yuting liu 2026-12-23  876   * Whether @waiter may conflict with a request on the non-empty
308df816c2015a yuting liu 2026-12-23  877   * ->flc_blocked_requests list of @blocker. False is exact, true only means
308df816c2015a yuting liu 2026-12-23  878   * that the list has to be walked.
308df816c2015a yuting liu 2026-12-23  879   *
308df816c2015a yuting liu 2026-12-23  880   * Must be called with blocked_lock_lock held.
308df816c2015a yuting liu 2026-12-23  881   */
308df816c2015a yuting liu 2026-12-23  882  static bool locks_may_be_blocked(struct file_lock_core *blocker,
308df816c2015a yuting liu 2026-12-23  883  				 struct file_lock_core *waiter)
308df816c2015a yuting liu 2026-12-23  884  {
308df816c2015a yuting liu 2026-12-23  885  	struct file_lock_core *flc;
308df816c2015a yuting liu 2026-12-23  886  	unsigned char flags = blocker->flc_blocked_flags;
308df816c2015a yuting liu 2026-12-23  887  
308df816c2015a yuting liu 2026-12-23 @888  	lockdep_assert_held(&blocked_lock_lock);
308df816c2015a yuting liu 2026-12-23  889  
308df816c2015a yuting liu 2026-12-23  890  	/* Two read locks never conflict. */
308df816c2015a yuting liu 2026-12-23  891  	if (waiter->flc_type != F_WRLCK && !(flags & FLC_BLOCKED_WRITER))
308df816c2015a yuting liu 2026-12-23  892  		return false;
308df816c2015a yuting liu 2026-12-23  893  
308df816c2015a yuting liu 2026-12-23  894  	if (flags & FLC_BLOCKED_MIXED)
308df816c2015a yuting liu 2026-12-23  895  		return true;
308df816c2015a yuting liu 2026-12-23  896  
308df816c2015a yuting liu 2026-12-23  897  	/* Every request on the list has the owner of the first one. */
308df816c2015a yuting liu 2026-12-23  898  	flc = list_first_entry(&blocker->flc_blocked_requests,
308df816c2015a yuting liu 2026-12-23  899  			       struct file_lock_core, flc_blocked_member);
308df816c2015a yuting liu 2026-12-23  900  	return !locks_same_owner(flc, waiter);
308df816c2015a yuting liu 2026-12-23  901  }
308df816c2015a yuting liu 2026-12-23  902  
308df816c2015a yuting liu 2026-12-23  903  /*
308df816c2015a yuting liu 2026-12-23  904   * Record @waiter, which was just added to the ->flc_blocked_requests list of
308df816c2015a yuting liu 2026-12-23  905   * @blocker, in the summary of that list.
308df816c2015a yuting liu 2026-12-23  906   *
308df816c2015a yuting liu 2026-12-23  907   * Must be called with blocked_lock_lock held.
308df816c2015a yuting liu 2026-12-23  908   */
308df816c2015a yuting liu 2026-12-23  909  static void locks_note_blocked(struct file_lock_core *blocker,
308df816c2015a yuting liu 2026-12-23  910  			       struct file_lock_core *waiter)
308df816c2015a yuting liu 2026-12-23  911  {
308df816c2015a yuting liu 2026-12-23  912  	struct file_lock_core *flc;
308df816c2015a yuting liu 2026-12-23  913  
308df816c2015a yuting liu 2026-12-23 @914  	lockdep_assert_held(&blocked_lock_lock);
308df816c2015a yuting liu 2026-12-23  915  
308df816c2015a yuting liu 2026-12-23  916  	if (waiter->flc_type == F_WRLCK)
308df816c2015a yuting liu 2026-12-23  917  		blocker->flc_blocked_flags |= FLC_BLOCKED_WRITER;
308df816c2015a yuting liu 2026-12-23  918  
308df816c2015a yuting liu 2026-12-23  919  	if (blocker->flc_blocked_flags & FLC_BLOCKED_MIXED)
308df816c2015a yuting liu 2026-12-23  920  		return;
308df816c2015a yuting liu 2026-12-23  921  
308df816c2015a yuting liu 2026-12-23  922  	/* @waiter is the only request on the list: start the summary anew. */
308df816c2015a yuting liu 2026-12-23  923  	flc = list_first_entry(&blocker->flc_blocked_requests,
308df816c2015a yuting liu 2026-12-23  924  			       struct file_lock_core, flc_blocked_member);
308df816c2015a yuting liu 2026-12-23  925  	if (flc != waiter && !locks_same_owner(flc, waiter))
308df816c2015a yuting liu 2026-12-23  926  		blocker->flc_blocked_flags |= FLC_BLOCKED_MIXED;
308df816c2015a yuting liu 2026-12-23  927  }
308df816c2015a yuting liu 2026-12-23  928  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585057;
	b=AdNqBazClcDnE/M5xTyqSOJT6yxYe4R6REy0KI6a2AejJlTjzjt9HsWbp6jNfGg2y31+
	 VeoPHNDRIT5zx8+o+jZhZLJrpr4sqSAWUL9z6E/XoM9CTTP4ZYRRCDBj31mzggSodjtR2
	 6XqhAPedEhMRyljBKKYyN9loHG/5OPN3EO5OP0OHrNLy7AxnzPYAFo98IpUY6ED2CKvjX
	 PtKDqW6u7Fmmp35bfavSb9/fe8kcMIGjQ/Pg504zbCPDlLJ0j2OdRNMCFA48f8kEh9AgU
	 KuzXfLw7cLsuEToLT3RU+4FhTtjT2+gZgoj5VK3IM0b/T4aZi46ZTlALSn7NSaTIpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pBJmZPyCDiUi3zvortIh3mYd1DrPV+3Ck1W3pnRbucg=;
	b=iEU982YrTtWBdtDFwwYpUhBjU3M5wu9E5sXB1ALnBmzgimrWGhcrE2lblECoNDj38np2
	 tsAoifFBmwDAPMd0SwVP74SdV+m3T/h0sYBq/XB/NwNlZpsoeJ9r3Sz/1Mbs4KeGR571F
	 THJM6ELeFk4sHRrmIbap72HpXARmzy5DE5AIAWI2TJFOjGGJVkipCRyvtX/V8ZCiN+Bwm
	 /MwU87HQCYTzuK8ZACoULXfAMAsOsmWtN31SQdKztqGGjrj5suCdywiyPuF6Czh1dvSDD
	 HL+ekBnu13xAsJorq86WqVimDK+UGnZErdamKOuF3x0hUgAn8+ud5Eb9TTxvn7jdQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMdQXIIk;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AD1606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 09:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AD1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMdQXIIk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797585056; x=1829121056;
  h=date:from:to:cc:subject:message-id;
  bh=pBJmZPyCDiUi3zvortIh3mYd1DrPV+3Ck1W3pnRbucg=;
  b=CMdQXIIkqIr2l9tkFHf9SakGJxyvapLTVlR3mCbCYeWsfPIyvSZpCUBd
   3rPoLUfKCcnuAJgQtw/uFq1TjbxIqfoOsIDqam4dLFUqS3gfFSUwWc3IT
   uH1r4mDcBV40XaH4wEoxpEuA0g4btCST5MQJ3fXVbAQ13YqfD/D6GCLb3
   +FzybaxH2NIipKiPJMRP2g4ZojIuUgs8YL0WleYi9Wsq3LY/qDZq+W3Xj
   d9gpe28hAbritnFC1325Oja26Ah48p5owJV2nwgcU94NufEqSO7R6qC0F
   bn1pGwfl75CVUOEwIUaqXVvwNAu0DWUnVlXPGX7aAFZl2Q62g/R7bEiZh
   Q==;
X-CSE-ConnectionGUID: tNfdpPV1S5e8pRlR5gmGvw==
X-CSE-MsgGUID: 0G2SkaoOT3uMPAuaMjyMWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6806916"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6806916"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:10:56 -0800
X-CSE-ConnectionGUID: GPsMBPG/R2yKmPpu3y+iqQ==
X-CSE-MsgGUID: GX9hi1O2SC2oCojVIOgJSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18035864"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 01:10:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeTzI-000000004Wh-2Zq1;
	Fri, 18 Dec 2026 09:10:52 +0000
Date: Fri, 18 Dec 2026 10:10:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [brauner-github:pr/4 32/55] fs/pipe.c:2452:1-7: preceding
 lock on line 2422
Message-ID: <20261218100950.DaywzYfq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christian Brauner <brauner@kernel.org>

tree:   https://github.com/brauner/linux.git pr/4
head:   19fbda961aba6e896c064cad84d6a73afe824f2b
commit: 16aad20c70694a3d6af9e47077750f45e9ab783f [32/55] pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: sparc64-randconfig-r2105-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218100950.DaywzYfq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218100950.DaywzYfq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/pipe.c:2452:1-7: preceding lock on line 2422

vim +2452 fs/pipe.c

542d0bb53bd67b2 Christian Brauner           2026-12-09  2411  
515c5046650d8f5 Luca Vizzarro               2023-02-01  2412  long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2413  {
16aad20c70694a3 Christian Brauner           2026-12-11  2414  	struct pipe_resize rs = { .resource = -1, .admin = -1 };
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2415  	struct pipe_inode_info *pipe;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2416  	long ret;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2417  
c73be61cede5882 David Howells               2020-01-14  2418  	pipe = get_pipe_info(file, false);
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2419  	if (!pipe)
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2420  		return -EBADF;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2421  
85f273a6a1e492a Kent Overstreet             2024-01-26 @2422  	mutex_lock(&pipe->mutex);
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2423  
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2424  	switch (cmd) {
d37d41666408102 Michael Kerrisk (man-pages  2016-10-11  2425) 	case F_SETPIPE_SZ:
16aad20c70694a3 Christian Brauner           2026-12-11  2426  		for (;;) {
542d0bb53bd67b2 Christian Brauner           2026-12-09  2427  			ret = pipe_shrink_wait(pipe, arg, file->f_flags & O_NONBLOCK);
542d0bb53bd67b2 Christian Brauner           2026-12-09  2428  			if (ret)
16aad20c70694a3 Christian Brauner           2026-12-11  2429  				goto out;
16aad20c70694a3 Christian Brauner           2026-12-11  2430  			ret = pipe_set_size(pipe, arg, &rs);
16aad20c70694a3 Christian Brauner           2026-12-11  2431  			if (ret || rs.bufs)
16aad20c70694a3 Christian Brauner           2026-12-11  2432  				break;
16aad20c70694a3 Christian Brauner           2026-12-11  2433  			__pipe_unlock(pipe);
16aad20c70694a3 Christian Brauner           2026-12-11  2434  			rs.bufs = pipe_alloc_ring(round_pipe_size(arg) >> PAGE_SHIFT);
16aad20c70694a3 Christian Brauner           2026-12-11  2435  			if (!rs.bufs)
16aad20c70694a3 Christian Brauner           2026-12-11  2436  				return -ENOMEM;
16aad20c70694a3 Christian Brauner           2026-12-11  2437  			mutex_lock(&pipe->mutex);
16aad20c70694a3 Christian Brauner           2026-12-11  2438  		}
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2439  		break;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2440  	case F_GETPIPE_SZ:
542d0bb53bd67b2 Christian Brauner           2026-12-09  2441  		ret = pipe_slots(pipe) * PAGE_SIZE;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2442  		break;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2443  	default:
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2444  		ret = -EINVAL;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2445  		break;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2446  	}
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2447  
542d0bb53bd67b2 Christian Brauner           2026-12-09  2448  	__pipe_unlock(pipe);
16aad20c70694a3 Christian Brauner           2026-12-11  2449  out:
16aad20c70694a3 Christian Brauner           2026-12-11  2450  	/* The old ring, or one that wasn't needed after all. */
16aad20c70694a3 Christian Brauner           2026-12-11  2451  	kfree(rs.bufs);
35f3d14dbbc5844 Jens Axboe                  2010-05-20 @2452  	return ret;
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2453  }
35f3d14dbbc5844 Jens Axboe                  2010-05-20  2454  

:::::: The code at line 2452 was first introduced by commit
:::::: 35f3d14dbbc58447c61e38a162ea10add6b31dc7 pipe: add support for shrinking and growing pipes

:::::: TO: Jens Axboe <jens.axboe@oracle.com>
:::::: CC: Jens Axboe <jens.axboe@oracle.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

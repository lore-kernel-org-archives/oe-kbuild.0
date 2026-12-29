Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522190;
	b=D1nOKLiuHnrusXWyQzCSGbUoR+9cQZTAw4k3pR0QTj5FwKXhXkGh3nMAy6q3CUajNSSO
	 ddQ32Zkp37YrE551bGnXMfzGndiTcfMlwUFFA0B/RfZgalCRgZ6GjbNZ6Z1mgRWlK41uL
	 abP1dxmGbUCunRmZwC8EHJvW6NQmZqZh39ewNFwXr5Dt1iMRKmVNt/3u0NB6azx5r6kjW
	 OPMgnUteHulpgu+aUAnNYzQdGpcKM8PgEmTZ2FbVRJOnOVOeRKuvoElwEIo4m1dPbm17j
	 E3WA8t+wB6M8mp/dwa3Q40E/wQK9s00zaAuDcHAT9thWbFQBZp8IFhASKBKGEaYdg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522190;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V4WsVGG5xKoZPsrAt3GT198X+EhM0X6CUfmsUzolzrk=;
	b=FUNT4Qc6dbs6N/SWyANv00Ul53KpOmBNvV/4FKy2Z2JDrbmN1KowUzJlEJZwREqdGWUF
	 JYN9ufoGTlswnqvmm9xyXF6JW477KRYeClBpvQRvVlJCe8iY01iFwYrLqYuWTta36r26o
	 H7vlynrrHkM5aevVTMJ4j7QnVsX4Y7IW/wpz1zbkvclcfIuIOdFV29Ch8nBazrtjpZdrw
	 aNFX97zouZIILBJ2FnenkLdWCMTnz91aMAj8CnAo/ifocx7hUNYAbr4r/uQ8GZnDvpQcH
	 lE7oHnFjeJ1WiWPPjHSNfQtHpWYJxFJK8ZuLt60aXxqpdQmsg8T89cA4NcjkkspCQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKcf3Ns0;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0A7606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 05:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKcf3Ns0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798522189; x=1830058189;
  h=date:from:to:cc:subject:message-id;
  bh=V4WsVGG5xKoZPsrAt3GT198X+EhM0X6CUfmsUzolzrk=;
  b=HKcf3Ns0N8BJYyQXTPnobFh7Ld7O0sjkdjRFHVsdmS75hUFwuENsuyOZ
   13t+pfQyVSo8W0+OOEM+KEi4HctqbS+pWJQXql/aADh0YUwe4zhhoE08V
   8oKVfRGotR2hWzEHOp+sDhJAhioWQM4z6giSvo3IetD8SK61MaMEkuQo7
   QU0SczN7vmB3qtcNRv5X+JD5izgBFggTfUbRQwM1vkylyHdkE3SF+9lL5
   ApdhXc1cNPpYwJneJ5PXqJw4Rsc8J8WPI1k++8hj3O0F3g5BNNR4WZL1Y
   wx0LD+3kypTIp69ezxOuWI4qzeMbHzZq8090mbXsDT4A3kTGlb2eENlzV
   A==;
X-CSE-ConnectionGUID: pe926JAuTJK2h6rNDONumA==
X-CSE-MsgGUID: d9ZlJxiJSF+8Y6JoryPoew==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7591799"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7591799"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 21:29:49 -0800
X-CSE-ConnectionGUID: 86tUv83NTx67OrdQvHq2Ng==
X-CSE-MsgGUID: hw1oia4PSIW6ULzkjj2HQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17204137"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 28 Dec 2026 21:29:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiPmL-0000000044p-1AXn;
	Tue, 29 Dec 2026 05:29:45 +0000
Date: Tue, 29 Dec 2026 06:28:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfsfh.c:822:1-26: fh_fill_pre_attrs() asserts
 &fhp->fh_dentry->d_inode->i_rwsem is held but lacks
 __must_hold(&fhp->fh_dentry->d_inode->i_rwsem); check prototype
Message-ID: <20261229062645.0rV8eT2M-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: NeilBrown <neil@brown.name>
CC: Chuck Lever <cel@kernel.org>
CC: Jeff Layton <jlayton@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: d8f3aa88e464e0ad05c42a704b51f77950438b13 nfsd: replace fh_fill_both_attrs() with fh_fill_post_noop()
date:   3 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 3 months ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229062645.0rV8eT2M-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d8f3aa88e464 ("nfsd: replace fh_fill_both_attrs() with fh_fill_post_noop()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229062645.0rV8eT2M-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfsfh.c:822:1-26: fh_fill_pre_attrs() asserts &fhp->fh_dentry->d_inode->i_rwsem is held but lacks __must_hold(&fhp->fh_dentry->d_inode->i_rwsem); check prototype

vim +822 fs/nfsd/nfsfh.c

fcb5e3fa012351f Chuck Lever 2021-12-24  807  
d8f3aa88e464e0a NeilBrown   2026-07-17  808  /**
d8f3aa88e464e0a NeilBrown   2026-07-17  809   * fh_fill_pre_attrs - Fill in pre-op attributes
d8f3aa88e464e0a NeilBrown   2026-07-17  810   * @fhp: file handle to be updated
d8f3aa88e464e0a NeilBrown   2026-07-17  811   *
d8f3aa88e464e0a NeilBrown   2026-07-17  812   * Post-op attrs are filled and pre-op attrs are copied
d8f3aa88e464e0a NeilBrown   2026-07-17  813   * from there.  The post-op attrs can later be replaced by
d8f3aa88e464e0a NeilBrown   2026-07-17  814   * fh_fill_post_attrs() or activated by fh_fill_post_noop().
d8f3aa88e464e0a NeilBrown   2026-07-17  815   *
d8f3aa88e464e0a NeilBrown   2026-07-17  816   * The inode must be locked.
d8f3aa88e464e0a NeilBrown   2026-07-17  817   *
d8f3aa88e464e0a NeilBrown   2026-07-17  818   * Returns: error from vfs_getattr() which must be checked.
d8f3aa88e464e0a NeilBrown   2026-07-17  819   */
d8f3aa88e464e0a NeilBrown   2026-07-17  820  __be32 __must_check fh_fill_pre_attrs(struct svc_fh *fhp)
d8f3aa88e464e0a NeilBrown   2026-07-17  821  {
d8f3aa88e464e0a NeilBrown   2026-07-17 @822  	lockdep_assert_held_write(&fhp->fh_dentry->d_inode->i_rwsem);
d8f3aa88e464e0a NeilBrown   2026-07-17  823  	return __fh_fill_pre_attrs(fhp);
d8f3aa88e464e0a NeilBrown   2026-07-17  824  }
d8f3aa88e464e0a NeilBrown   2026-07-17  825  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

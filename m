Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317933;
	b=EjwPPwYI5slVYSQbrggR1KkNEPIggjg4XgJcsennZ2vAhhl07EGJh9cm5GJLpeejVGvT
	 ialAgn2cnKQxk3E5Ed7m+PXdyI6Wc4Js2aQ7VFv+EuVq+w2uMwuRXgeSvBKPowEM0PbHU
	 5qHChgBmLDdCkOY//O/zXJTBZrWksZhqWa2DXaKklB8Hg8nuQ3p208nhLy/1PyMXF1DL9
	 qykfMDOYB8cP8lapwSzIShLfbIl8FoIHZpA9IYZ4osj+vdqlGgreqGXgkRNOje3OMA6KQ
	 MTmSGVvHJ+4P7306LKRRClw50P4vdM/A/1Ev0GLiwSVaTnGG7p1qK4rwGY9ARI0Txlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317933;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/IgPeEPmjcdjOtm9lxqVrKYzJ76mJTgxggqTjxS7OP0=;
	b=TUltbqfRNbg8tbZnbUUfV44Z0v930OkdRPRt9i5mWHI1PxRsU4kqzQZDZRWvy6oV7Ijo
	 88my4E0kJQuj/tZwk8JKujFUPj/5mFAXAILZm+XBMalXTp8I4BOWy6JthIIyzdDAtkGR0
	 FTk4NzDmaRXoUV89MzDpbObLPT/FB3Hx/NdURo0fXRDhM0IlGTdjnk/40q+9Jpbb2UG5R
	 xcDJvs6tYwSMzkx0bhDu4PbDYDZPt1zEDT5rWlqKfdtP8kDm8AP3R423ToYIdredwUyBM
	 I2zdUq7siR3gJP2G6kYYB1181PuWFIUFM2wJ1kRpaVMs66n9snKA2rMlwXfah2iUcAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQWCWNI+;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F0606A330
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445F0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQWCWNI+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317933; x=1827853933;
  h=date:from:to:cc:subject:message-id;
  bh=/IgPeEPmjcdjOtm9lxqVrKYzJ76mJTgxggqTjxS7OP0=;
  b=GQWCWNI+gsjO3mNQ5mLsz6/AXuDj0IuMezVWEFi5vuM181ZkkrFb8odO
   GWungNvMe2QbYU5Jfx0yQVmnys34i+HibH+RsNCq+S3uqHNs338IhGPFE
   CHjvoIry5FYe8O5Lfky00f6jGHU00m1vRt/xifAp2D/QB+pDjtY0zuqsG
   qF4NISS6JAUDo8DzY5l0bdhgyedkYGhFKdBjXjv+4IZQlOQcsfpuRDDzf
   qz6YaEPxeQBFt78MwG+nRBLvqCzJqbj6MmYIKPkmdBnqXJuVFEUtpzaMC
   6ctg4uUj7s+JSZl8+wL4D8LmdjBBW38HkQ+JDgdgSaU8P7zsMsxSJB0f8
   g==;
X-CSE-ConnectionGUID: D8GB61S/SXGPnk0wy8BSRQ==
X-CSE-MsgGUID: 84US1EvFRrWVeJXRWnmv3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5260613"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5260613"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:12:12 -0800
X-CSE-ConnectionGUID: D+HEbsoxREGVc3SBlNnRdg==
X-CSE-MsgGUID: PdxGRgT+R4GUOFhXp5LKPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13721156"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 09:12:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZALp-000000003qM-2F1n;
	Thu, 03 Dec 2026 17:12:09 +0000
Date: Thu, 03 Dec 2026 18:11:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/overlayfs/dir.c:94:32: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203180236.2fo9dbSe-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: NeilBrown <neil@brown.name>
CC: Christian Brauner <brauner@kernel.org>
CC: Jeff Layton <jlayton@kernel.org>
CC: Amir Goldstein <amir73il@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 7ab96df840e60eb933abfe65fc5fe44e72f16dc0 VFS/nfsd/cachefiles/ovl: add start_creating() and end_creating()
date:   1 year, 1 month ago
:::::: branch date: 16 hours ago
:::::: commit date: 1 year, 1 month ago
config: microblaze-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203180236.2fo9dbSe-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203180236.2fo9dbSe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7ab96df840e6 ("VFS/nfsd/cachefiles/ovl: add start_creating() and end_creating()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203180236.2fo9dbSe-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/overlayfs/dir.c: note: in included file:
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
>> fs/overlayfs/dir.c:94:32: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/dir.c:94:32: sparse:   also defined here
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
   fs/overlayfs/dir.c:374:47: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/dir.c:374:47: sparse:   also defined here
   fs/overlayfs/overlayfs.h:415:37: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:415:37: sparse:   also defined here
   fs/overlayfs/overlayfs.h:415:37: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:415:37: sparse:   also defined here
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
--
   fs/overlayfs/copy_up.c: note: in included file:
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
>> fs/overlayfs/copy_up.c:617:43: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/copy_up.c:617:43: sparse:   also defined here
   fs/overlayfs/overlayfs.h:406:54: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:406:54: sparse:   also defined here
   fs/overlayfs/copy_up.c:897:43: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/copy_up.c:897:43: sparse:   also defined here
--
>> fs/overlayfs/super.c:313:65: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/super.c:313:65: sparse:   also defined here
   fs/overlayfs/super.c: note: in included file:
   fs/overlayfs/overlayfs.h:415:37: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/overlayfs.h:415:37: sparse:   also defined here
   fs/overlayfs/super.c:630:56: sparse: sparse: Initializer entry defined twice
   fs/overlayfs/super.c:630:56: sparse:   also defined here

vim +94 fs/overlayfs/dir.c

e9be9d5e76e348 Miklos Szeredi 2014-10-24  86  
7ab96df840e60e NeilBrown      2025-11-13  87  static struct dentry *ovl_start_creating_temp(struct ovl_fs *ofs,
7ab96df840e60e NeilBrown      2025-11-13  88  					      struct dentry *workdir)
7ab96df840e60e NeilBrown      2025-11-13  89  {
7ab96df840e60e NeilBrown      2025-11-13  90  	char name[OVL_TEMPNAME_SIZE];
7ab96df840e60e NeilBrown      2025-11-13  91  
7ab96df840e60e NeilBrown      2025-11-13  92  	ovl_tempname(name);
7ab96df840e60e NeilBrown      2025-11-13  93  	return start_creating(ovl_upper_mnt_idmap(ofs), workdir,
7ab96df840e60e NeilBrown      2025-11-13 @94  			      &QSTR(name));
7ab96df840e60e NeilBrown      2025-11-13  95  }
7ab96df840e60e NeilBrown      2025-11-13  96  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

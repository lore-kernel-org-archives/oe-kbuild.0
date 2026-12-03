Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314751;
	b=c2da3loDfXQldRF5zwIltK39NF2lZxlwhzw3olh6ZUQg4c7vD+qeF8BkF4+Q3YzuOumh
	 YY86/AqaX2GaCWSJTe8TE1IVkZuoqCvaYUzHJreYbPWW6gYarVSstKSZYxTiB6+K8cugL
	 VPm8eyy3JBqNfQXNCPkSZ1cmVnIXKiRtKaJTakd83Hll6p7VD6QWURXPGYSxGg7vpqT03
	 RFpwOk0Vjga12pYbg9+63jVxVOebnDf7HIBBxQ/fTdMbPokSLB6qhEGgHLEc39gZ9utNX
	 zprl3vI6OJ65Psh3cxM3GZr6CfbeOJDMT6r1xi46LWYOHDzVJwoXhI4cCe5qi9hRQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0nPg2scPiqj9Om4PT/OCTYhUotznqs1OstRcwiol3fY=;
	b=U8WrwyHPcubpA/mOS1CkXkyc4nxPsL/N7Bs3G0jm21vzxxSQPXxfUTCE/2AmhyEmykcq
	 tKbNnQzqKZ0yPu1hXfUKzs0I21/hNhG9dwN4nTzfhU8Fqw07y22b1XhWhMeCdWnMfgpIO
	 kDN7ditr87Ui4w9D9imv7fsEMwrHpgK5x/zgNBBQqD0Izz3s1ShHwnyENyJ4K4I0grBqC
	 BVW86MOawBPbrmm9NVMfD8tXMUfq9pzsKnzjnfbkCtl5ytOKqZpvAm48a8u6FM7FsJqTu
	 ZFgSsg+8z3OgiQqPlQpdPyzP6qid4zNih1x2phBsXvguO62mpQzXDHd6jngepRdcNsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yli6h9v8;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EB0606A339
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EB0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yli6h9v8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796314752; x=1827850752;
  h=date:from:to:cc:subject:message-id;
  bh=0nPg2scPiqj9Om4PT/OCTYhUotznqs1OstRcwiol3fY=;
  b=Yli6h9v8CnaUR6hYmRWOU3jBxBhUwbhW9NLzINwBAVcf2m5e7W92I7+a
   YgeOYCy+9TbreuxGjf0h63i72YluEJtUi+hrHAkmKJQ6Erl+RAvp9FPte
   vDzKasz4Ie86h7wrBvw3aH0qMjmsmbLlHBJPM55IzJ/lE4JMCxsVkPCqf
   jNJvU/SrvvwhM68t90/HASB1OO+gw9o76DVoC9bK5aPbGeLC25AGa0jIn
   mWUYw1JKvubtzu9lTg8er+EAPOJIFCNoYyd5KmaNd7TTYuXPUj7ARpLF8
   QiSoomhAwRCE3nqIVxQrczjXGyrHutt3iQI21s3gGF8J+UvNjcRMeRanj
   w==;
X-CSE-ConnectionGUID: /vuh7UbGSWKNCsQFqPKOtg==
X-CSE-MsgGUID: na0NrmrLTEuvHj+4tZUmsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5195956"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5195956"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:11 -0800
X-CSE-ConnectionGUID: FBsw0yZsSECl1idlGw1GyA==
X-CSE-MsgGUID: 3mMiZFPMTyOy7mplZV2hNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15513414"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 08:19:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9WV-000000003p7-3MJI;
	Thu, 03 Dec 2026 16:19:07 +0000
Date: Thu, 03 Dec 2026 17:18:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/vfio/pci/qat/main.c:264:16: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203171331.JztpnYsP-lkp@intel.com>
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
TO: Vijay Sundar Selvamani <vijay.sundar.selvamani@intel.com>
CC: Alex Williamson <alex@shazbot.org>
CC: Suman Kumar Chakraborty <suman.kumar.chakraborty@intel.com>
CC: Giovanni Cabiddu <giovanni.cabiddu@intel.com>

Hi Vijay,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: aef50ed5b23918345478adf5224a059dfff87df1 vfio/qat: extend Kconfig dependencies for 420xx and 6xxx devices
date:   9 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 9 months ago
config: alpha-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203171331.JztpnYsP-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203171331.JztpnYsP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: aef50ed5b239 ("vfio/qat: extend Kconfig dependencies for 420xx and 6xxx devices")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203171331.JztpnYsP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/vfio/pci/qat/main.c:264:16: sparse: sparse: Initializer entry defined twice
   drivers/vfio/pci/qat/main.c:264:16: sparse:   also defined here
   drivers/vfio/pci/qat/main.c:355:16: sparse: sparse: Initializer entry defined twice
   drivers/vfio/pci/qat/main.c:355:16: sparse:   also defined here

vim +264 drivers/vfio/pci/qat/main.c

bb208810b1abf1c Xin Zeng       2024-04-26  250  
bb208810b1abf1c Xin Zeng       2024-04-26  251  /*
bb208810b1abf1c Xin Zeng       2024-04-26  252   * Allocate a file handler for user space and then save the migration data for
bb208810b1abf1c Xin Zeng       2024-04-26  253   * the device being migrated. If this is called in the pre-copy stage, save the
bb208810b1abf1c Xin Zeng       2024-04-26  254   * pre-configured device data. Otherwise, if this is called in the stop-copy
bb208810b1abf1c Xin Zeng       2024-04-26  255   * stage, save the device state. In both cases, update the data size which can
bb208810b1abf1c Xin Zeng       2024-04-26  256   * then be read from user space.
bb208810b1abf1c Xin Zeng       2024-04-26  257   */
bb208810b1abf1c Xin Zeng       2024-04-26  258  static struct qat_vf_migration_file *
bb208810b1abf1c Xin Zeng       2024-04-26  259  qat_vf_save_device_data(struct qat_vf_core_device *qat_vdev, bool pre_copy)
bb208810b1abf1c Xin Zeng       2024-04-26  260  {
bb208810b1abf1c Xin Zeng       2024-04-26  261  	struct qat_vf_migration_file *migf;
bb208810b1abf1c Xin Zeng       2024-04-26  262  	int ret;
bb208810b1abf1c Xin Zeng       2024-04-26  263  
bf4afc53b77aeaa Linus Torvalds 2026-02-21 @264  	migf = kzalloc_obj(*migf);
bb208810b1abf1c Xin Zeng       2024-04-26  265  	if (!migf)
bb208810b1abf1c Xin Zeng       2024-04-26  266  		return ERR_PTR(-ENOMEM);
bb208810b1abf1c Xin Zeng       2024-04-26  267  
bb208810b1abf1c Xin Zeng       2024-04-26  268  	migf->filp = anon_inode_getfile("qat_vf_mig", &qat_vf_save_fops,
bb208810b1abf1c Xin Zeng       2024-04-26  269  					migf, O_RDONLY);
bb208810b1abf1c Xin Zeng       2024-04-26  270  	ret = PTR_ERR_OR_ZERO(migf->filp);
bb208810b1abf1c Xin Zeng       2024-04-26  271  	if (ret) {
bb208810b1abf1c Xin Zeng       2024-04-26  272  		kfree(migf);
bb208810b1abf1c Xin Zeng       2024-04-26  273  		return ERR_PTR(ret);
bb208810b1abf1c Xin Zeng       2024-04-26  274  	}
bb208810b1abf1c Xin Zeng       2024-04-26  275  
bb208810b1abf1c Xin Zeng       2024-04-26  276  	stream_open(migf->filp->f_inode, migf->filp);
bb208810b1abf1c Xin Zeng       2024-04-26  277  	mutex_init(&migf->lock);
bb208810b1abf1c Xin Zeng       2024-04-26  278  
bb208810b1abf1c Xin Zeng       2024-04-26  279  	if (pre_copy)
bb208810b1abf1c Xin Zeng       2024-04-26  280  		ret = qat_vf_save_setup(qat_vdev, migf);
bb208810b1abf1c Xin Zeng       2024-04-26  281  	else
bb208810b1abf1c Xin Zeng       2024-04-26  282  		ret = qat_vf_save_state(qat_vdev, migf);
bb208810b1abf1c Xin Zeng       2024-04-26  283  	if (ret) {
bb208810b1abf1c Xin Zeng       2024-04-26  284  		fput(migf->filp);
bb208810b1abf1c Xin Zeng       2024-04-26  285  		return ERR_PTR(ret);
bb208810b1abf1c Xin Zeng       2024-04-26  286  	}
bb208810b1abf1c Xin Zeng       2024-04-26  287  
bb208810b1abf1c Xin Zeng       2024-04-26  288  	migf->qat_vdev = qat_vdev;
bb208810b1abf1c Xin Zeng       2024-04-26  289  
bb208810b1abf1c Xin Zeng       2024-04-26  290  	return migf;
bb208810b1abf1c Xin Zeng       2024-04-26  291  }
bb208810b1abf1c Xin Zeng       2024-04-26  292  

:::::: The code at line 264 was first introduced by commit
:::::: bf4afc53b77aeaa48b5409da5c8da6bb4eff7f43 Convert 'alloc_obj' family to use the new default GFP_KERNEL argument

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

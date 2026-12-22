Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935273;
	b=QWl0GA3nh2QsPvf7Rr6AJFfUg31GpctqoIN3/i5xfm/m5KsP89QUGDyvcsiSyeqO3DH/
	 xkNPSMLWMaF6MCESIkQGPOoPDXJgEvz5MlOKmqJjlbfb/UaIEcZj5MFkiLmgBM1BuZiOn
	 TYEblfI/AZbuJ/y2IPgail/ZjesZ2DMJrle4mpDs2ynKwXVELLQCVRtZgO5zQXVO1M47G
	 3APNuNvmLilA/rO1qbWrUMTt6L/f/waKuGdFkbh5lD1dNLKCk9QQc5HKK6IKjkAakuHaS
	 o8YURWzKMGW/6Yg7doOBe5D0VbQfuHddHpwmTpe2uXEmCFyqTpLh1baUCV3xOycH/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qAKCqCor9+E15C43SbaQ1EEGOCifguzkZsg2NTV9sMc=;
	b=cnErSK4irYHcAQupdxtdiDY230fNu9nlbvUGongnFtY45aXAMPgjsl/SSpP2QjYRVd9V
	 c6pgakYxsixvuhApvw/mGE9a/GE/nDMjVnnX0VEX7tetf4bgTLTMy58hMl/poN6DTbfQy
	 hO13hkuDohtYudj/1+Zd9LsY9VaATjYk1epdVls1B6bzoyUN+XH7Jj32i9ehUUUdZqQFK
	 hHgRlZPKhLJAUgiRRbOdL1APG6X//0fR4IZhPkqQY/J2OdlKvjwaLC6UFh9Zr24H4HeTk
	 8nHY4cZAZg25O5+6vX7Izb5CaReGTe0ntXF1R1uR2umV7p7AhdaYIwvQAL1Ocpzez/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gTuGlIr6;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8B7606A334
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 10:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gTuGlIr6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797935274; x=1829471274;
  h=date:from:to:cc:subject:message-id;
  bh=qAKCqCor9+E15C43SbaQ1EEGOCifguzkZsg2NTV9sMc=;
  b=gTuGlIr6bUz3gT6aX2DD3IHscuRIS4X7R4g2Yb5HTWNPWsNoI0Iuk5pR
   A9TlII3NGtHlL8uy6fmMPFqlqaNYtXsyVhyquxxNErIsNsBy6tRyC5D9S
   O2fgQQjZVIPHIQrtvQSW/mnN3pcOp/DUh3vYnVQuepSNSsAj41xuNjWJ9
   fAc2B6EDD6RQo01dchaHfI7crmlf+3FmGL8JhSxC5g1dD7VL+2S1bPKMB
   w6xYAJuMChCw2ZpVAEWRh0FPthlswmdkzMit7uwRtbEaOLYtObLpSuLQX
   BzkGgoukICrYss2vgBzoHJMxlbkBWjdOJyeptgClnegpiHWef3ZPmpD4Z
   A==;
X-CSE-ConnectionGUID: lPt5Kp9mRTqAIp75/8eb/A==
X-CSE-MsgGUID: IVfeq+1nTpGQSr672eXd0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6951569"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6951569"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:27:51 -0800
X-CSE-ConnectionGUID: +whOGdjcTxmMod6mc9pcoQ==
X-CSE-MsgGUID: WaUaNfmPS2aNp2Vnk3YHHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19100400"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 02:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfx5v-000000000mJ-2LPV;
	Tue, 22 Dec 2026 10:27:47 +0000
Date: Tue, 22 Dec 2026 11:26:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [brauner-github:pr/5 34/36] fs/tests/dcache_kunit.c:245:1-6:
 Missing call to dput() at line 254.
Message-ID: <20261222111835.vXybWhdf-lkp@intel.com>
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

tree:   https://github.com/brauner/linux.git pr/5
head:   eb8a364b29488e6a63f6aef32c418ab142672f59
commit: 9b80751ff02b403a83b29561efd8b0be84ea6314 [34/36] dcache: add KUnit tests for the reference count
:::::: branch date: 17 hours ago
:::::: commit date: 23 hours ago
config: arm-randconfig-r2103-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222111835.vXybWhdf-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261222111835.vXybWhdf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/tests/dcache_kunit.c:245:1-6: Missing call to dput() at line 254.

vim +245 fs/tests/dcache_kunit.c

9b80751ff02b403 Christian Brauner 2026-12-18  208  
9b80751ff02b403 Christian Brauner 2026-12-18  209  /*
9b80751ff02b403 Christian Brauner 2026-12-18  210   * Test that every way to take a reference increments the count by one and
9b80751ff02b403 Christian Brauner 2026-12-18  211   * that dput() decrements it by one.
9b80751ff02b403 Christian Brauner 2026-12-18  212   */
9b80751ff02b403 Christian Brauner 2026-12-18  213  static void dcache_test_count(struct kunit *test)
9b80751ff02b403 Christian Brauner 2026-12-18  214  {
9b80751ff02b403 Christian Brauner 2026-12-18  215  	struct vfsmount *mnt = test->priv;
9b80751ff02b403 Christian Brauner 2026-12-18  216  	struct dentry *dentry, *found;
9b80751ff02b403 Christian Brauner 2026-12-18  217  
9b80751ff02b403 Christian Brauner 2026-12-18  218  	dentry = dcache_test_create(test, mnt->mnt_root, "count", S_IFREG | 0600);
9b80751ff02b403 Christian Brauner 2026-12-18  219  	KUNIT_EXPECT_EQ(test, d_count(dentry), 1);
9b80751ff02b403 Christian Brauner 2026-12-18  220  	KUNIT_EXPECT_FALSE(test, d_dead(dentry));
9b80751ff02b403 Christian Brauner 2026-12-18  221  
9b80751ff02b403 Christian Brauner 2026-12-18  222  	KUNIT_EXPECT_PTR_EQ(test, dget(dentry), dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  223  	KUNIT_EXPECT_EQ(test, d_count(dentry), 2);
9b80751ff02b403 Christian Brauner 2026-12-18  224  
9b80751ff02b403 Christian Brauner 2026-12-18  225  	KUNIT_EXPECT_TRUE(test, dcache_test_get_rcu(dentry));
9b80751ff02b403 Christian Brauner 2026-12-18  226  	KUNIT_EXPECT_EQ(test, d_count(dentry), 3);
9b80751ff02b403 Christian Brauner 2026-12-18  227  
9b80751ff02b403 Christian Brauner 2026-12-18  228  	spin_lock(&dentry->d_lock);
9b80751ff02b403 Christian Brauner 2026-12-18  229  	dget_dlock(dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  230  	spin_unlock(&dentry->d_lock);
9b80751ff02b403 Christian Brauner 2026-12-18  231  	KUNIT_EXPECT_EQ(test, d_count(dentry), 4);
9b80751ff02b403 Christian Brauner 2026-12-18  232  
9b80751ff02b403 Christian Brauner 2026-12-18  233  	found = dcache_test_lookup(mnt->mnt_root, "count");
9b80751ff02b403 Christian Brauner 2026-12-18  234  	KUNIT_EXPECT_PTR_EQ(test, found, dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  235  	KUNIT_EXPECT_EQ(test, d_count(dentry), 5);
9b80751ff02b403 Christian Brauner 2026-12-18  236  
9b80751ff02b403 Christian Brauner 2026-12-18  237  	found = dget_parent(dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  238  	KUNIT_EXPECT_PTR_EQ(test, found, mnt->mnt_root);
9b80751ff02b403 Christian Brauner 2026-12-18  239  	dput(found);
9b80751ff02b403 Christian Brauner 2026-12-18  240  
9b80751ff02b403 Christian Brauner 2026-12-18  241  	found = d_find_any_alias(d_inode(dentry));
9b80751ff02b403 Christian Brauner 2026-12-18  242  	KUNIT_EXPECT_PTR_EQ(test, found, dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  243  	KUNIT_EXPECT_EQ(test, d_count(dentry), 6);
9b80751ff02b403 Christian Brauner 2026-12-18  244  
9b80751ff02b403 Christian Brauner 2026-12-18 @245  	found = d_find_alias(d_inode(dentry));
9b80751ff02b403 Christian Brauner 2026-12-18  246  	KUNIT_EXPECT_PTR_EQ(test, found, dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  247  	KUNIT_EXPECT_EQ(test, d_count(dentry), 7);
9b80751ff02b403 Christian Brauner 2026-12-18  248  
9b80751ff02b403 Christian Brauner 2026-12-18  249  	for (int i = 6; i >= 0; i--) {
9b80751ff02b403 Christian Brauner 2026-12-18  250  		dput(dentry);
9b80751ff02b403 Christian Brauner 2026-12-18  251  		if (i)
9b80751ff02b403 Christian Brauner 2026-12-18  252  			KUNIT_EXPECT_EQ(test, d_count(dentry), i);
9b80751ff02b403 Christian Brauner 2026-12-18  253  	}
9b80751ff02b403 Christian Brauner 2026-12-18 @254  }
9b80751ff02b403 Christian Brauner 2026-12-18  255  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

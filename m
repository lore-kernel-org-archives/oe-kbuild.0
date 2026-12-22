Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930227;
	b=NOS0HImRNktEcEqdYJI2Bpsl7ZBnNhy8g1gH5GM2J0i2BBeql4WnmlQStGY8R+MFniU8
	 2sd/PtbnRosHPOTNwmrUfoDCDwu9Qr9p/vaTf0N85iEy8LYpg5leJoszaRRMwC+MGs0o8
	 IehL6lBx7amSQxxVDuirVRfiyjYsdNkjZZKoWKbvXOrbsxhtKk1s9cTIbYWyHQNdm3mZl
	 74Rw8Aazs5MznI2q5abfpeLwo56lwer02e60mwE758rWu9bhOG49HP091B75Z+BBW7ReZ
	 SUSnZb4tofsS0nIlXaTKTzMb7r7QJrqwkug7JCc8G72IH1GT8c0CWHyVjBdp3+8qUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=F35vZA3gk231CQS9VE7pQeJGazqCI26ke6SGOb3fe3k=;
	b=0GEhAlafDBICN0gqHORz8afXAsNcPpXRdOz2ZZJZjxqOti2r/ndOqsnMUy6z8mDRpvIA
	 r+QJXSeutj2TlH6K4ulJ68GqSKIHd4gWfIyLbdZWAWux3x2aHbpJmMPqRKhuL9nGgCL8n
	 oKxVvWvtyV9F6HfQRbPbY6oOcypaynJfZHtFRM2wjuahuN769b6Eu08R96r4yyO0yNzqj
	 fd7wfl24kiUWKAG+Pk3HhAgTAiii0ZlQFkeV0kXpeYeN3M3m90SOG5A1ejDz2vQKarzQ0
	 7zfA1n/Se95+r6EKkld4qWDF9irC4ADfufB3n5zX8812ZCW3f/+ArgLr9SmGNlVxHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nhTP80vo;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D19606A333
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 09:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D19606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nhTP80vo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797930228; x=1829466228;
  h=date:from:to:cc:subject:message-id;
  bh=F35vZA3gk231CQS9VE7pQeJGazqCI26ke6SGOb3fe3k=;
  b=nhTP80vose5AEz+C9zu6YWZg1Lo7+g1rNnoe1d41QQsESKD1I2ZoFNP+
   n38fJXRDSN3T/hfkJGOU19cFUls9Nm3JXQcOyikbJovGDqxmK0ycn8AmE
   N7qt29lk5CM5QFLlsT9bC2usJYm3/qGPvRXmJcKZnj2ysqMS9MyFTUgpn
   aBS8iOht3oCXqbAdIqwM+xYPi0pjfQxMnTmXt0Du5vxBRkkbqNDeujl79
   nnlw85nynJywMVpgddSmNoIfQ1/2c6PWMXb7xfjmhe1JNtQTH+UVHZgpn
   1pm+xY3RWQbmPuvws6C1qIX9n7lN32m5wlS2rwUNPHY1MEuxFJf/BdpTd
   Q==;
X-CSE-ConnectionGUID: fphQwYTpQJO5liBLXZlsIA==
X-CSE-MsgGUID: 6eQm1dGoQeW7W5mjT51qyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7074514"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7074514"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:03:47 -0800
X-CSE-ConnectionGUID: t2KPR2M9Rc2zeBLj1Kskkw==
X-CSE-MsgGUID: qA7t4K0cTaOsFnyxHRaIIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18768963"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 01:03:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvmY-000000000k3-2RmT;
	Tue, 22 Dec 2026 09:03:42 +0000
Date: Tue, 22 Dec 2026 10:03:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [brauner-github:pr/5 34/36] fs/tests/dcache_kunit.c:601
 dcache_test_wrap() warn: we never enter this loop
Message-ID: <20261222095325.NEBAqHRn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christian Brauner <brauner@kernel.org>

tree:   https://github.com/brauner/linux.git pr/5
head:   eb8a364b29488e6a63f6aef32c418ab142672f59
commit: 9b80751ff02b403a83b29561efd8b0be84ea6314 [34/36] dcache: add KUnit tests for the reference count
:::::: branch date: 15 hours ago
:::::: commit date: 22 hours ago
config: m68k-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222095325.NEBAqHRn-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261222095325.NEBAqHRn-lkp@intel.com/

New smatch warnings:
fs/tests/dcache_kunit.c:601 dcache_test_wrap() warn: we never enter this loop
fs/tests/dcache_kunit.c:601 dcache_test_wrap() warn: unsigned 'i' is never less than zero.
fs/tests/dcache_kunit.c:601 dcache_test_wrap() warn: unsigned 'i' is never less than zero.

Old smatch warnings:
fs/tests/dcache_kunit.c:614 dcache_test_wrap() warn: we never enter this loop
fs/tests/dcache_kunit.c:614 dcache_test_wrap() warn: unsigned 'i' is never less than zero.
fs/tests/dcache_kunit.c:614 dcache_test_wrap() warn: unsigned 'i' is never less than zero.

vim +601 fs/tests/dcache_kunit.c

9b80751ff02b40 Christian Brauner 2026-12-18  581  
9b80751ff02b40 Christian Brauner 2026-12-18  582  /*
9b80751ff02b40 Christian Brauner 2026-12-18  583   * Test that the count doesn't wrap with more than 2^32 references. Taking
9b80751ff02b40 Christian Brauner 2026-12-18  584   * them one by one takes minutes on a debug kernel. So most of them are
9b80751ff02b40 Christian Brauner 2026-12-18  585   * added to the count directly and only the last ones are taken with dget().
9b80751ff02b40 Christian Brauner 2026-12-18  586   */
9b80751ff02b40 Christian Brauner 2026-12-18  587  static void dcache_test_wrap(struct kunit *test)
9b80751ff02b40 Christian Brauner 2026-12-18  588  {
9b80751ff02b40 Christian Brauner 2026-12-18  589  	struct vfsmount *mnt = test->priv;
9b80751ff02b40 Christian Brauner 2026-12-18  590  	/* This is zero on 32-bit where the test is skipped. */
9b80751ff02b40 Christian Brauner 2026-12-18  591  	const unsigned long many = (unsigned long)U32_MAX + 1;
9b80751ff02b40 Christian Brauner 2026-12-18  592  	const unsigned long added = many - 16;
9b80751ff02b40 Christian Brauner 2026-12-18  593  	struct dentry *dentry;
9b80751ff02b40 Christian Brauner 2026-12-18  594  	unsigned long i;
9b80751ff02b40 Christian Brauner 2026-12-18  595  
9b80751ff02b40 Christian Brauner 2026-12-18  596  	if (BITS_PER_LONG < 64)
9b80751ff02b40 Christian Brauner 2026-12-18  597  		kunit_skip(test, "needs a 64-bit count");
9b80751ff02b40 Christian Brauner 2026-12-18  598  
9b80751ff02b40 Christian Brauner 2026-12-18  599  	dentry = dcache_test_create(test, mnt->mnt_root, "wrap", S_IFREG | 0600);
9b80751ff02b40 Christian Brauner 2026-12-18  600  	atomic_long_add(added, &dentry->__d_count);
9b80751ff02b40 Christian Brauner 2026-12-18 @601  	for (i = added; i < many; i++)
9b80751ff02b40 Christian Brauner 2026-12-18  602  		dget(dentry);
9b80751ff02b40 Christian Brauner 2026-12-18  603  	KUNIT_EXPECT_EQ(test, d_count(dentry), many + 1);
9b80751ff02b40 Christian Brauner 2026-12-18  604  	KUNIT_EXPECT_FALSE(test, d_dead(dentry));
9b80751ff02b40 Christian Brauner 2026-12-18  605  
9b80751ff02b40 Christian Brauner 2026-12-18  606  	/* Make sure that the dentry is still treated as in use. */
9b80751ff02b40 Christian Brauner 2026-12-18  607  	d_delete(dentry);
9b80751ff02b40 Christian Brauner 2026-12-18  608  	KUNIT_EXPECT_TRUE(test, d_really_is_positive(dentry));
9b80751ff02b40 Christian Brauner 2026-12-18  609  	shrink_dcache_parent(mnt->mnt_root);
9b80751ff02b40 Christian Brauner 2026-12-18  610  	dcache_test_prune(mnt->mnt_sb);
9b80751ff02b40 Christian Brauner 2026-12-18  611  	KUNIT_EXPECT_EQ(test, d_count(dentry), many + 1);
9b80751ff02b40 Christian Brauner 2026-12-18  612  	KUNIT_EXPECT_EQ(test, atomic_read(&dcache_test_dentries), 1);
9b80751ff02b40 Christian Brauner 2026-12-18  613  
9b80751ff02b40 Christian Brauner 2026-12-18  614  	for (i = added; i < many; i++)
9b80751ff02b40 Christian Brauner 2026-12-18  615  		dput(dentry);
9b80751ff02b40 Christian Brauner 2026-12-18  616  	atomic_long_sub(added, &dentry->__d_count);
9b80751ff02b40 Christian Brauner 2026-12-18  617  	KUNIT_EXPECT_EQ(test, d_count(dentry), 1);
9b80751ff02b40 Christian Brauner 2026-12-18  618  	KUNIT_EXPECT_EQ(test, atomic_read(&dcache_test_dentries), 1);
9b80751ff02b40 Christian Brauner 2026-12-18  619  	dput(dentry);
9b80751ff02b40 Christian Brauner 2026-12-18  620  	KUNIT_EXPECT_EQ(test, atomic_read(&dcache_test_dentries), 0);
9b80751ff02b40 Christian Brauner 2026-12-18  621  }
9b80751ff02b40 Christian Brauner 2026-12-18  622  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

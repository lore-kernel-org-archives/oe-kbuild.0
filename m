Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317334;
	b=zDLT6+O8/pxunBeW56f0s+UaIK3DuqzZGG8RMZS6ia+jHnPcLXg+a0lSSG0W5XYs09X4
	 +7U0FrvtOG/8LaApsA807kq9itsbjYd6/9Bcg0k+doUI6M/6hRGc9N3LtMtpyII/yDZ3x
	 pkIRidMdDEMFGCqjNdZwGVsYuHAQfO93UPfL5KJRZXUHn+D46kw8iZejtdafp//IiNWmO
	 txdFJ7KUW+3hqy6Xgq1dxYYe09kojrAQ04MjlyGBf/6Jo3R/b2OuzJUtKydnhrMEM8JgS
	 SLUha96OC9vwpBCCXVrUL1ezfSoecFY4OEEDCoSt4bairJ39Ua8cjiXfp3lLZrT/FKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qbaxJnFQvj6pmKlY5DMbYWaNQQRDa2Mmb3JCE/83/dE=;
	b=BrUF/lGZr1hz2Efkl3p9chiA8uqlRlpjiS3tw1IvLzkk9i4xeFcd2LFWQWKW81N0F12+
	 xI6v05SYpyO9vDMvXVml3XQN/zCGL0sxWZpmrVI17/iPRhm80OguzWS5rYKrYfTrWI4XZ
	 DYS1JZWAU7WaiLnQDIw9Fj6ZjTis48FSEkVD9it32blt6A5nHIJXRvFZvO9IiFV4Elsjo
	 7PCQXGjAEFgAnZ6H4T3gKyr95tIGB1QdLmj/TBQmAhWzwmogJrzHSddkmCPqmx06nOMmh
	 31TrM4DzQua84A2hpTIjJ4BTVvnPzSNdiaMqVbw8fRPDdy2ADPnHkG40EwE5lQW8k0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GL8Th2ZQ;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5ED606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GL8Th2ZQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317334; x=1827853334;
  h=date:from:to:cc:subject:message-id;
  bh=qbaxJnFQvj6pmKlY5DMbYWaNQQRDa2Mmb3JCE/83/dE=;
  b=GL8Th2ZQWX8T3foFXyBqliWZ+phCa/0jMXaaG69KL77qXGu6u9yHA/gf
   zO31fRDLxzFmsG24azSkvzW3Hwcfh5ynHLE1O4hvnSJcioSQ5qWxx2BCF
   jl1lqDHevhsWZI5kWiCR3GBiZxRJmXVkAS6M7yZOQsYuT5qYn8Wjv6353
   vkClIUys6ZR6V2v9UF8WcY/ltWVVXqZ9N/27NUYZOLm1Y/2YJUtsIr57s
   wl2B1RZyn0lm06vXIBQ78MC+uut1xKbHoppEtAiRiPvuQFzvuRUNu1Yew
   v+fSmJmECXd/6SZNiHX7dAqUm/llib4BvtWPG9ejN1BJIrtSlhL/1E+s+
   A==;
X-CSE-ConnectionGUID: LxiRXojAQI6YQtTB2atuCA==
X-CSE-MsgGUID: DTwuEGTTRkS5vE0Et3JIJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5293208"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5293208"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:02:13 -0800
X-CSE-ConnectionGUID: LEc7es4URMyPppCoj+iMnQ==
X-CSE-MsgGUID: ZD6ksfQGROCfnXbyj1mHag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14053973"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 09:02:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAC9-000000003qB-1lqx;
	Thu, 03 Dec 2026 17:02:09 +0000
Date: Thu, 03 Dec 2026 18:01:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/ext4/extents-test.c:490:12: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203175727.04uGa9QP-lkp@intel.com>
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
TO: Ye Bin <yebin10@huawei.com>
CC: "Theodore Ts'o" <tytso@mit.edu>
CC: Jan Kara <jack@suse.cz>

Hi Ye,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 9e1b14320b154094bb2c1bee6d8c6cb851fc3215 ext4: fix extents-test.c is not compiled when EXT4_KUNIT_TESTS=M
date:   8 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203175727.04uGa9QP-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203175727.04uGa9QP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9e1b14320b15 ("ext4: fix extents-test.c is not compiled when EXT4_KUNIT_TESTS=M")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203175727.04uGa9QP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/ext4/extents-test.c:59:3: sparse: sparse: symbol 'k_ctx' was not declared. Should it be static?
>> fs/ext4/extents-test.c:490:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:491:12: sparse:   also defined here
   fs/ext4/extents-test.c:503:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:504:12: sparse:   also defined here
   fs/ext4/extents-test.c:516:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:517:12: sparse:   also defined here
   fs/ext4/extents-test.c:534:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:535:12: sparse:   also defined here
   fs/ext4/extents-test.c:547:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:548:12: sparse:   also defined here
   fs/ext4/extents-test.c:560:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:561:12: sparse:   also defined here
   fs/ext4/extents-test.c:581:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:582:12: sparse:   also defined here
   fs/ext4/extents-test.c:596:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:597:12: sparse:   also defined here
   fs/ext4/extents-test.c:611:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:612:12: sparse:   also defined here
   fs/ext4/extents-test.c:627:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:628:12: sparse:   also defined here
   fs/ext4/extents-test.c:642:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:643:12: sparse:   also defined here
   fs/ext4/extents-test.c:657:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:658:12: sparse:   also defined here
   fs/ext4/extents-test.c:680:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:681:12: sparse:   also defined here
   fs/ext4/extents-test.c:693:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:694:12: sparse:   also defined here
   fs/ext4/extents-test.c:706:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:707:12: sparse:   also defined here
   fs/ext4/extents-test.c:724:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:725:12: sparse:   also defined here
   fs/ext4/extents-test.c:739:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:740:12: sparse:   also defined here
   fs/ext4/extents-test.c:754:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:755:12: sparse:   also defined here
   fs/ext4/extents-test.c:777:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:778:12: sparse:   also defined here
   fs/ext4/extents-test.c:790:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:791:12: sparse:   also defined here
   fs/ext4/extents-test.c:803:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:804:12: sparse:   also defined here
   fs/ext4/extents-test.c:821:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:823:12: sparse:   also defined here
   fs/ext4/extents-test.c:835:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:837:12: sparse:   also defined here
   fs/ext4/extents-test.c:849:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:851:12: sparse:   also defined here
   fs/ext4/extents-test.c:871:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:872:12: sparse:   also defined here
   fs/ext4/extents-test.c:886:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:887:12: sparse:   also defined here
   fs/ext4/extents-test.c:901:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:902:12: sparse:   also defined here
   fs/ext4/extents-test.c:921:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:922:12: sparse:   also defined here
   fs/ext4/extents-test.c:936:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:937:12: sparse:   also defined here
   fs/ext4/extents-test.c:951:12: sparse: sparse: Initializer entry defined twice
   fs/ext4/extents-test.c:952:12: sparse:   also defined here

vim +490 fs/ext4/extents-test.c

cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  483  
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  484  static const struct kunit_ext_test_param test_split_convert_params[] = {
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  485  	/* unwrit to writ splits */
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  486  	{ .desc = "split unwrit extent to 2 extents and convert 1st half writ",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  487  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  488  	  .is_unwrit_at_start = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  489  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23 @490  	  .split_map = { .m_lblk = EXT_DATA_LBLK, .m_len = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  491  	  .nr_exp_ext = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  492  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  493  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  494  			       .is_unwrit = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  495  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  496  			       .ex_len = EXT_DATA_LEN - 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  497  			       .is_unwrit = 1 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  498  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  499  	{ .desc = "split unwrit extent to 2 extents and convert 2nd half writ",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  500  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  501  	  .is_unwrit_at_start = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  502  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  503  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  504  	  .nr_exp_ext = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  505  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  506  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  507  			       .is_unwrit = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  508  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  509  			       .ex_len = EXT_DATA_LEN - 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  510  			       .is_unwrit = 0 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  511  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  512  	{ .desc = "split unwrit extent to 3 extents and convert 2nd half to writ",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  513  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  514  	  .is_unwrit_at_start = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  515  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  516  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 2 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  517  	  .nr_exp_ext = 3,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  518  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  519  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  520  			       .is_unwrit = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  521  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  522  			       .ex_len = EXT_DATA_LEN - 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  523  			       .is_unwrit = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  524  			     { .ex_lblk = EXT_DATA_LBLK + 1 + (EXT_DATA_LEN - 2),
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  525  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  526  			       .is_unwrit = 1 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  527  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  528  
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  529  	/* writ to unwrit splits */
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  530  	{ .desc = "split writ extent to 2 extents and convert 1st half unwrit",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  531  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  532  	  .is_unwrit_at_start = 0,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  533  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  534  	  .split_map = { .m_lblk = EXT_DATA_LBLK, .m_len = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  535  	  .nr_exp_ext = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  536  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  537  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  538  			       .is_unwrit = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  539  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  540  			       .ex_len = EXT_DATA_LEN - 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  541  			       .is_unwrit = 0 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  542  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  543  	{ .desc = "split writ extent to 2 extents and convert 2nd half unwrit",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  544  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  545  	  .is_unwrit_at_start = 0,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  546  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  547  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  548  	  .nr_exp_ext = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  549  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  550  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  551  			       .is_unwrit = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  552  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  553  			       .ex_len = EXT_DATA_LEN - 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  554  			       .is_unwrit = 1 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  555  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  556  	{ .desc = "split writ extent to 3 extents and convert 2nd half to unwrit",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  557  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  558  	  .is_unwrit_at_start = 0,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  559  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  560  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 2 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  561  	  .nr_exp_ext = 3,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  562  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  563  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  564  			       .is_unwrit = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  565  			     { .ex_lblk = EXT_DATA_LBLK + 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  566  			       .ex_len = EXT_DATA_LEN - 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  567  			       .is_unwrit = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  568  			     { .ex_lblk = EXT_DATA_LBLK + 1 + (EXT_DATA_LEN - 2),
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  569  			       .ex_len = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  570  			       .is_unwrit = 0 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  571  	  .is_zeroout_test = 0 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  572  
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  573  	/*
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  574  	 * ***** zeroout tests *****
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  575  	 */
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  576  	/* unwrit to writ splits */
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  577  	{ .desc = "split unwrit extent to 2 extents and convert 1st half writ (zeroout)",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  578  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  579  	  .is_unwrit_at_start = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  580  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  581  	  .split_map = { .m_lblk = EXT_DATA_LBLK, .m_len = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  582  	  .nr_exp_ext = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  583  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  584  			       .ex_len = EXT_DATA_LEN,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  585  			       .is_unwrit = 0 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  586  	  .is_zeroout_test = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  587  	  .nr_exp_data_segs = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  588  	  .exp_data_state = { { .exp_char = 'X', .off_blk = 0, .len_blk = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  589  			      { .exp_char = 0,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  590  				.off_blk = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  591  				.len_blk = EXT_DATA_LEN - 1 } } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  592  	{ .desc = "split unwrit extent to 2 extents and convert 2nd half writ (zeroout)",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  593  	  .type = TEST_SPLIT_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  594  	  .is_unwrit_at_start = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  595  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  596  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  597  	  .nr_exp_ext = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  598  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  599  			       .ex_len = EXT_DATA_LEN,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  600  			       .is_unwrit = 0 } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  601  	  .is_zeroout_test = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  602  	  .nr_exp_data_segs = 2,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  603  	  .exp_data_state = { { .exp_char = 0, .off_blk = 0, .len_blk = 1 },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  604  			      { .exp_char = 'X',
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  605  				.off_blk = 1,
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  606  				.len_blk = EXT_DATA_LEN - 1 } } },
cb1e0c1d1fad5b Ojaswin Mujoo 2026-01-23  607  	{ .desc = "split unwrit extent to 3 extents and convert 2nd half writ (zeroout)",
4dff18488fe22b Ojaswin Mujoo 2026-01-23  608  	  .type = TEST_SPLIT_CONVERT,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  609  	  .is_unwrit_at_start = 1,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  610  	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  611  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 2 },
4dff18488fe22b Ojaswin Mujoo 2026-01-23  612  	  .nr_exp_ext = 1,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  613  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  614  			       .ex_len = EXT_DATA_LEN,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  615  			       .is_unwrit = 0 } },
4dff18488fe22b Ojaswin Mujoo 2026-01-23  616  	  .is_zeroout_test = 1,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  617  	  .nr_exp_data_segs = 3,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  618  	  .exp_data_state = { { .exp_char = 0, .off_blk = 0, .len_blk = 1 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  619  			      { .exp_char = 'X', .off_blk = 1, .len_blk = EXT_DATA_LEN - 2 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  620  			      { .exp_char = 0, .off_blk = EXT_DATA_LEN - 1, .len_blk = 1 } } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  621  
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  622  	/* writ to unwrit splits */
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  623  	{ .desc = "split writ extent to 2 extents and convert 1st half unwrit (zeroout)",
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  624  	  .type = TEST_SPLIT_CONVERT,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  625  	  .is_unwrit_at_start = 0,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  626  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  627  	  .split_map = { .m_lblk = EXT_DATA_LBLK, .m_len = 1 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  628  	  .nr_exp_ext = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  629  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  630  			       .ex_len = EXT_DATA_LEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  631  			       .is_unwrit = 0 } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  632  	  .is_zeroout_test = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  633  	  .nr_exp_data_segs = 2,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  634  	  .exp_data_state = { { .exp_char = 0, .off_blk = 0, .len_blk = 1 },
4dff18488fe22b Ojaswin Mujoo 2026-01-23  635  			      { .exp_char = 'X',
4dff18488fe22b Ojaswin Mujoo 2026-01-23  636  				.off_blk = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  637  				.len_blk = EXT_DATA_LEN - 1 } } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  638  	{ .desc = "split writ extent to 2 extents and convert 2nd half unwrit (zeroout)",
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  639  	  .type = TEST_SPLIT_CONVERT,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  640  	  .is_unwrit_at_start = 0,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  641  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  642  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 1 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  643  	  .nr_exp_ext = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  644  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  645  			       .ex_len = EXT_DATA_LEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  646  			       .is_unwrit = 0 } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  647  	  .is_zeroout_test = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  648  	  .nr_exp_data_segs = 2,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  649  	  .exp_data_state = { { .exp_char = 'X', .off_blk = 0, .len_blk = 1 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  650  			      { .exp_char = 0,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  651  				.off_blk = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  652  				.len_blk = EXT_DATA_LEN - 1 } } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  653  	{ .desc = "split writ extent to 3 extents and convert 2nd half unwrit (zeroout)",
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  654  	  .type = TEST_SPLIT_CONVERT,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  655  	  .is_unwrit_at_start = 0,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  656  	  .split_flags = EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  657  	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = EXT_DATA_LEN - 2 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  658  	  .nr_exp_ext = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  659  	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  660  			       .ex_len = EXT_DATA_LEN,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  661  			       .is_unwrit = 0 } },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  662  	  .is_zeroout_test = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  663  	  .nr_exp_data_segs = 3,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  664  	  .exp_data_state = { { .exp_char = 'X', .off_blk = 0, .len_blk = 1 },
4dff18488fe22b Ojaswin Mujoo 2026-01-23  665  			      { .exp_char = 0,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  666  				.off_blk = 1,
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  667  				.len_blk = EXT_DATA_LEN - 2 },
4f5e8e6f012349 Ojaswin Mujoo 2026-01-23  668  			      { .exp_char = 'X',
4dff18488fe22b Ojaswin Mujoo 2026-01-23  669  				.off_blk = EXT_DATA_LEN - 1,
4dff18488fe22b Ojaswin Mujoo 2026-01-23  670  				.len_blk = 1 } } },
4dff18488fe22b Ojaswin Mujoo 2026-01-23  671  };
4dff18488fe22b Ojaswin Mujoo 2026-01-23  672  

:::::: The code at line 490 was first introduced by commit
:::::: cb1e0c1d1fad5bfad90d80c74ebdb53796d8a2db ext4: kunit tests for extent splitting and conversion

:::::: TO: Ojaswin Mujoo <ojaswin@linux.ibm.com>
:::::: CC: Theodore Ts'o <tytso@mit.edu>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

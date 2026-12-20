Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732773;
	b=JbF3mz7RPnHfWYI3CrbDdtesPVtY/d1S9WoceKAp+1yyJtUsUpzyDYRoZ6q5H1nyHEet
	 EQro9JLgmfyBfE7mykvoHVn9JLdBWdPlMt56cUTupBcOmcgP01juEcPkMlvEXwhJGN5wR
	 9+HxCllPAuD+7ZV3namlAxCSt08+WS2E9oyTSbLlFeZg5EOgTHsq4/izzUTc2IGfV6f58
	 FzPcU5pEvdVKdZWY9wswkUJtkchhEVL/JkBne4qtKmwqIlvBrvsesqtN/CAlsmefYQUkh
	 5VYTLJ1HxkcHE5HMa5LI9T7bcNRV8rY/yo4Sryw1RmkJkcdoPj4y8sk6RywXgHmhUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4xmVnjlPULsIMvHWF8g1YoxwG0gJ4T95YHvAvEGndPo=;
	b=baEoUxgjFdvOvxf/wzFn/to5ledVadE3XrPHzV7ZLeK4rcx+mXLIlg2NJCgg3BMgNNKD
	 BDGKmLhbV1CTHl9oHbAxiTZZe+59iKLKqIjU2+vomBO1BGih55hJ07BBEQEkfs0pWp4Th
	 NHBCXZhAx5o7xc0aw/BNiZtz2OnPeDsGd0qX2/vAS/YrS7RK7Js37n9sDRNDcNhVmI8YP
	 Ipg4cKAkKZ1gDNFnV/AAYbxwEyxLq97ZSTjQwteKCn+/enG+NOgV0Nxt/BqYKoG5T5YHq
	 A5AdrkuWN7YGnbCs7EY1r10ovoiaGtc+dMC1H8C45nACFDLCL1AaRMvtgkBd/J+srPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vgtojyn0;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBBC606A32F
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 02:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBBC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vgtojyn0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797732772; x=1829268772;
  h=date:from:to:cc:subject:message-id;
  bh=4xmVnjlPULsIMvHWF8g1YoxwG0gJ4T95YHvAvEGndPo=;
  b=Vgtojyn0pIo8bCgxFJNMOMW8A8aiUYpaSl+kMFAZG1Chuop6jXwGHt9k
   UUrUu51lXW3GQoTgfZZWMNcaiAXodYGBm8x7eXggZ2BcyD5fdyx/ZrKoe
   ps2UWS6FccIbhCdTHf8vknkW6bCVpKa+gtS4Y4VgAvjlelFMfCUpoDCB9
   nbIUFi52BxG4IC2VKkLDkEGTaqlJ9FamMBrW/iFLnVSVTcGER8WIwzcCZ
   C1gOrxO7Jlh2eKLizLEo7SA9FXIKLVDYy9mkqU76FZFJvxqDTr8J9GkUr
   z0pID9bUxYtaSsPuKTxHLxYw9R43gBWkgZoEI6SQVzpK2IplHaIQE+RR3
   g==;
X-CSE-ConnectionGUID: VkCz5lKcQhKuOmbJxDdOKw==
X-CSE-MsgGUID: AxyZF1gqRkaeoK4cjR2nmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6832658"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6832658"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 18:12:51 -0800
X-CSE-ConnectionGUID: T1NpN+X+TO2SZqnTZgzVJg==
X-CSE-MsgGUID: 1UuZc07vQP2FcxwqOb7j9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="9912227"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 19 Dec 2026 18:12:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf6Pn-000000005AX-2SeE;
	Sun, 20 Dec 2026 02:12:47 +0000
Date: Sun, 20 Dec 2026 03:12:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [cel:nfsd-testing 189/304]
 fs/nfsd/tests/nfsd_state_kunit.c:386:8-11: ERROR: reference preceded by free
 on line 383
Message-ID: <20261220031030.joFCuDPN-lkp@intel.com>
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
TO: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux nfsd-testing
head:   9eeac3cd2d0fb992dad333f5d4d1fc683c807ef1
commit: 7dd08e3594f83fbb421459707436eb63412ba4e7 [189/304] NFSD: Add KUnit tests for the random identifier generators
:::::: branch date: 8 hours ago
:::::: commit date: 6 days ago
config: x86_64-randconfig-2105-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220031030.joFCuDPN-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261220031030.joFCuDPN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/tests/nfsd_state_kunit.c:386:8-11: ERROR: reference preceded by free on line 383

vim +386 fs/nfsd/tests/nfsd_state_kunit.c

7dd08e3594f83f Chuck Lever 2026-11-10  358  
7dd08e3594f83f Chuck Lever 2026-11-10  359  static struct nfs4_cpntf_state *nfsd_cp_test_entry(struct kunit *test,
7dd08e3594f83f Chuck Lever 2026-11-10  360  						   struct nfsd_net *nn,
7dd08e3594f83f Chuck Lever 2026-11-10  361  						   struct list_head *parent,
7dd08e3594f83f Chuck Lever 2026-11-10  362  						   const clientid_t *owner,
7dd08e3594f83f Chuck Lever 2026-11-10  363  						   u32 key, u32 word)
7dd08e3594f83f Chuck Lever 2026-11-10  364  {
7dd08e3594f83f Chuck Lever 2026-11-10  365  	struct nfs4_cpntf_state *cps;
7dd08e3594f83f Chuck Lever 2026-11-10  366  	u32 k = key;
7dd08e3594f83f Chuck Lever 2026-11-10  367  	int ret;
7dd08e3594f83f Chuck Lever 2026-11-10  368  
7dd08e3594f83f Chuck Lever 2026-11-10  369  	/* Not kunit_kzalloc(): a successful revoke frees the entry. */
7dd08e3594f83f Chuck Lever 2026-11-10  370  	cps = kzalloc_obj(*cps);
7dd08e3594f83f Chuck Lever 2026-11-10  371  	KUNIT_ASSERT_NOT_NULL(test, cps);
7dd08e3594f83f Chuck Lever 2026-11-10  372  	cps->cp_p_clid = *owner;
7dd08e3594f83f Chuck Lever 2026-11-10  373  	cps->cp_stateid.cs_stid.si_opaque.so_clid.cl_boot = (u32)nn->boot_time;
7dd08e3594f83f Chuck Lever 2026-11-10  374  	cps->cp_stateid.cs_stid.si_opaque.so_clid.cl_id = word;
7dd08e3594f83f Chuck Lever 2026-11-10  375  	cps->cp_stateid.cs_stid.si_opaque.so_id = key;
7dd08e3594f83f Chuck Lever 2026-11-10  376  	cps->cp_stateid.cs_type = NFS4_COPYNOTIFY_STID;
7dd08e3594f83f Chuck Lever 2026-11-10  377  	refcount_set(&cps->cp_stateid.cs_count, 1);
7dd08e3594f83f Chuck Lever 2026-11-10  378  	list_add(&cps->cp_list, parent);
7dd08e3594f83f Chuck Lever 2026-11-10  379  	ret = idr_alloc_u32(&nn->s2s_cp_stateids, &cps->cp_stateid, &k, k,
7dd08e3594f83f Chuck Lever 2026-11-10  380  			    GFP_KERNEL);
7dd08e3594f83f Chuck Lever 2026-11-10  381  	if (ret) {
7dd08e3594f83f Chuck Lever 2026-11-10  382  		list_del(&cps->cp_list);
7dd08e3594f83f Chuck Lever 2026-11-10 @383  		kfree(cps);
7dd08e3594f83f Chuck Lever 2026-11-10  384  	}
7dd08e3594f83f Chuck Lever 2026-11-10  385  	KUNIT_ASSERT_EQ(test, 0, ret);
7dd08e3594f83f Chuck Lever 2026-11-10 @386  	return cps;
7dd08e3594f83f Chuck Lever 2026-11-10  387  }
7dd08e3594f83f Chuck Lever 2026-11-10  388  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117905;
	b=EBhwjCYYIwupvK2SPXI4j1vjrQNFSZrxkIULxKO6A1hgBxGFVdWzEj/pJ45tPaZgTlU1
	 KlRJ8RazfAUN/hf1ubmLKpi3uAG6CZmEjYOI/cds+4YpLhmb2XI7nOs1enYrs7xn7ekrN
	 HPUR7atg3pvOMVfywgh/o/Tnlfp7APTIs/gZhTBxrsGzQsQ++7dDxI7x6oy10C7AlT/S5
	 V/tR3S8SiEMMPBGyadltrnxBegDvfphSgSPByGxqR/sRqHF7TNxVx7CbeqMMcut0Th0TP
	 p1bIniG63w5RbaggdlG8Hl13pTJUMGvRYx0j1gUgtcVfJzqzSlyYg+WFmbMZsStvOWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hNp3KZ1uzSjtMO42fEX/xB1YAyeI1ctHLzGIIMk6eFw=;
	b=tSBmrNI45RJa/+DBHjBlrtsT5lws3yIR328bYO3hKHyXUNgFYz/8RXqnw7drBUhb0Jm6
	 hvl7CGNc67imZ+sDtWmtDTtUKCCSBhLHJ8ZsERV+axcNN57BPb9GfGvYbrK1RCjWWpERe
	 iHNRN5w2hPigp3gh2FQpQmbly+D+42pLhP5BAiFNpgDTbi2i/eSsHqdnZfQy+yVVCvWVG
	 9H/PkH+vATxPh5vu4HB54W7unhcHv2ISx4E/99g6pu3wFzuGoFxnqkF5K7D3abVWo2W+2
	 JYk7xgEl3phO+1qqO3RrkkslR/O+zD4JNzv0My203v7tyv+J8Ddkh0g+uGh0kH27vCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fABiovVt;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68739606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 13:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68739606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fABiovVt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798117904; x=1829653904;
  h=date:from:to:cc:subject:message-id;
  bh=hNp3KZ1uzSjtMO42fEX/xB1YAyeI1ctHLzGIIMk6eFw=;
  b=fABiovVt69YJC/eqxjVL2uAal0YDTWBgbIjeqpdAuugLO6StIgmbMw0P
   3ZC5Q16bGv0S/Bs9a9t9mlFBXhOYrqxT8zCjWToZaSJbp9FqgrBLpFKkk
   axuc76fU59Hjb4+cX9c1Tae6xNsnfVgxcv+bnm2+t6wl7HbeT+npqci8p
   +xxTCbXIumq8A8O/HVNkt5aXvz/nnfwpsumvFw1lwSWzp5DUTApdNpiA6
   QCiNO1BNfNgV3jRkoV2k/2OxgOQIiirfLLb1ieVuGrhuHQW0c7ujWWlto
   CS8eHSsChM6m+1VVyegkH1ETQyIrCljvY4V3Exjj2R46rmavuV2oPJTKo
   g==;
X-CSE-ConnectionGUID: TSVaPfSQSKGvtNFlVq6FJA==
X-CSE-MsgGUID: oxhDEvSvR86ZbgHrkMZUsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7201032"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7201032"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:07:04 -0800
X-CSE-ConnectionGUID: t/y2ixLSRFyZjafjrtCrkw==
X-CSE-MsgGUID: cgdEWAKtQIGlV1wZeCFIIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21189647"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 05:07:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgiX5-000000001qH-3mQU;
	Thu, 24 Dec 2026 13:06:59 +0000
Date: Thu, 24 Dec 2026 14:06:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c:6419:2-6:
 opportunity for str_read_write(read)
Message-ID: <20261224135628.Ua2BQMKo-lkp@intel.com>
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
TO: Philip Yang <Philip.Yang@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Felix Kuehling <felix.kuehling@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: ac363d38fc0e5e90f6f29038c81804ce2d809012 drm/amdgpu: UALink add debugfs selftest
date:   7 weeks ago
:::::: branch date: 10 hours ago
:::::: commit date: 7 weeks ago
config: um-randconfig-r2103-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224135628.Ua2BQMKo-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ac363d38fc0e ("drm/amdgpu: UALink add debugfs selftest")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261224135628.Ua2BQMKo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c:6775:2-34: opportunity for str_enable_disable(state == AMDGPU_IRQ_STATE_ENABLE)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c:6419:2-6: opportunity for str_read_write(read)
   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c:6478:2-6: opportunity for str_read_write(read)

vim +6419 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c

ac363d38fc0e5e9 Philip Yang 2026-04-07  6396  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6397  /*
ac363d38fc0e5e9 Philip Yang 2026-04-07  6398   * ualink_test_local_data - read or write the local ring buffer of a remote GPU
ac363d38fc0e5e9 Philip Yang 2026-04-07  6399   *
ac363d38fc0e5e9 Philip Yang 2026-04-07  6400   * The local ring buffer is partitioned per remote GPU, @remote_accel_id selects
ac363d38fc0e5e9 Philip Yang 2026-04-07  6401   * the interrupt ring that remote GPU writes to through its NPA mapping. Read it
ac363d38fc0e5e9 Philip Yang 2026-04-07  6402   * to see what the remote GPU wrote, write it to provide the data it reads.
ac363d38fc0e5e9 Philip Yang 2026-04-07  6403   */
ac363d38fc0e5e9 Philip Yang 2026-04-07  6404  int ualink_test_local_data(struct amdgpu_device *adev, u32 remote_accel_id,
ac363d38fc0e5e9 Philip Yang 2026-04-07  6405  			   void *data, u32 size, bool read)
ac363d38fc0e5e9 Philip Yang 2026-04-07  6406  {
ac363d38fc0e5e9 Philip Yang 2026-04-07  6407  	struct amdgpu_ualink_remote *remote = to_remote(adev);
ac363d38fc0e5e9 Philip Yang 2026-04-07  6408  	void *rb;
ac363d38fc0e5e9 Philip Yang 2026-04-07  6409  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6410  	if (!remote || !remote->rb_cpu_addr)
ac363d38fc0e5e9 Philip Yang 2026-04-07  6411  		return -EINVAL;
ac363d38fc0e5e9 Philip Yang 2026-04-07  6412  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6413  	if (size > AMDGPU_UALINK_RB_SIZE)
ac363d38fc0e5e9 Philip Yang 2026-04-07  6414  		return -EINVAL;
ac363d38fc0e5e9 Philip Yang 2026-04-07  6415  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6416  	rb = remote->rb_cpu_addr + ualink_test_local_rb_offset(remote_accel_id);
ac363d38fc0e5e9 Philip Yang 2026-04-07  6417  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6418  	dev_dbg(adev->dev, "%s local rb of remote %u at 0x%p size 0x%x\n",
ac363d38fc0e5e9 Philip Yang 2026-04-07 @6419  		read ? "read" : "write", remote_accel_id, rb, size);
ac363d38fc0e5e9 Philip Yang 2026-04-07  6420  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6421  	if (read)
ac363d38fc0e5e9 Philip Yang 2026-04-07  6422  		memcpy(data, rb, size);
ac363d38fc0e5e9 Philip Yang 2026-04-07  6423  	else
ac363d38fc0e5e9 Philip Yang 2026-04-07  6424  		memcpy(rb, data, size);
ac363d38fc0e5e9 Philip Yang 2026-04-07  6425  
ac363d38fc0e5e9 Philip Yang 2026-04-07  6426  	return 0;
ac363d38fc0e5e9 Philip Yang 2026-04-07  6427  }
ac363d38fc0e5e9 Philip Yang 2026-04-07  6428  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

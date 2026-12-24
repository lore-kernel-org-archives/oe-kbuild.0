Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131427;
	b=P1qCSbX6t0qntGKtDDeezV/gyG6bJmo0cAeahZOg2u2ytlEY7p1YTPt1UNOQEMpI41hh
	 rIK4WvUfEmSnjewVC6hTgsUePRDaBZ2fOWNcakMWENq9CKY8XwckZUAioLdwcxFwCvCa1
	 HlU4u7OUTauQhGCYBjuzByVi07w3ELMdrYhkVWYkHu39JF4k/y9m0IrYjehnNbIhXoxYN
	 f4eJhBiubh9Jcezesbr3CfMClHaoPXgRZgLdprx40xBNQ53C3GDsblkdoYxsRQg8m3Ij3
	 N3XiaCozXAZ1HOkb54FSJSN1KBu7Ekf3a9/3U/w5UVu58m0/pQg+8S0qrKbdrsfTejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wE2cfbkLdgd9hSmorsfu1Z/7MvStDB9m04+BNptvOIw=;
	b=m+RWALnPPJQMttNYOBVGZDsHOb6QZ4SpHkyA34cj1fxV2c5ZjrxwJQ62TRw4sMmezsla
	 C3bmKMNNzBZNOyWg3VhiD3mNDLcd8dav13quBAYTiKJD/sLEufkb+MIBFgvSv82P4GNTJ
	 tEKmFkjX/u04Cv2l9ssBhtU+KcXJll+fwG3rrjQEAlRjmWNWnan1EqkPIvV5NvKjR6BfS
	 3qIpKe16P/KjvBe77T+zUqO+lScWaxgQ8Hk9ccEMJOymsr5/7RvdgvpoJurA69dfnhc2m
	 hoCC2HTYh1TjbTOn6Ak0NBzFdWDvf6Qq/YdPnTTte9u7Irq5iGthDVW+1/Tqe9XTnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kO/6iOl/";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D64F606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 16:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D64F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kO/6iOl/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798131427; x=1829667427;
  h=date:from:to:cc:subject:message-id;
  bh=wE2cfbkLdgd9hSmorsfu1Z/7MvStDB9m04+BNptvOIw=;
  b=kO/6iOl/YmeI4JjefdTz0h/EONFg0MJ+W4yWmA8stKbQ+819pblkl7Hf
   OxhWPRm+3wSBMw5wt8quIVcOyBXdxLbWWWmiR7nAnaHAmslBt1uIEubS4
   RMVTnoXbru3b4xFA8jm2IFhZXc+NTygrOWN05hQcz/tiMRyL3OVk4PHCs
   E2TlXEINmHJEYqwRFhlwGQ2JpcaUHGMjFVE8fUnw/cDePyHxEdkG3IP5r
   7Z5eYNXuShDlQHbDp8lB4ew9RjdSN4F9W1RWyKxWIna/vCuVH2+jNMMrN
   k9/xky3/+5d6riAxNZiZUb7s+aSPEklcRP9ZqUNFhNPd+5KCLkasnefnu
   w==;
X-CSE-ConnectionGUID: WwypyIrHTEqEi++i5qJkvQ==
X-CSE-MsgGUID: it6F4v1STRyF35wQR/T8+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7261604"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7261604"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:57:06 -0800
X-CSE-ConnectionGUID: qdQEPakuQ3ib4t4fAJsjmQ==
X-CSE-MsgGUID: CWgil1vfS6mwNyTS05wF4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19587350"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 08:57:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgm7j-000000001uL-20DM;
	Thu, 24 Dec 2026 16:57:03 +0000
Date: Thu, 24 Dec 2026 17:56:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c:1333:4-22:
 opportunity for str_true_false(ring -> use_doorbell)
Message-ID: <20261224175106.rtGCHssQ-lkp@intel.com>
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
TO: Frank Min <Frank.Min@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Hawking Zhang <Hawking.Zhang@amd.com>
CC: Likun Gao <Likun.Gao@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 461bdf6ca72cfb85c18f0ac5c0a8750bc02db629 drm/amdgpu: Add sdma v8 ip block
date:   4 weeks ago
:::::: branch date: 14 hours ago
:::::: commit date: 4 weeks ago
config: um-randconfig-r2103-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224175106.rtGCHssQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 461bdf6ca72c ("drm/amdgpu: Add sdma v8 ip block")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261224175106.rtGCHssQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c:1333:4-22: opportunity for str_true_false(ring -> use_doorbell)

vim +1333 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c

461bdf6ca72cfb8 Frank Min 2026-04-13  1303  
461bdf6ca72cfb8 Frank Min 2026-04-13  1304  static int sdma_v8_0_sw_init(struct amdgpu_ip_block *ip_block)
461bdf6ca72cfb8 Frank Min 2026-04-13  1305  {
461bdf6ca72cfb8 Frank Min 2026-04-13  1306  	struct amdgpu_ring *ring;
461bdf6ca72cfb8 Frank Min 2026-04-13  1307  	int r, i;
461bdf6ca72cfb8 Frank Min 2026-04-13  1308  	struct amdgpu_device *adev = ip_block->adev;
461bdf6ca72cfb8 Frank Min 2026-04-13  1309  	uint32_t reg_count = ARRAY_SIZE(sdma_reg_list_8_0);
461bdf6ca72cfb8 Frank Min 2026-04-13  1310  	uint32_t *ptr;
461bdf6ca72cfb8 Frank Min 2026-04-13  1311  
461bdf6ca72cfb8 Frank Min 2026-04-13  1312  	/* SDMA trap event */
461bdf6ca72cfb8 Frank Min 2026-04-13  1313  	r = amdgpu_irq_add_id(adev, SOC_V2_0_IH_CLIENTID_GFX,
461bdf6ca72cfb8 Frank Min 2026-04-13  1314  			      GFX_13_0_1__SRCID__SDMA_TRAP,
461bdf6ca72cfb8 Frank Min 2026-04-13  1315  			      &adev->sdma.trap_irq);
461bdf6ca72cfb8 Frank Min 2026-04-13  1316  	if (r)
461bdf6ca72cfb8 Frank Min 2026-04-13  1317  		return r;
461bdf6ca72cfb8 Frank Min 2026-04-13  1318  
461bdf6ca72cfb8 Frank Min 2026-04-13  1319  	/* SDMA user fence event */
461bdf6ca72cfb8 Frank Min 2026-04-13  1320  	r = amdgpu_irq_add_id(adev, SOC_V2_0_IH_CLIENTID_GFX,
461bdf6ca72cfb8 Frank Min 2026-04-13  1321  			      GFX_13_0_1__SRCID__SDMA_FENCE,
461bdf6ca72cfb8 Frank Min 2026-04-13  1322  			      &adev->sdma.fence_irq);
461bdf6ca72cfb8 Frank Min 2026-04-13  1323  	if (r)
461bdf6ca72cfb8 Frank Min 2026-04-13  1324  		return r;
461bdf6ca72cfb8 Frank Min 2026-04-13  1325  
461bdf6ca72cfb8 Frank Min 2026-04-13  1326  	for (i = 0; i < adev->sdma.num_instances; i++) {
461bdf6ca72cfb8 Frank Min 2026-04-13  1327  		ring = &adev->sdma.instance[i].ring;
461bdf6ca72cfb8 Frank Min 2026-04-13  1328  		ring->use_doorbell = true;
461bdf6ca72cfb8 Frank Min 2026-04-13  1329  		ring->me = i;
461bdf6ca72cfb8 Frank Min 2026-04-13  1330  		ring->no_user_submission = adev->sdma.no_user_submission;
461bdf6ca72cfb8 Frank Min 2026-04-13  1331  
461bdf6ca72cfb8 Frank Min 2026-04-13  1332  		DRM_DEBUG("SDMA %d use_doorbell being set to: [%s]\n", i,
461bdf6ca72cfb8 Frank Min 2026-04-13 @1333  				ring->use_doorbell?"true":"false");
461bdf6ca72cfb8 Frank Min 2026-04-13  1334  
461bdf6ca72cfb8 Frank Min 2026-04-13  1335  		ring->doorbell_index =
461bdf6ca72cfb8 Frank Min 2026-04-13  1336  			(adev->doorbell_index.sdma_engine[i] << 1); // get DWORD offset
461bdf6ca72cfb8 Frank Min 2026-04-13  1337  
461bdf6ca72cfb8 Frank Min 2026-04-13  1338  		ring->vm_hub = AMDGPU_GFXHUB(0);
461bdf6ca72cfb8 Frank Min 2026-04-13  1339  		r = amdgpu_sdma_ring_init(adev, ring, i, "sdma%d", i);
461bdf6ca72cfb8 Frank Min 2026-04-13  1340  		if (r)
461bdf6ca72cfb8 Frank Min 2026-04-13  1341  			return r;
461bdf6ca72cfb8 Frank Min 2026-04-13  1342  	}
461bdf6ca72cfb8 Frank Min 2026-04-13  1343  
461bdf6ca72cfb8 Frank Min 2026-04-13  1344  	adev->sdma.supported_reset =
461bdf6ca72cfb8 Frank Min 2026-04-13  1345  		amdgpu_get_soft_full_reset_mask(&adev->sdma.instance[0].ring);
461bdf6ca72cfb8 Frank Min 2026-04-13  1346  	adev->sdma.supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
461bdf6ca72cfb8 Frank Min 2026-04-13  1347  
461bdf6ca72cfb8 Frank Min 2026-04-13  1348  	r = amdgpu_sdma_sysfs_reset_mask_init(adev);
461bdf6ca72cfb8 Frank Min 2026-04-13  1349  	if (r)
461bdf6ca72cfb8 Frank Min 2026-04-13  1350  		return r;
461bdf6ca72cfb8 Frank Min 2026-04-13  1351  	/* Allocate memory for SDMA IP Dump buffer */
461bdf6ca72cfb8 Frank Min 2026-04-13  1352  	ptr = kcalloc(adev->sdma.num_instances * reg_count, sizeof(uint32_t), GFP_KERNEL);
461bdf6ca72cfb8 Frank Min 2026-04-13  1353  	if (ptr)
461bdf6ca72cfb8 Frank Min 2026-04-13  1354  		adev->sdma.ip_dump = ptr;
461bdf6ca72cfb8 Frank Min 2026-04-13  1355  	else
461bdf6ca72cfb8 Frank Min 2026-04-13  1356  		DRM_ERROR("Failed to allocated memory for SDMA IP Dump\n");
461bdf6ca72cfb8 Frank Min 2026-04-13  1357  
461bdf6ca72cfb8 Frank Min 2026-04-13  1358  	switch (amdgpu_ip_version(adev, SDMA0_HWIP, 0)) {
461bdf6ca72cfb8 Frank Min 2026-04-13  1359  	case IP_VERSION(8, 0, 1):
461bdf6ca72cfb8 Frank Min 2026-04-13  1360  		if ((adev->sdma.instance[0].fw_version >= 7836028) && !adev->sdma.disable_uq)
461bdf6ca72cfb8 Frank Min 2026-04-13  1361  			adev->userq_funcs[AMDGPU_HW_IP_DMA] = &userq_mes_funcs;
461bdf6ca72cfb8 Frank Min 2026-04-13  1362  		break;
461bdf6ca72cfb8 Frank Min 2026-04-13  1363  	default:
461bdf6ca72cfb8 Frank Min 2026-04-13  1364  		break;
461bdf6ca72cfb8 Frank Min 2026-04-13  1365  	}
461bdf6ca72cfb8 Frank Min 2026-04-13  1366  
461bdf6ca72cfb8 Frank Min 2026-04-13  1367  	return r;
461bdf6ca72cfb8 Frank Min 2026-04-13  1368  }
461bdf6ca72cfb8 Frank Min 2026-04-13  1369  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

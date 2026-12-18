Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633250;
	b=e5j5+LpFCJmM2V6WrmeEJ2Cm+7CN5AIVnLDl/1AXULyXROrW7iFQpJoyccCO1cdaU24d
	 QdMkhnxc7PgNB9EY+ChMJzjIEp/QC45OPH6f9qzGFW2SdhZFokIov49ZImvVAR4ggWgAN
	 o8BB6YcLcLtcv+jDUbHzByJ1RoUzVBTbUZZ6R6aCed0bLqafxnlnD2jzTkZrSlcCCg3P8
	 3XVyXK1WyE1kSVD8JqMfdGtVENm2fONXn+mfB1SplnV+RphN0o/julUsGijSUf0p5Uu45
	 MbGXDdQnUBSGyDu7GLE/xHHHfE4rtq+wySLDqsOwWqr5+/yoaEgwk3OuLsJqBz37Xiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ekd2ZqajM2yXd20U4EeCfMgw4oiLB3IZuIVIptaEKX0=;
	b=xZEIVto1YqsOCWBJ7sHbEPCeZ+MrXSqNtNPZzSfHjDUgmXvy9GSWBp8R9Xzw43aNam9P
	 dAyulsGtiohJMLeINwc9gg+tlsHZHfsWLUV5xAkp387+oP7KvYK4e6jOy7n36KPeVpGu9
	 N3wN2yKE5UBS08GaLTI0JLqVruXnJgTmYfUIAI6VdCJlayrQJT2+lfVeYB8H/9wqtLy+G
	 9suVF8fuiENU2W9XH/qeQ4NMSvp11IG130v1shTN3wDiqYLGiiP/tFScVFi0S8qRijHUE
	 Cc8fe5bUWI5ceACRreaI7bBAaG5mh1toriav2feW+j7wRkaCE/5g34Lbq3zKPbDne4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b3vIeKVz;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8968B606A32E
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8968B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b3vIeKVz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633249; x=1829169249;
  h=date:from:to:cc:subject:message-id;
  bh=ekd2ZqajM2yXd20U4EeCfMgw4oiLB3IZuIVIptaEKX0=;
  b=b3vIeKVzTlQUuFK2OofdjNIDdPAUMnFTJY3b0kzTYWQ5ecTJnNeY4rPG
   UO6zE3pVnwhDUY34PwU3aGA12G5LkXR7cQKRUeTJW4r5CfXtoOE/U+7ND
   7wyx43fMJfr/KpAE0Gb5ZT3mEreEXhhGAsF0c66mxCYbwUdNE1ioDWYx1
   Fk0fGuwuKYQyfzsf3d//kAL5R7yuOANc1rD4fanK2yyiADGEK4hWfhMbU
   Fxb7hHa8BdvgWnk43abpH4t1k5j+Oi/+6PqXEtO+wQm31imEZ4yot+skl
   qEG3BRadPLZqH35BvvDAoZQytL8NCfSaF21wQQ4Y8xNuXMBtQlo8IGJXd
   w==;
X-CSE-ConnectionGUID: Rl+Y5FwWTdK1YRh+ZkphHA==
X-CSE-MsgGUID: 04/Nw3CDSH2m5qyG2KxOAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6725346"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6725346"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:34:09 -0800
X-CSE-ConnectionGUID: VwnfiEZ5SdSaxOtYmhSfjA==
X-CSE-MsgGUID: uye3/aNlQ/628nzLe9u0QQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18420583"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 14:34:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xegWb-000000004ib-2tGS;
	Fri, 18 Dec 2026 22:34:05 +0000
Date: Fri, 18 Dec 2026 23:33:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: 
 drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c:756:49-50:
 num_rmcm: first occurrence line 772, second occurrence line 774
Message-ID: <20261218232759.FSeyfQVF-lkp@intel.com>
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
TO: Rafal Ostrowski <rafal.ostrowski@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Sridevi Arvindekar <sridevi.arvindekar@amd.com>
CC: Chenyu Chen <chen-yu.chen@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f9a8dc781b306222ea9e46d9128d067befdded7b
commit: 8728be7e2305ac1b88cd5d9dc9c18909dc528ea5 drm/amd/display: Refactor RMCM into a separate module
date:   3 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 3 months ago
config: x86_64-randconfig-2101-20261216 (https://download.01.org/0day-ci/archive/20261218/20261218232759.FSeyfQVF-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8728be7e2305 ("drm/amd/display: Refactor RMCM into a separate module")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218232759.FSeyfQVF-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c:756:49-50: num_rmcm: first occurrence line 772, second occurrence line 774

vim +756 drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c

a3d3758b2ee159a Matthew Stewart 2026-05-17  749  
a3d3758b2ee159a Matthew Stewart 2026-05-17  750  static const struct dcn20_vmid_shift vmid_shifts = {
a3d3758b2ee159a Matthew Stewart 2026-05-17  751  	DCN20_VMID_MASK_SH_LIST(__SHIFT)};
a3d3758b2ee159a Matthew Stewart 2026-05-17  752  
a3d3758b2ee159a Matthew Stewart 2026-05-17  753  static const struct dcn20_vmid_mask vmid_masks = {
a3d3758b2ee159a Matthew Stewart 2026-05-17  754  	DCN20_VMID_MASK_SH_LIST(_MASK)};
a3d3758b2ee159a Matthew Stewart 2026-05-17  755  
a3d3758b2ee159a Matthew Stewart 2026-05-17 @756  static const struct resource_caps res_cap_dcn42b = {
a3d3758b2ee159a Matthew Stewart 2026-05-17  757  	.num_timing_generator = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  758  	.num_opp = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  759  	.num_dpp = 4,
a3d3758b2ee159a Matthew Stewart 2026-05-17  760  	.num_video_plane = 4,
a3d3758b2ee159a Matthew Stewart 2026-05-17  761  	.num_audio = 4,
a3d3758b2ee159a Matthew Stewart 2026-05-17  762  	.num_stream_encoder = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  763  	.num_dig_link_enc = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  764  	// .num_usb4_dpia = 6,
a3d3758b2ee159a Matthew Stewart 2026-05-17  765  	.num_hpo_dp_stream_encoder = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  766  	.num_hpo_dp_link_encoder = 2,
a3d3758b2ee159a Matthew Stewart 2026-05-17  767  	.num_pll = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  768  	.num_dwb = 1,
a3d3758b2ee159a Matthew Stewart 2026-05-17  769  	.num_ddc = 0,
a3d3758b2ee159a Matthew Stewart 2026-05-17  770  	.num_vmid = 16,
a3d3758b2ee159a Matthew Stewart 2026-05-17  771  	.num_mpc_3dlut = 2,
8728be7e2305ac1 Rafal Ostrowski 2026-08-04 @772  	.num_rmcm = 2,
a3d3758b2ee159a Matthew Stewart 2026-05-17  773  	.num_dsc = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17 @774  	.num_rmcm = 2,
a3d3758b2ee159a Matthew Stewart 2026-05-17  775  	.num_mpc = 4,
a3d3758b2ee159a Matthew Stewart 2026-05-17  776  	.num_aux = 3,
a3d3758b2ee159a Matthew Stewart 2026-05-17  777  };
a3d3758b2ee159a Matthew Stewart 2026-05-17  778  

:::::: The code at line 756 was first introduced by commit
:::::: a3d3758b2ee159a0985bc2f973a892200c2ab62b drm/amd/display: Add DCN42B DC resource files

:::::: TO: Matthew Stewart <matthew.stewart2@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

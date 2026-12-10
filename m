Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919030;
	b=j6rRMkOSVLIKs9+cHvd3ceFS7LacR/Qd4vLDCvA9Q087lsYqd46NUNCppDzeB7A64b+u
	 ApCU4vOxcbsiT0d+sJBcVS+9nAYkSO+16r0ivj8PECTOnleHDF/dlHBcL0m1O7n0EDYjY
	 otdXYhvtgLeFlStM58YenI/Cnxwnl+zhpFq6K0JZMJ86iYP/bz0+LPjYvM2siJ/Y//zC3
	 p4tiH5JPIVbhudctsWYEbYH4eVcCbN8mE5k9g+DPu6FbJ3g52hahc2bYrDeovaTcj39iw
	 6HuJxeiuiBGqZlX6crnzofHOEBCbwduirLwxAeUEJ9QcEIeoSW2EYV2Hh3iJKAuBjbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NJygQpRIXNyNdk4yXgc8ZJne3kKWGthi3CwPof+FlRE=;
	b=lBYV662AhvxuHBlC7+hsK/O1BvumunudCG1vBebbjdYbN5FJHSWTezEGZtHZnDM/VqGu
	 bYm3yV+jNO5iEZLjQeZwuWLquMsCNoaSzauuuemdbKfVtXF+07k0aSYQxOYwl5Q9/l3Cs
	 68GqNG6qhtioztpBx33522xs1Oo+JGwbOWAaJToefOPt7bT9q9yOR963h5Ip259+HhAWE
	 0jbK9B2+AGxI6/52Ze9/UfF+y4FZEQPwBdcf9VukAMXkSDe1znTQlf+C/dR9KDUzIDMvO
	 GqCvai5ceIOG+yRPpPUzPbjPsmdamf/GQQK5qCfPl/+q2LphksJUMmnzb0mzXIGtClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yne+JYFS;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEE4606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 16:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yne+JYFS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796919030; x=1828455030;
  h=date:from:to:cc:subject:message-id;
  bh=NJygQpRIXNyNdk4yXgc8ZJne3kKWGthi3CwPof+FlRE=;
  b=Yne+JYFSUpnknzMkmjzhOAh8N2xscorFN8fTzNs2DaxJldvCiDI5a02L
   CWv68I3UjFn6Spi9jy9gNvsIPUw9m2Ekd4rJeE0bEAo5LSWPFwASu58Rw
   eT3jJpxcq2T2YkCRPUkE259KWLLDPiSn5fim7KCCOglA4W4V5B/W5kPVX
   IwslUPoMIzfoMeEwLNIcz1SjTDcMo6kc8P1Znz9p5scUSM2L5F1hPKT0c
   DGKfei8yoqdXZDukM4O6rZgi9/xiPbtqXLt7IVgNn24YuZsIB0o3+2v85
   M/2PvewmDdLnRgqL8/hmb4BhqOCXe2LlUV4cj9C6PCsGUqr3m7QHjgB3p
   A==;
X-CSE-ConnectionGUID: 6cMqz8whTH+6eZrQVFXwdw==
X-CSE-MsgGUID: ZybGQ2bARfuhkfgekW/htQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5921575"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5921575"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:10:29 -0800
X-CSE-ConnectionGUID: y9huJAYPQomOhSMB9R9MSQ==
X-CSE-MsgGUID: TgRgR4CsSWujBSgWuV8jrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15836396"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 10 Dec 2026 08:10:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbgiw-000000001Zj-1FzN;
	Thu, 10 Dec 2026 16:10:26 +0000
Date: Thu, 10 Dec 2026 17:09:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6 6/6] undefined reference to
 `__kvm_nvhe___lshrti3'
Message-ID: <20261210170815.oroAHmpl-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   403443e0a004f22eaa6db1f8b31bf3d5f7557ffe
commit: 114bebe022eb61feb2f489efc6bc3161acb0ec0f [6/6] ANDROID: KVM: arm64: Add clock support in the nVHE hyp
:::::: branch date: 19 hours ago
:::::: commit date: 2 years, 10 months ago
config: arm64-randconfig-2004-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210170815.oroAHmpl-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210170815.oroAHmpl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210170815.oroAHmpl-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o: in function `__kvm_nvhe_trace_clock':
>> (.hyp.text+0x156cc): undefined reference to `__kvm_nvhe___lshrti3'
>> (.hyp.text+0x156cc): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `__kvm_nvhe___lshrti3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

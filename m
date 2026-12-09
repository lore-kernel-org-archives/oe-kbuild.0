Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782472;
	b=mYEGfPKI3dGcniqHUfUHuBUDppdL80IEsf2J51bl/j0mHvH8govnrIJb8B10g75ddheO
	 /rRA8LlXYjBjJDDXQFRKzrNYo9uAsNzkkSTWzV1UCYckJZSJTnWGyb2kOjwsJEnfcbCJ9
	 elKU8dMuFY6jpJ545w2HMrj5cCugJ9Ank3OGHNMEMSy70ldM1nS7rEuow+8U++xk6s8GS
	 oHBauzeFmZyadGIYBVPrwECeBnyXes27BWMUZTK4RNQuehX9RvNsE8HSmcQX09aJ7K0YM
	 jajvpifbOSrED2qNiJumKYmPXjq6bwI5xUwTqoJdLTitUFng5R1Yw51sx6bfBhsGk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782472;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uiTrDryl/n7QOjlB1Y1qEK+u3iAt3Iuz3OWb8XxGbsI=;
	b=bzUf9JxCVlklQZ3J9txowkyQ/0E1bXbspAc1NTfKsAkznoJfbpJdnFbH5kUfMJpB5i4g
	 l40tcnWcNad56ztFzUw/3m/ESrKJYNYgFcHvtUFNO4xnVusCqkJPAHAWOl1CHylgrO+Xh
	 UTucwmMU7z6tGL2VPopMof+21m0w65S5YIkInpjLBz4nZPC4UlHAtuyE+3+lNSPWr/DtL
	 rhlHfq+U6adW0fOLcKWDJ1ZQBs9xQEFKv47EuJAnni7Y91RJAmLLwjLf7LtohPX7Yt/Z6
	 dRjS2dIDQAQpP1IN3qrQLqsbLtB9N1MzadKnJqaS41zsraKhUisMIwAIrhUUBPg20Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cdaHxlVr;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914FB606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 02:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cdaHxlVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796782472; x=1828318472;
  h=date:from:to:cc:subject:message-id;
  bh=uiTrDryl/n7QOjlB1Y1qEK+u3iAt3Iuz3OWb8XxGbsI=;
  b=cdaHxlVrYGbULzicv5a+QX9lwlc3zQ8uJfu5hfSqCbtAh+s4YRFw+YkY
   UaEBf4OJziaEoDg6HNMLppGLcJUEp3zq3QG2UMRfh22O8HgHXH/yPEh2q
   uX1m2/HPOZdipsWHHGpfuEm85j/354PVUC2Rp/eqwg0LnDFLe+AnNNvQd
   bQbuNDn8MAVNffteK+1uYaDGz2d7mGmTRzKEoNSehiYESVAOCJki2nd/h
   xQWYr6pz2YFhuFHsN5qDWueyRVN99Fn2nJi43+YND/kDZbiSTjfhPY07D
   5n4YYsKkV6MpObvC0dCei7HiPB90nx03VXFvR1i3tv35AMoa7wXf/OXlx
   g==;
X-CSE-ConnectionGUID: W3GrK2iHTsmxjKfOznOz6w==
X-CSE-MsgGUID: 06e9f3U2QQKW5Hf/gMoY4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5670097"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5670097"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:14:32 -0800
X-CSE-ConnectionGUID: Xm6coPYrQL+SlKP6dmp82g==
X-CSE-MsgGUID: 83n0NI/wSm25Y1Bc51RaSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15170473"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 18:14:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb7CM-0000000018B-1yc7;
	Wed, 09 Dec 2026 02:14:26 +0000
Date: Wed, 09 Dec 2026 03:14:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [android-common:android14-kiwi-6.1 0/579]
 drivers/acpi/cppc_acpi.c:1687:13-14: WARNING opportunity for max()
Message-ID: <20261209030903.TyalEE3i-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

Hi Vincent,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   dc93e25746d7ef5b186183060a35b391a78a0984
commit: ff2a9c4029046a1b4bc64f47c7d248c056ba61f4 [0/579] cpufreq/cppc: Move and rename cppc_cpufreq_{perf_to_khz|khz_to_perf}()
:::::: branch date: 9 hours ago
:::::: commit date: 2 years, 1 month ago
config: x86_64-randconfig-2102-20261208 (https://download.01.org/0day-ci/archive/20261209/20261209030903.TyalEE3i-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261209030903.TyalEE3i-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/acpi/cppc_acpi.c:1687:13-14: WARNING opportunity for max()

vim +1687 drivers/acpi/cppc_acpi.c

ff2a9c4029046a1 Vincent Guittot 2023-12-11  1676  
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1677  /* Callback function used to retrieve the max frequency from DMI */
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1678  static void cppc_find_dmi_mhz(const struct dmi_header *dm, void *private)
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1679  {
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1680  	const u8 *dmi_data = (const u8 *)dm;
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1681  	u16 *mhz = (u16 *)private;
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1682  
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1683  	if (dm->type == DMI_ENTRY_PROCESSOR &&
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1684  	    dm->length >= DMI_ENTRY_PROCESSOR_MIN_LENGTH) {
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1685  		u16 val = (u16)get_unaligned((const u16 *)
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1686  				(dmi_data + DMI_PROCESSOR_MAX_SPEED));
ff2a9c4029046a1 Vincent Guittot 2023-12-11 @1687  		*mhz = val > *mhz ? val : *mhz;
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1688  	}
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1689  }
ff2a9c4029046a1 Vincent Guittot 2023-12-11  1690  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101756;
	b=ViNHD5n3lIQSeo040OEn4pXwwYBX6JVRMBylZ4s7++dtvRpbqkDgkLx/Q1aaObszLQET
	 q1YdjKCfD3lf9PELU+MRiYpKMaWKq7OGj0fDTZjOc5pETCY2xFN3cOUo6cADH5ExTVUo3
	 AumbVKjam4XIDjZq08gulMw598pqtgyc11je/nuqJshyBvuzWYgQmIChUHAOBFK8IbGgE
	 0eKkzFeejt4VsAypugg9Ee6S2xcmAvzO+ziNf7TKWQs8T/Kk7d339q2gyrUThcpZql+qN
	 VGpKsDu1bBHzYQNFga275i75cyqe8XI+SIRN/++fO/R3SRe+GPcUJzdbKK8nTf82q+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fyIy5pbgJkfCtZ53nLuJLhYT8THpUsvLD10kXLkyIBk=;
	b=eMoxcWzIS9N0WT9b4siGuM2H8C8bsO99rFTBwCvyDI9ahv2CiOKxv4w9o+gRxuglc5Zq
	 6aUJ+LYWEzdTPnpewqQhpx43kTLU1b3X5EvA0qc3jcCQ9UiBse97XEtwIfzR4JyQQH1jQ
	 PgsnESO8QWcrVo5ugrRRdT8fS1NlSxJDXJmfKROP4gpGj8DHsyeo4+DHt8Hy9XNlnauFa
	 y/uuVSKrZ1mC2rxyW5xnqgk2doSpBGXQjNhvpGEeVO8p6oS550VUuMTjRGrLeo/CRvlYk
	 tO+KW31miS5b3L6nzAUD90erXH5yuvTm117L3jzUkywWim/aodFt+MObtDuUnoCE4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PEHB/gDx";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B65606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 18:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEHB/gDx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101756; x=1828637756;
  h=date:from:to:cc:subject:message-id;
  bh=fyIy5pbgJkfCtZ53nLuJLhYT8THpUsvLD10kXLkyIBk=;
  b=PEHB/gDxpx/oTOMfp9vKJ9Ov983N4MrX7AOoitwU6QplrUzJo4v/YXUl
   7/1oAkfNKk1tAQkWi1z64uw+4QNclbjqOnvZY0mzrRMj1uRjV0a4U5T5+
   yHo18H9nynoQA4jUIK5a1gfFASUYfOU+tolZ6hJCr/G6kP7LoVWntBxCq
   rKTb+jGrR6rIE0h6xMB/ep2HO9LuTyb1/0tK3laUZ5kZ0yP8BV9jyWJ/j
   DLDqfUZLDvitX4zshDsp63FOc539zx8/QEVRMkvECGElNbjLRQYR59Wk5
   /4QLidYFXikh08jIIrkYio6/WsB/8/Kbg0EkoQDNpOngrZOZDfeY9DoFK
   w==;
X-CSE-ConnectionGUID: kpgFDQPRQd6uhOxJ8wp10g==
X-CSE-MsgGUID: KSDMt+/0TIC1sTIVBVMKGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6039668"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6039668"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:55:55 -0800
X-CSE-ConnectionGUID: N92e+5C8T72C9D00/5Ovww==
X-CSE-MsgGUID: qRtR7uIKQSaGxrdHf8JPGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17816295"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 12 Dec 2026 10:55:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcSG7-000000002Db-3zV4;
	Sat, 12 Dec 2026 18:55:51 +0000
Date: Sat, 12 Dec 2026 19:55:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android14-5.15 15/15]
 drivers/net/wireless/intel/ipw2x00/ipw2100.o: warning: objtool:
 ipw2100_irq_tasklet()+0x54b: unreachable instruction
Message-ID: <20261212195045.IpT5bSh8-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   459141ec46ff381030008432f4d068026bbf7681
commit: 36b32816fbab267611f073223f1b0b816ec5920f [15/15] cpu: Re-enable CPU mitigations by default for !X86 architectures
:::::: branch date: 20 hours ago
:::::: commit date: 2 years, 7 months ago
config: x86_64-randconfig-2000-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212195045.IpT5bSh8-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 058dc3571cffcca8bf8b60847ae74b09a2070f3d)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212195045.IpT5bSh8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212195045.IpT5bSh8-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/wireless/intel/ipw2x00/ipw2100.o: warning: objtool: ipw2100_irq_tasklet()+0x54b: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

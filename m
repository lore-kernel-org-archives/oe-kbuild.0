Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925157;
	b=jzPi0ha6uo5aoO9oN0w6peX3V8LpRqwrJ9IhltUKHukSN7KJ8T9kUHgEwrmzH4CHTaQ4
	 RWdfK++hKLfYKtCHmilggY0E6C/IViyX877psIpnwR5s6yYee8g3jvgbbehC2efPXEL2z
	 GE7ogajTF88lIhQt/UMgjIcDy5OHjTRmW+YDdJpMIZsSJ36NzaKJMZS+vL8J79alIwiZV
	 1Yx/4BZcXPyGE4q1b0aHB7JBG/WpQi1pdDSX1DyLeQUfdjduugdqzrgkggJ4XMrAwgpKI
	 qJIJLym8DBComuBD+8qtkLH7AFQRg6Dl0boopDtdxgD+WZan/Jwg4OJg4Ex8+aXyl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gF8isn3kEcVSAIVNsRv/t6M3fi3tp/O/8L3zkZFi7Gg=;
	b=uUlfssECvZegfwT/iDRlaZrp2LdNMxZ3qHQJx39uSYSjCuicIFJ2Wop+sPGcl5Fjw5Ag
	 pYu1PQKn0iJ1lt+Cx8OsNh1PATkY9TkHylnNgwyqCOWY7rqSFmCxirtwY0xEQSg3d+MFh
	 08eQjIqiKMXTbcJuyH6s6nvdG5LU6+sNda00PoKUM38vATEoteru+g1wDM8GW58huIv/k
	 N2vHr9eJ6Nt4m1Pdv4ZRcgzvnuo4SnKlieGxD9+neeVlEhKzZnW4xMILUqIzGgVv+OZtp
	 wBB293E6Jw0XtlPUChLtaZ7P8eDjhCg4EK4VH33uSFkL6GuNTvQJNx4TArsIBijj10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lt8lE6IG;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAAB606A6B4
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 17:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAAB606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lt8lE6IG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796925157; x=1828461157;
  h=date:from:to:cc:subject:message-id;
  bh=gF8isn3kEcVSAIVNsRv/t6M3fi3tp/O/8L3zkZFi7Gg=;
  b=Lt8lE6IGIT7dB73a5Dd5YXVpEG7eHk75wLc7DPoAmdUOQynEeZxRVbhb
   DnyjG2vF3efQM9KUAxS4lmnozIx2tJ5Cjbkh4brjjm4BZ3NFyjTOx3ILZ
   ChVE7nlGSCfHn936uJ4dlkK/W3hvwfuTLVC1KcR90GNLtaJ7EnbmWaC/P
   z9TL6UNy1PzdQgQPY5f2G1naElTpMOYrFA/B/7aUgVtS+OP0IbC5Esbyw
   hMfQR+E7DXVWFGMGZMn1RAXUpVgQmPpItUBFgeFYzcust5+QGgpBCsfeF
   e326CdFmNWrVMgNOfo1NA0PR5bkGgbIaEalANNLli9vm2+Q+QfvMiNoMp
   w==;
X-CSE-ConnectionGUID: ugOEKqTHQ2+B3ViG3OLkNA==
X-CSE-MsgGUID: AfnY1G6nTCuT49qNTnwQfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5853559"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5853559"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:52:31 -0800
X-CSE-ConnectionGUID: erkekDRTRgm0VdhBgXuvmA==
X-CSE-MsgGUID: cyTv30gFSJ+stoGUn6e2Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17600826"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 10 Dec 2026 09:52:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbiJf-000000001ap-37mF;
	Thu, 10 Dec 2026 17:52:27 +0000
Date: Thu, 10 Dec 2026 18:52:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android18-7.3-lts 2/2]
 Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml: error loading
 YAML: while scanning for the next token
Message-ID: <20261210184501.Q2yeUcuK-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml: error loading YAML: while scanning for the next token"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android18-7.3-lts
head:   cf2ff0a9c6084e8ca3089a1b3fd1b77f5d8f8b73
commit: 96037f2ecf866db1f12c311dcf673ad3d9671736 [2/2] ANDROID: dt-bindings: CMA support for Virtual Machines on Gunyah
:::::: branch date: 17 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210184501.Q2yeUcuK-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210184501.Q2yeUcuK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210184501.Q2yeUcuK-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml: error loading YAML: while scanning for the next token
   found character '\t' that cannot start any token
     in "Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml", line 45, column 1

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

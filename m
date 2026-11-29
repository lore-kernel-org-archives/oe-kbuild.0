Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954398;
	b=gsSxm618RutiTwyK51hwO5176olSqbPKfo3DBN3gFQKWSYf41WoXX0lQyZzhFoVA7zlB
	 6c/xmxDz9vwDFd3pRCX/KMjYExHpy4+V4YliAOh5aiIgq2mY3lpZxuAttPWUKTdfkY+Dm
	 TYUYCPbVF7nFO66bw4yhr+v++bAO858g2ZjsiP3ekZUlN67LduBbOWTT8ri4Sc5zyNp+5
	 SIzbs0pJBcvkuflAZgHFsIM5sYLjAKTnyiFgkvaPq9XMHvmA0PdbVx4KjK2oRfdX5AYq+
	 /x7Fsg12UigdNi4yxR1Sv5MtpBwiC2asU9iLKtrhWaxWWM/Z62l/IogyvCgd47NPDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RlierJoKYenhhP9bfBy0eZAO/5arZIlZ8nrGrfhR4QM=;
	b=pkWDfd3iioCNBO1Sr6ta1xOJhp8kJ0hOukMG5+scyZyoSyDhMImS/JIouuLiMVIgGG2/
	 JSPZoI9JZRLQqEfa9fG04bt0F9FJUcmRK3fHOl+MYTeXVfQatdTVai35PR1Q6O1pMBIgd
	 0rV7YOqNSBuIbXHHeFv04Bq8+WGQMakWgXJf6D42OmtUXY0bpN7MDCy8HaJJGeThq9sQf
	 YI98i55Rxj0K8d2ao1xeSk9WZ5BhGYceEP+UQbQ43uKjG+uPmbJLqQSQUS+O2Lc0LCLbx
	 GUi7hXmQlWalS47lMEcuibmzINPnlDa0AtO7m8dxuZXizdl14NYVXW0G1t+VnvwumdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TE4+2Dpg;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AB8606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 12:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AB8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TE4+2Dpg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795954398; x=1827490398;
  h=date:from:to:cc:subject:message-id;
  bh=4GiYDqCk5rKp0SFnOCN2PPKSP29YOHpAoqRcYUHXGu8=;
  b=TE4+2DpgOcBKFAlPdcFMXTW9ZV04v1bzKL73L4O4Ewy9LGYf8GSVEkHq
   HapXEBucRwuBDPk94AKvD7WcZ3xj47R7BojOkwUMwp8JedFiN0pbAwXx1
   Kp1JERvawGK6JaFHrt9U9OYZ5wJ/fZ//RoCwlmeRWRaD7Bc8aKB+HPGaZ
   kHBM27YkKVuckLilgOML+578ez4I8X+rXNcZVQMwxHQ8FsOfplBwNCLwx
   uXMCFpMgQ9xAK5lZ5ZFU/nFe8b9bIi1zIddCV/4tyWcSktldf+sgFZW1p
   tDk/IQd42YE+2Bp88iRjXHQs514E6fuDmCtHi+VBHWyC3mL72ygJnWvLU
   Q==;
X-CSE-ConnectionGUID: sQ2CRHsxTXaX9FmtxW6uMQ==
X-CSE-MsgGUID: 9YWdugyHSLOSDAzIlSj5sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4721966"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4721966"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:13:17 -0800
X-CSE-ConnectionGUID: fJEXbmVrSb2C/za+cgVzOQ==
X-CSE-MsgGUID: B8kXzt/5QYO3bdQGTLSvBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4240656"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 29 Nov 2026 04:13:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXdmM-0000000013Q-2dAd;
	Sun, 29 Nov 2026 12:13:14 +0000
Date: Sun, 29 Nov 2026 13:12:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xrp-ext 117/185] ld.lld: error: undefined symbol:
 bpf_stats_enabled_key
Message-ID: <20261129130422.GKbXUBJQ-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
:::::: branch date: 12 hours ago
:::::: commit date: 2 days ago
config: s390-randconfig-2000-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129130422.GKbXUBJQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129130422.GKbXUBJQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129130422.GKbXUBJQ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: bpf_stats_enabled_key
   >>> referenced by pci.c
   >>>               drivers/nvme/host/pci.o:(__jump_table+0x2f8) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

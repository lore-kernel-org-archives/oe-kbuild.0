Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090496;
	b=LuFbs0tFAjojXOe16fZa/Nejiy+89Zzec7SsXvfwvMCIrDmYp0RwIXn1P/6QAho+/oLh
	 sZZeS5LKqZmv7vFdAdu73RORWH6Kwc0IM227Lud3ae97PvV7niLwa/Vr3ZrGxtSvDo6cU
	 ygg/TTI9HmElME0Od6hsJaRK3OvyQI3XdRbyG8H3clB5m6rF7EaiIFOrwN14mUB4vahAK
	 pEv85vNPsGkjOu9AAv8/18k1Nrj130GDGMzvCLzo6GtJe19HnFp8HBL5yYyc5zySU0a9b
	 l8ZU/2kzYdoFgl1jdHcSm1MrTe440yd7f1yfSgBojyNQvmSSH62OR5ClCe/i1ULEY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=y4FcmxWqafBjSYursPx3v/LVGP2iBYMqNFWbjStNFnk=;
	b=SRvCrElFIt/ho0lgOGspHTwXkvc32BNx7is8LTgmuqQfYZt9c8W8wbL3esxxyFdJcJP2
	 945B7V7SbftvVqPxCRftwfkQdlAsbFlhoWbQGFwctl2BvmzDj07sUM+6D4lEMihceel8T
	 VXahca55/duz6UB99HVhVIMS9D4mAW+s1iok2K/ZVAEHo+3fWnHaMmDw2UYndAvAMZdxm
	 G9cG2rURWosIzXV1p8T+2IrIjGAFix9jrxM12eQeoxzN0wP0M8qnmkuuTGfzj0lafdwiy
	 QjAvh/9fvHtyFXnF5+loGNumj5V7i9qQ+0ZSc59JBAmn+2UIkRC4m3f/S2QfcXSiSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LDn6Gj7g;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AE6606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 05:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LDn6Gj7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798090495; x=1829626495;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=y4FcmxWqafBjSYursPx3v/LVGP2iBYMqNFWbjStNFnk=;
  b=LDn6Gj7gPVrebiF94kiK7UjRelhTvkfKrYuMZSMdwQF/W9IMxk6eupkn
   8kDTMNwprfcJ3Q06ZRHMkkDS+aY4yYsHXLRLRotJeHA+GMhXbP+BgwWdX
   RU/ztcGyRVFX7f5qStibv8wxPJCUG+LsU+3BPcvKX7D7wG0qT3G9ezIRS
   LPEawBQQnsEvdnRZSwfZnGvkf4IAMyZ89EcZsr7qFtFckw4hYOSQ368L9
   VqFHMpDO6OXi0BsByoNRLRMpP9iBpydg+3cmLyjGMp8ucrcK0vvchnHvb
   QNDY5+jlZ8H92p4wVY/1I7MiD5FNpSQa2LN34/W+av7oFrzdXt1aCVojc
   w==;
X-CSE-ConnectionGUID: Vv+arycDTsOQQRqiypKuvg==
X-CSE-MsgGUID: P3Bwf+UUQG2TEXrkWTpsGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7227296"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7227296"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 21:34:55 -0800
X-CSE-ConnectionGUID: W6yX1KE+Qu+s+h8JOAQBCw==
X-CSE-MsgGUID: aJmP5z6USQK8wwfCz6d48g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="20144523"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 21:34:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgbTY-000000001iB-0D5A;
	Thu, 24 Dec 2026 05:34:52 +0000
Date: Thu, 24 Dec 2026 06:34:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224063404.DRP7Q6M3-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
TO: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
TO: Carlos Maiolino <cem@kernel.org>
TO: linux-xfs@vger.kernel.org
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: mips-malta_kvm_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224063404.DRP7Q6M3-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224063404.DRP7Q6M3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224063404.DRP7Q6M3-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: fs/xfs/xfs.ko: symbol 'xfs_zoned_end_io' undefined!
>> ERROR: modpost: fs/xfs/xfs.ko: symbol 'xfs_open_zone_put' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

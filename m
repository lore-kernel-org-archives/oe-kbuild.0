Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089897;
	b=OuukD0KcO6t2DKQh/k0v6NsEZ3U5loTxjUNxTUUkowjXby7Y8LQyAj6MARnda3u9sFdj
	 53tckKcUpsYHrBHaSNDhS86Vjq/Bdv8+M4B30FExNSW4Aqfl+3WeABKUG0MakJDW1vLH3
	 9gf4igo0uUGIO4u4cSYhDaN2HFekT7+hbT94yrRsZd32hPjZmfza4rZhlr4fAdRXNq6x/
	 Nnpj/FbcVcgn4bdH2V++PIptFU9XpSEBLt/yXgTxYeFvhbHN+nHUhFSqr+Njw+YIJDNst
	 TZa19SpcftqYRSM5Uo5xnPmY347lCfh49CNAjZxB5VLQdZzJwPqOLj1jpq5vJ7Tg+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=zR6jLI/q59x2D57lMgj0GW6sFiDf/EjYKJYe+nq113U=;
	b=Gv+oTn8hdPm5a8i8DpArNF5bdJjHWBSgrcZ+oRGKMPpR3kbDNg7W3js/ebRq+E92bVfc
	 VFsNTSU2Jh65nUNzuSL/3MGTPE+nBNgGXkZW3bGcMMDUleY87cS4N/LL7kDzMJXB1HKgC
	 +29pQ/MmPYUZzKk10LJ5nQvceBcwxOiPZz9olIf9H/OVvJbpZEqby5fd7pvzo70iUhkzg
	 6duwueVq4V3R3enKLsBOpqXjwd/BRTJFnlavnP7nHB3BhydzsMxjfaSXLi0HlFjD4WlB7
	 JybaEuldcBlTrJTQpL//5rzq1PyJoJ5BUXb5wBtxeaQsZss+GcXeIzIon6k2i6U+G3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EeueD5xM;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1C3606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 05:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EeueD5xM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798089896; x=1829625896;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wrOzI4FywE0KjSX1CERlMccemQUbmKdxD2+aHC9XTiQ=;
  b=EeueD5xM+DlSkQ9nWpMz4UctzjXHMnr58dNP6VTdnKi3t28khGdhiVrU
   cOeVIX5ZHdDdjyCtiaNFU+GmpKZtoLFXbxytxDsDb2AncPCsxPHCKK9S7
   6pf/3urm6ICLBeUo6on4VApb0F8OnK6LYAUGDo/fIeosmje6iptfLntdH
   lvXnteVoFVk6UE1TwPW1PXOWJ0s8bEXAJWFJ6KzlyfvkqOz5x/4djqnw6
   rV5BdLllEjlb2j13orrwlOq55v4J5DC89SNK3p2oQfIBRZqX18fUPW70I
   4dXmcOQ0GleUY6TgXHFl8dzChqwesyCesjWLLXTrBiSNtlkqgWH2Batpg
   w==;
X-CSE-ConnectionGUID: lvRb1c3HT/+FAUOTmBlv9Q==
X-CSE-MsgGUID: 2kLRxStJTAGAZJedzgUTug==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="250593"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="250593"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 21:24:55 -0800
X-CSE-ConnectionGUID: qoMjo0WhSXW+3M7KwhJNAg==
X-CSE-MsgGUID: 8Mg1KaGhTR22BgN/rIE+wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19357523"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 21:24:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgbJr-000000001i3-3xu0;
	Thu, 24 Dec 2026 05:24:51 +0000
Date: Thu, 24 Dec 2026 06:24:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224061525.UDn3g54U-lkp@intel.com>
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
config: arm-randconfig-2004-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224061525.UDn3g54U-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224061525.UDn3g54U-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224061525.UDn3g54U-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_io':
   xfs_ioend.c:(.text+0x172): undefined reference to `xfs_open_zone_put'
>> arm-linux-gnueabi-ld: xfs_ioend.c:(.text+0x1b2): undefined reference to `xfs_zoned_end_io'
>> arm-linux-gnueabi-ld: xfs_ioend.c:(.text+0x1f6): undefined reference to `xfs_open_zone_put'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

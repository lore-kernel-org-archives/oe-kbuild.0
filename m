Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099145;
	b=Tax1Bb7OasbX8EtxTC0REyw7yPdSyil6M56lKQy5IrjUJHKDWA4XK5LOLLNGSJw7t7Vt
	 +q4NpDTiU91QCNgrijv0dJL6HFjXxOrXFxNiTwLn45dhQpslJMOoFpPbTNzeWgXo5jGdh
	 FnfKIdOmFBSRrWzAPo1HiKRX+wy2Fs7ud7zQ1N5u8j6iID2i5Rm2zL+nHIXlYveNVtR4P
	 3iw0zR1q0+WfR2Bq9U+RX24PhPoQ3KJF5pv2/bHYBd4TQLnZXzsYC0AX4KH8lSIRjJDH1
	 O2E80mT9qpRj4xYXb0ZOQd+TL+YNYf7qJ5ZySfr0fDt7OybjzsyV9Z1UZO/ZshKowdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099145;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=BMonI0W0d5XxM1XyTSdswVx6EUmwykBfMMgL/qqsMrQ=;
	b=o33lT14QjQ8c77rR4mCaVGcOvn1I9OIhD7OC2ZU024tFhxq9xNOntfMEBRI6UzsowRT8
	 KmIQsW00C0v39fzo8CvcX3JY5bBOUK7UwirHekGraJZYmbY44Th0ipaYFI/gOzFu3r0ah
	 ArKji5FYP6/VJkc1IK4EPzv/wRv2ClXeyHbCxiAuzyjRoNA10abdkKtXAesYYm+fU2JQR
	 VJMjQdLXQ3s4hyxU36i2G+PfBf7/EMlvfirfXcIBU0UxJ+ukH0V4+YQNytJSSmzpqg6YD
	 TsB9LRfwmzOHRlAsWnZCxq0Dw1UqEBWuS9CY/1wtRmLTbVZPTir35TjIix6zKxcryqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H3vxOVxx;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BED5606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 07:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H3vxOVxx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798099145; x=1829635145;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=BMonI0W0d5XxM1XyTSdswVx6EUmwykBfMMgL/qqsMrQ=;
  b=H3vxOVxxbMaHDIbQVyY6Hehfb83qwhc5WTktkXzof2EdJlbO3xTv4E8C
   XqQmPmGiLndPmTjs6pctnzjxpQFx5EjsTW1JsH4cvUk0ZpbgieJtTI36U
   dCH2+cXXriQof0bCFr2LDFVCpqYWXDSukBLoMwQPv++EwIgPt/kIw0HUO
   xAGTLD+incg7PN0f0E999Ui+/TImvtoGC3D8x1lN2kSRDtzPZsuJBn1DL
   mMZqC+JD4SQKO5JLjmudEIhP1TLHkx5eCiJrndwvNPz5TnOSsjD+tFN5N
   +h1GCGh9kL716dtgNb1lFWS1EOCTOc42f/f6aeqfPHwigIZWe37KpjhXO
   Q==;
X-CSE-ConnectionGUID: qPdHrs1cSKeT/sCB3MOrIQ==
X-CSE-MsgGUID: A+xZAjDhSzuX0t6K7+n9lg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7277745"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7277745"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 23:58:58 -0800
X-CSE-ConnectionGUID: TpSgjq64SreKGUoUw1KKDA==
X-CSE-MsgGUID: XCapNspMR7Oj84J6/k35SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19779960"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 23:58:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgdiw-000000001kj-1oNW;
	Thu, 24 Dec 2026 07:58:54 +0000
Date: Thu, 24 Dec 2026 08:58:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224085416.0g3LLSy8-lkp@intel.com>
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
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: powerpc-randconfig-2002-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224085416.0g3LLSy8-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224085416.0g3LLSy8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224085416.0g3LLSy8-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_ioend_write_zoned':
>> xfs_ioend.c:(.text+0x560): undefined reference to `xfs_open_zone_put'
>> powerpc-linux-ld: xfs_ioend.c:(.text+0x5c0): undefined reference to `xfs_zoned_end_io'
>> powerpc-linux-ld: xfs_ioend.c:(.text+0x628): undefined reference to `xfs_open_zone_put'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

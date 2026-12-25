Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164802;
	b=tlfThGEQBh1viCLmCQHfJiqUQM3iQafLh6T1ON5fn77qYZAaUcF41WCUh5t+6vax14Be
	 wBSqqyMrrmWiySZsdnzn0g00uVNmBFTQd6cxCGZTN308/Qt+vrErsn39co7GnV3A+g0f9
	 0h1UjHfXXuJflaLojeNEDantNa07IFUViQ2w46lDp9K5dQN5oKVOrGPWpNJHD3W39i8eJ
	 Zb/vk4nYZABx97U5Sxw8wAX/O2TWLA64XbmBdf58AfGILIW1YBjdTaPadMhUQLEZ79ZNl
	 a5J6nCN8eJY+eWywNq28CGc8jB4D1Svtfo9wTtiOQ/PPOfBBd/0LctmU93W1zEMcXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BE/ruxO/rcOtuX46EispYxx4s7iJggcrnNhCOK63XX0=;
	b=zc1wcQUpgADEFQwok7yMbvDboREIcmFnK4xM9ypYUxfNJn+GSD4ZdwMfZktl/AmK9ruC
	 xRvt4GWL/YyApSKBdxXiG7cZlhuX3HxmeG1Bhh6hk1CwYJMzEkMIMC7/YbLXU6PYxl9zS
	 baMRCnf3CAmvmuq3FRQnhfbLbiaAAW8Z+N8PcYbnuKSLtbW9UC3X1CvmK/nSsGdnMFxs2
	 TefbrLx6rpydDxPTKOD3uVXdclT6O7xZolwy3THiWKhnwM3UyEB/QzRBFQuAVlrgHFvcy
	 odfJBWJK/4T7azFtT4nqsGCm9KNpwZHrp7ES4cfS8dutqzZLVztO0dfisNP47Pn/9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYPKkwDi;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4156606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 02:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4156606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYPKkwDi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798164802; x=1829700802;
  h=date:from:to:cc:subject:message-id;
  bh=BE/ruxO/rcOtuX46EispYxx4s7iJggcrnNhCOK63XX0=;
  b=EYPKkwDiJ+xUqKdtv40X+sswRXto03YmGSUqSXOHZ+L5c3AdkmoJ1aSL
   87QkQxeXbGJKfVq82Bsi6Cr4M2rHpkQ+M9e9BAJrNppKhLyIrOX6CpvLW
   DUiCgbSDDNzmz34NjXAp7darh8XbHI13OIu9NRx2DwT4Rde5bqebg2rK7
   gALBYAZLdX0DC84Pn0Ii8IRoxvkM5cb0oTmXhUhlvWsJhljxgerOKXjY7
   IkPY92VuBHNa9J9Oh+WqfSrWhw33QDWxWjMurB2gRnsRkwWS2weURZKEj
   9Snd1Kk7u82PsdO6XXV5L5gVlloH1dKtQLN9sd+n51QROtIo1sF+PtE+w
   Q==;
X-CSE-ConnectionGUID: ZDLtwi6kQBixubkH1t58cA==
X-CSE-MsgGUID: 58Cp4EZ6RBCNK4Q9aAkgKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7191252"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7191252"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:13:21 -0800
X-CSE-ConnectionGUID: baO5UGXxTr2jB8TRPXE3/w==
X-CSE-MsgGUID: NwDQ1DUuTci40+pxOA52Kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21297850"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 18:13:20 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xguo2-0000000027z-0cw7;
	Fri, 25 Dec 2026 02:13:18 +0000
Date: Fri, 25 Dec 2026 03:12:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 33/84]
 arc-linux-ld: drivers/spi/spi-dw-core.c:770: undefined reference to
 `spi_mem_compat_dummy_nbytes'
Message-ID: <20261225030956.amtWGjNB-lkp@intel.com>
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
TO: Miquel Raynal <miquel.raynal@bootlin.com>

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: e9afd83c342cc120318521fb53f182df9b16e17e [33/84] spi: dw-core: Consume dummy cycles directly
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: arc-randconfig-r2110-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225030956.amtWGjNB-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225030956.amtWGjNB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225030956.amtWGjNB-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_mem_op':
   drivers/spi/spi-dw-core.c:770: undefined reference to `spi_mem_compat_dummy_nbytes'
>> arc-linux-ld: drivers/spi/spi-dw-core.c:770: undefined reference to `spi_mem_compat_dummy_nbytes'
   arc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_enh_mem_op':
   drivers/spi/spi-dw-core.c:747: undefined reference to `spi_mem_op_is_dtr'
>> arc-linux-ld: drivers/spi/spi-dw-core.c:747: undefined reference to `spi_mem_op_is_dtr'
   arc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_exec_mem_op':
   drivers/spi/spi-dw-core.c:778: undefined reference to `spi_mem_compat_dummy_nbytes'
   arc-linux-ld: drivers/spi/spi-dw-core.c:778: undefined reference to `spi_mem_compat_dummy_nbytes'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

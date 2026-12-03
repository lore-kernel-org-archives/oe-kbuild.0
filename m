Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313490;
	b=MX6IhrQP5QSHLveFB3GRS01MtxfhnvlxZwlbldTZd+5vm3HfVOMpkm1PYh5EFGNQSsUD
	 /ZnVRrZGpe46U2FznI7AwSB4LcxTYZxofK7EmfRNIcfXbmGxxQVUS5cf4WbBPtr1or57f
	 FgJrPPlFbsutRZOq/Gdw+heybyeBXjo7jP172jG/BRmRTKmW4pSEho19QT+fkjdSVnaXe
	 U2XGKWlDxYHOo5ZdD4ZfWRzqG3V2+W4CDY8GyXd6kgI3shEZo/1PkI71oYKGE4gL70MsZ
	 Z0MA/PjmSINQfB9lnzpmg0cM1MbglsvBIdAQKSVj/xgFqKJZLPK7EM3dAVO52x88snw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rMLuY7XMKhmyi6gb0+55IYVAOYuQuB/+3pS++rpal8A=;
	b=A6mA3OyD8tb8RjCD6p/06hI5SpWnleLO+tRxkmj+oHm92IIVFeYSw1Jf4O9Q0eRhxD2K
	 P/MfUHHh386eRQkRNCszUAA9hX9cC798zsOIkySQEi8mTSDIxndHQFrWmA6jDFxOydxqZ
	 779nYgCP0aWHSzUNjdxIi4PJNg060ExsjpZjde0h3jevi/PlipfGJX0m2vqtPRWEZeeQ8
	 b4jQI72zO6VFGOEDATYTcgyW44wCzOD+H0Jt1A95D+dqrFCVP/hbd9dkNPp8jyVZA9Mw8
	 JwbTFCKSAfHoYJcFgb55i77TGcKO6FjqYpiJifcagvYncQ+3Rrg7IkvIoAIe27QjFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mZjdd8MD;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0D760A2618
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 15:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0D760A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mZjdd8MD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796313490; x=1827849490;
  h=date:from:to:cc:subject:message-id;
  bh=jab2ZBLWE3swoRJoDFqDH2luo8wEfCn80dHXTMXueQ8=;
  b=mZjdd8MDoumXI+xW7+e5IWDQctxqYkcmk5E8gKh3b1pISUmUdz4oiS3G
   yaNh6FQYEkU7Pq5uaqrODBAdN5DX0dmHeGuVDP7M1a0gQbjm4i3gZLki0
   y6oFC76UoCsDq6WMdTMCDkxvX2F0+vIG6XE45SDdQ8zVkX9u+Gw9FD6uu
   rvu2KmqcyJfL/dh0/QzRPS3zY10bS/YBxvrIYCMkcATyFRbKoF71jVHJv
   F84d7AtHjzWWGrNReRptrXzXh4ny4ZW0C7niFrAq3jEfXp9j3K/tIn6uc
   UDd5yFa0d7X78N+F+aAwVMXHcu2/ARybk0RPt+WAwDdDgrd615rfS0B7B
   A==;
X-CSE-ConnectionGUID: S7+H5BenRxuzvVY5N7MbtQ==
X-CSE-MsgGUID: 76Mxoz1USsaZb64yWap4GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="19582"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="19582"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:58:10 -0800
X-CSE-ConnectionGUID: T2Apy7MRTEu3eEj1dSlgPg==
X-CSE-MsgGUID: WF4sUS9dT8yKmgI6swmSrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13642778"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 07:58:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9CA-000000003oa-3qoL;
	Thu, 03 Dec 2026 15:58:06 +0000
Date: Thu, 03 Dec 2026 16:57:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/pse-pd/realtek-pse-mcu-uart.c:148:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203165602.drkW9aTY-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jonas Jelonek <jelonek.jonas@gmail.com>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Kory Maincent <kory.maincent@bootlin.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 5cc93d9897496bcfde6821579907d309b6883ab7 net: pse-pd: realtek-pse-mcu: add UART transport
date:   4 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 4 months ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203165602.drkW9aTY-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203165602.drkW9aTY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5cc93d989749 ("net: pse-pd: realtek-pse-mcu: add UART transport")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203165602.drkW9aTY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/pse-pd/realtek-pse-mcu-uart.c:148:9: sparse: sparse: Initializer entry defined twice
   drivers/net/pse-pd/realtek-pse-mcu-uart.c:149:9: sparse:   also defined here

vim +148 drivers/net/pse-pd/realtek-pse-mcu-uart.c

5cc93d9897496b Jonas Jelonek 2026-08-13  145  
5cc93d9897496b Jonas Jelonek 2026-08-13  146  static const struct of_device_id rtpse_mcu_uart_of_match[] = {
5cc93d9897496b Jonas Jelonek 2026-08-13  147  	{ .compatible = "realtek,pse-mcu-gen1", .data = &rtpse_mcu_gen1_data },
5cc93d9897496b Jonas Jelonek 2026-08-13 @148  	{ .compatible = "realtek,pse-mcu-gen2", .data = &rtpse_mcu_gen2_data },
5cc93d9897496b Jonas Jelonek 2026-08-13  149  	{ /* sentinel */ }
5cc93d9897496b Jonas Jelonek 2026-08-13  150  };
5cc93d9897496b Jonas Jelonek 2026-08-13  151  MODULE_DEVICE_TABLE(of, rtpse_mcu_uart_of_match);
5cc93d9897496b Jonas Jelonek 2026-08-13  152  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

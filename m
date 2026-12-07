Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640042;
	b=Z9P4/uE/5lO5tuO0xnGnzqcu7r2F07sZ0dtNqVEx5/GQiFRYaE6ph4n88aildvT2GooW
	 32W9C6nl6zjpInSdnxnTb0zsNdGmOhz8UbVyQApSeCIrwOq4Jajis+AkDTMUnWvpOjy98
	 QRWKCKYRUPO1DSD/XoFK6cpoBLzB4Kcpp6y6gZPV+scp6/Sorbo7h/k9DCIv0b4GM+zZp
	 vXQX1WSBgXcW2hzf/0fdZ2dSFuhJN5xEGg5mMa9D9yQW18loujbdrjYA4Fcx9O3D5gfnS
	 1WsyQPSnZkBWyhrEZsaEh3bwklCekTwfYEp+3G3B3nPhvpy8G9UlrTYB2L7h2YWiuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tFCXEeI0UD9XmDUtgPazWuN+pmIm17EIXO8j/gUdrys=;
	b=3bJfl6Uy6VzfheG4u2Xj343s2Pufr2v/tqhUOBJhuZFjWZG/aHvsklAHg2RPUU2D71+7
	 ia+qS0mKaHuXF+Z2R4706YrNLMPmYXLfMcSauWZ1jFHTAEj/sCJ1OSeGofcrxS6ZpGJVi
	 go384yRBMr1v7tc7GriFRu//LACsLJoXnBZoTwaXUC43WtTTs2IzG5FJgWLrXMXPqbOM9
	 DLjQVfEgnmOl0gnu1b1kINfPH14/QfxAa54jvOnEkLeI5KqHKyVUtak7VQb7ZlpUZZdHe
	 sCDVBHDM4Xj9RYaT9RPxLrZEKpe6yfbPB5TCjKkzW4g07z8Xv1TyEgA9jLxscjk+iXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYJrii9w;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF97F606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 10:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF97F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYJrii9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796640042; x=1828176042;
  h=date:from:to:cc:subject:message-id;
  bh=tFCXEeI0UD9XmDUtgPazWuN+pmIm17EIXO8j/gUdrys=;
  b=IYJrii9wu/2PQJESXBwFcw8FZKOMB+RpT4QIzRWpAlvlLQeLMON5Hj93
   1q5vhXsL1bCif3t9yWqK7yoMpdqGFzunHTUZtMgsdqjl8t1HROBv3Jw+9
   5ey85XC3j0ATxpM1Qq4P+i0qosMOZqLaOTnNiWol0XD1BVa2+oKZr2BSA
   RxV4HRlXTdhua9DVBxJgkaLVsveV7Dz5c1xQggBk6K4GQGd0AMMj9opXZ
   MRYt0RoAuLGHuQR5UpCnXlM0xo921PTg/jgWA67mrWspK9Ar7SPLhx6pa
   PyZqEN6y6e94jVFgd7qt1JuogBj1hHmslmt/eCtCd3N5Qh9fii+16vmDM
   A==;
X-CSE-ConnectionGUID: 8K0zIRloSeaVmikMrZspBA==
X-CSE-MsgGUID: iJVr+V2WR6mlYQLld704bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5463010"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5463010"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:40:41 -0800
X-CSE-ConnectionGUID: jPz8JP/QRwOk31sXYjfjjw==
X-CSE-MsgGUID: R9qpK7GyRvuhmGYbCKAQhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14566670"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 07 Dec 2026 02:40:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaW98-000000005UM-2WaM;
	Mon, 07 Dec 2026 10:40:38 +0000
Date: Mon, 07 Dec 2026 11:39:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 backtrace_regression_test+0x90 (section: .text.unlikely) ->
 initcall_level_names (section: .init.data)
Message-ID: <20261207113706.XbX7j6ZT-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
CC: Steven Rostedt <rostedt@goodmis.org>

Hi Woradorn,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   292ac9b693fa0ccb541abb54c60a8507507ce364
commit: efdcfd9b4f4f07aa70663ee02a79dbdf980bf582 tracing: Use seq_buf for string concatenation
date:   4 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 4 months ago
config: xtensa-randconfig-r2101-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207113706.XbX7j6ZT-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207113706.XbX7j6ZT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: efdcfd9b4f4f ("tracing: Use seq_buf for string concatenation")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207113706.XbX7j6ZT-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: __do_trace_initcall_level+0x28 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: backtrace_regression_test+0x90 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617776;
	b=hKY0UjDNVsraOVE1cK93WiDpayvrSXLZX03mauqsP1Ccsu2MuREzVTA6SdQH02HE0FLU
	 smTxQQp9dfUWzwtRnvCWB30TS4KqaV52EHl3kz28BJ5oUt2rMR/9IS2B+AQAFwvPcopqv
	 EQpK1kXOQXTtU3jhFARQ65j3iTM8+5d6FfXY3QtCu9wW4JkBJG59hMY9zUQNxu3ST5+TR
	 EmdN2HkQGXXzivKlkMxAUW1nWcDj9cEL8cXHU+qHCIFMx9q1k4Sz5mbFT1aXlN4Ey6dHY
	 uXS1cnWwDYUzO4MlqXKvslE+sMaW9I3eIer+lHOGTNXa42yG5txkuwyeJQ2WzfeueHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Vrt/vlyuAFUB4aWNAOH9DLV49zEv0o6J594NMOFcwTQ=;
	b=RaSJ/N1a+E2KQma6L/5ArO1NRHX0v+VGUU1aFccObwzGBrpCZoB8my5eOGdjG02i8I1D
	 dK4OA+enYXL7MLrfoaB2FUWBtcPkCAwvNzeF8UysnXXqLdyCLD3UWVnfxB4dPAlc4ORhD
	 D1hJYNs2r8dXyZbpkwqMu+0fXvCghRrqtYa8VhgRBi8V1lEGjIuAqCjWi49PqyzBQWMFD
	 jHg16eCLrbK+OX9SKOWktzG5ktupWTpGiIG+d1yVStrc6S9D6wSxRwuPhqfC+XW0xqBXB
	 hTZHm0lc6/Ndg+4TONNtcmMtx4pKGvC6Aim+Iui5CWhq0V8ky4j1oab10c0vGdvS0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QDxMFviK;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B0A606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 04:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QDxMFviK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796617775; x=1828153775;
  h=date:from:to:cc:subject:message-id;
  bh=Vrt/vlyuAFUB4aWNAOH9DLV49zEv0o6J594NMOFcwTQ=;
  b=QDxMFviK3522GNrA5fi5RJxZXh/KeAInZ5XIpBtmGRA5V2gLrACohn6d
   KoIYCf04PEETUby4HwVQ/5KFn7QUhoncTn+W4tWo1+9wIofgPD3qL/7WT
   LvsbuTryFP0Z5cxQHk6M9hE6mxX4JT82S3Zqn4DdClfsOomf0e4rIEbez
   NmbtXW3nOKFFjtC5oHgVkzxLFvDxKdjQpDUnkbi0OkIozD5W02y7FzKKR
   oKD0wgvulVPbT3+XAflN+TSTbd7YErEahe2T6mHGxni7wQJwY/mks4CGj
   9lMNRHClOtFrtjTOJ8WFxwMwRh39C9rch0j6J/8bpQItp1+8OmmkRUEnt
   A==;
X-CSE-ConnectionGUID: bwFR3XXKT1mQCtEjeXp+SQ==
X-CSE-MsgGUID: 8RaMp4C6QSy7OnVYvwYUyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5529855"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5529855"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 20:29:35 -0800
X-CSE-ConnectionGUID: Dvq3w9ntSuKEPUX8YE5lfQ==
X-CSE-MsgGUID: kNExNvN+TcGAZPH5/MijZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14406778"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 06 Dec 2026 20:29:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaQM0-000000005Nm-09zF;
	Mon, 07 Dec 2026 04:29:32 +0000
Date: Mon, 07 Dec 2026 05:29:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [tip:timers/core 34/53] mips-linux-ld:
 kernel/time/timekeeping.c:undefined reference to `__udivdi3'
Message-ID: <20261207052705.0cdhiapE-lkp@intel.com>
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
CC: x86@kernel.org
TO: David Woodhouse <dwmw@amazon.co.uk>
CC: Thomas Gleixner <tglx@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   180049f0866c8ccafbbfef17176c955bb2de7142
commit: 740289e8596538a6b24ffca848bc4c997fa8bb71 [34/53] timekeeping: Reinstate proportional correction of ntp_error
:::::: branch date: 5 hours ago
:::::: commit date: 17 hours ago
config: mips-randconfig-2200-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207052705.0cdhiapE-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207052705.0cdhiapE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207052705.0cdhiapE-lkp@intel.com/

All errors (new ones prefixed by >>):

   mips-linux-ld: kernel/time/timekeeping.o: in function `__timekeeping_advance':
   kernel/time/timekeeping.c:(.text+0x8528): undefined reference to `__udivdi3'
>> mips-linux-ld: kernel/time/timekeeping.c:(.text+0x8794): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

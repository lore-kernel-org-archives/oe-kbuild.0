Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322437;
	b=L1c4k/4p8weFhGb5Y2OqOUtMRDUXasTdd3xlUL5wLr1qEVzdAfbGZlRIHGvEYwl5R5YB
	 nipOBTuouEz41Qn+OXnYiz5AQTHS+LVZbnO1q9YfVvxv19zSFq+yyaAX9sTeyiHj3xMSu
	 m5CWjg5xDKJLFDjL5hUiMXRwvGxouq1mm58w3R4CZbMOW2UYbIJfRr8LkMIS3VCETbw/s
	 kkM0l9c5LnNUx8QymJQyrVJkbcw3mJFFAx+dMzfrWBOmyRibSdIc3j9jfXUPJwHVd5oPU
	 chNF5zD0lQJQX8dotfTunFgPzFbdNBSGYsmGmrm27ShdD6qw83BNf4z3lgZI4J3xKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VyYbf6Or5Ql6kWOvjjhXi4YI1/FDJDAdM5wJe4iytCQ=;
	b=32j9AK6+EeYDTuBglTWN0o+WNro2qOAt/RQYnhUK4c2X07IWFyANqC5KSzmmX5p3BAMj
	 GkV2xskFnLk2BkJyVLt6unj3lLH6DnaemhxLc7jSPRxJsPDJ8jpWaz7AATDBQmHSzVbfQ
	 iKbM4YVGZq4Rcm0XawIOmUKb20X9NYdqZCTH784AFod/GSKQEfAubZIN4pupTEfkpib5Z
	 Yo+ukj5P/1yZYwljOPhdBQKRHBS2+ZYMibXHOWvnj/830TexDZi2pVDVwnhhBjUbmHmQj
	 f+4rVYRlwKWbLdAqtSIa2nw3iUj5gkyLUbI62RtsxbLrNLv29HkkwguP6y1puUxuU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVDDqBee;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D33A606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D33A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVDDqBee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796322436; x=1827858436;
  h=date:from:to:cc:subject:message-id;
  bh=VyYbf6Or5Ql6kWOvjjhXi4YI1/FDJDAdM5wJe4iytCQ=;
  b=RVDDqBee6e0Il1xISXfYAacto6P4LSBmpaiNKYQ4JUQWZ0N1ZxP94lxd
   9tvUqJdktd577UGpYaUplqN03yaWvFYF0D8PaIHREweYDjX+XMpXubfug
   ifFgRCE4E7EGUw02HyWwilAFBqsJbHlpm5AeVoH5RtcEZQ+/lXy60wwx8
   41paagrTXYRPVLti0IxX7ZdlNPGf6zo+MfsP/v7E0KPoo04v71qJIJkUg
   LUzYbB86igIFyVM+wiWHp46G5nA1nZGxfalWbK1tNvZQRLT0/qtVkQE2s
   a9Je2u+Szool/kcaT/xta38ImKJe2BiVauFSv+7YiEnDtvDDLrLJMn37t
   A==;
X-CSE-ConnectionGUID: C92DGnvUTtG3PaTxMCE9XA==
X-CSE-MsgGUID: gt8CyL5rRB+Z8ba47yLBFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5192947"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5192947"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:27:16 -0800
X-CSE-ConnectionGUID: sEV4iTpRQUeNRPXJr4mMPg==
X-CSE-MsgGUID: UASV16gcTMOlfNjnD3+Gdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13736553"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 10:27:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBWT-000000003sE-0pEQ;
	Thu, 03 Dec 2026 18:27:13 +0000
Date: Thu, 03 Dec 2026 19:26:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 10186/14229]
 drivers/pinctrl/qcom/pinctrl-halliday.c:1814:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203192155.r4Mznho5-lkp@intel.com>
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
TO: Stanislav Aleksandrov <lightofmysoul@gmail.com>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: aaea5cc6735dc7744aff4cc02ea5b6db9db05c17 [10186/14229] pinctrl: qcom: Add Halliday pinctrl driver
:::::: branch date: 27 hours ago
:::::: commit date: 7 days ago
config: riscv-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203192155.r4Mznho5-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203192155.r4Mznho5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203192155.r4Mznho5-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/qcom/pinctrl-halliday.c:1814:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/qcom/pinctrl-halliday.c:1815:9: sparse:   also defined here

vim +1814 drivers/pinctrl/qcom/pinctrl-halliday.c

aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1812  
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1813  static const struct of_device_id halliday_tlmm_of_match[] = {
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24 @1814  	{ .compatible = "qcom,halliday-tlmm", },
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1815  	{},
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1816  };
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1817  MODULE_DEVICE_TABLE(of, halliday_tlmm_of_match);
aaea5cc6735dc7 Stanislav Aleksandrov 2026-11-24  1818  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

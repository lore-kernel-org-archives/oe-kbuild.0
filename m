Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014459;
	b=fCFcCUWadtG4MEyDREp4y0rttx3QZ+jJjV1Qml4n5DoHFcfTPnNdSD3hRsxDEViePpoJ
	 1rpKYTc7TbOCNZ/3C9ijT/x2X3ZHitPXQOXvXrRr8nUA++67W26GWhahbxtBtUvE1JCup
	 5p5cK4we6atFtoXf9vz/kn+aQfApBOrrBwivLCTl/0n6k+yqtBWgchuTGeyyTu3YtqWeF
	 DcfSBpwm44bl9lJf0jydK2/v1E8Puaoj6oOzWwRmjn6/igMwWy12geObVbK+a8XZNl9gb
	 r4gEHSr/E+k5VugyRL8smX//nrc4xE6rSKcwqejF2gWXGBbBBpHpumAQcaQhm4E8vpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cBeTY8oHoC54BLPzOL1IcPTzTASHG9GTyQE6QnCOB3E=;
	b=0xRYahYX9vm+eUWIR4ThNSEVZVLs9W0/Yvnsskk/+yGRdHcPS/2TK5/GYrFFhOcb9+eP
	 vJF8/6HSZUGo5DPUj3T2QX/yuAP2dNFW9NhmAHz2ri8XBI9eiWXQPwaSVGcc6am2oWPXs
	 Q0f5TrOqj0ugu87LE3BfDQ30xQcy3SaQShQ4PSQEwV0zaRBcq/w52QoAfbP4gy5jL8Ij/
	 y3I34EnWEKTxTtjSLimsBCiJb+lDmL9Zz4cST/LO49aCiQ96fOKNFlpYvs2gZDz44wfZH
	 G6A1FiBFVv5awKLfEhySoREnKWF1gzPqhg/mr77WwCCtihqoLaTHWoUTRaIvXHit5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1fEzC5V;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC4D606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 08:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1fEzC5V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798014458; x=1829550458;
  h=date:from:to:cc:subject:message-id;
  bh=cBeTY8oHoC54BLPzOL1IcPTzTASHG9GTyQE6QnCOB3E=;
  b=Y1fEzC5VVIvd/gi/CKTY8L2pLeTd/LbvCO0r5wzNx9lPhn0ALAi/EKHc
   bJTYPHU61ogb7tUVqZ+b9Bdv/Vn/3V49hZ08SnXNjyrNta4moZauqXWiw
   +iPwBaD0vIYh34aUeHjRhXw/VZ/w50/CoJrRFrcVSiEAS+zOjnv7FJuEL
   Snk8dpKVjRf7LShufAVnafliLVwB4cqDXPdxco2BwtKtWyN43809ZB65B
   W7LvMU0geRoPiJ2qtNWs9SBy0+j6FYekoPsjDTHI/pMXq837TNDgY2VeI
   KeZra7ZhAd1kHXSHfAHX+r+slpnaj111ssxQCyGodwpDwQjq+UKZGuBuD
   g==;
X-CSE-ConnectionGUID: DdjqXHbvS/WP1Z7XYjmYPw==
X-CSE-MsgGUID: RG3t8K2xTeW7OQjcocT/TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6989321"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="6989321"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:27:38 -0800
X-CSE-ConnectionGUID: UOuhV3VGRbCQtZEJl+ml9w==
X-CSE-MsgGUID: P1COeVBjS7eYxete7CuJLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19009502"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 00:27:37 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgHh8-000000005r9-2AUj;
	Wed, 23 Dec 2026 08:27:34 +0000
Date: Wed, 23 Dec 2026 16:27:24 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}:2398: Error: Insn jl has an instruction
 mpyuw with limm in its delay slot.
Message-ID: <20261223161941.cJ7bBI7y-lkp@intel.com>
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
TO: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
CC: Sudeep Holla <sudeep.holla@arm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Alexey Klimov <alexey.klimov@linaro.org>

Hi Vivek,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   204d9a62039b78714199e4e77b03d07618af1f3e
commit: 6c2fd7a71e7ab490a0a9d591486d923712012f59 firmware: arm_scmi: Increase performance MAX_OPPS limit to 64
date:   1 year ago
:::::: branch date: 12 hours ago
:::::: commit date: 1 year ago
config: arc-allmodconfig (https://download.01.org/0day-ci/archive/20261223/20261223161941.cJ7bBI7y-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223161941.cJ7bBI7y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6c2fd7a71e7a ("firmware: arm_scmi: Increase performance MAX_OPPS limit to 64")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223161941.cJ7bBI7y-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:2398: Error: Insn jl has an instruction mpyuw with limm in its delay slot.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

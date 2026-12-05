Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=0K3lqoHh38qV84w+KT/BI2PHRgSPrHZn02Z/exM1RAoat6/u/NxzCp65PQl3qtihIvKm
	 utRXkpuDKfB1EUrRihscYqEaUK/Y9ZrMLEhszX4w9DplalCbbru/VWi6lfL4DayGSQrzg
	 uJC4TFPw+WokQDn2EvsZVrllcnRiktbtpf9aZ1Y1i0Ad+yoPBH41gkid6ipTXTd09s8Hd
	 rCcRYjawrGGfS71M6u4zd0bvX05RVDUH78/7j+A8+N/dYMOD8w/eMJwU674+CGeYgoc/d
	 wQ0au5QRQbxDf8QOWmxn5x15mYgWqqbWl0b/etwM6YiN8clYiVYj8f4XPGA2DDqaxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DPO3Sc0ZDx4RtsQnnX7XCn2bGqW4jGWPLfIYaozAJ7E=;
	b=0sWnsiUSvzNxVqH92I9v/aJ8Lqn76BHltsXyYrhPMjegQmfFGYzG2oZDZKcq6XquabkW
	 52lK+FVGhuLMFLzdq80Q2b+4rnRy7Fvn6nzN+FRYfuAXde64Gxv0i1DG92ixtQXqbGjNX
	 HPviyQAilAm41998d6qLXHHAacwj3qpB4qcwQTVgdX5Nx+CS60QdmphTT/iwfTDrcOqML
	 CPU+2W9gX6nhncMG+Y9bup4TaL7c1ntrLq+cA+1ggtAP2HpzWUAEHPMIlcqP1EM78K1yR
	 VX33X/dDzKISwQry1jJEH9My/YbbBm1fmCcHlE4/dSGSqa9DqcDBrTumnlL0DR5HPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dN7O5knW;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77439606A6BB
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77439606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dN7O5knW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id;
  bh=DPO3Sc0ZDx4RtsQnnX7XCn2bGqW4jGWPLfIYaozAJ7E=;
  b=dN7O5knWC64TmjrffrH2MqHUKJcR2jEMSRut95G+MlGmuIzUtHH22DpP
   7N0MuvOforCm0c16iqrdLq1UW4ZldgUPbIrkxYHKB7AEWHsQ9oDjJaXGu
   s3bPJYDlpzb8NUpli3ToYGWXcH/u1K8QmHiyEqoyZN5nb0T/EfwmAGOXV
   iCsWRfocObPxlR5We67xKVAjx1qbCJtrBSqFs3LEzo6Dv7GzK18wdF1PL
   Tu0pxs7QRhkSytWLXsbUTswgyjiKztNEvUS/SL9gkPnvJ+6vEeBz0Pivm
   HJHeumH9aYE0e0WdyyjkM7tSEw+kI57GTPIhg0XIugZNdKY/PStCKdQLI
   g==;
X-CSE-ConnectionGUID: jrLE9dCfQDa9fU2hK54RuA==
X-CSE-MsgGUID: dZHweoqqQjyZeh5QWtcnQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442068"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442068"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 6YqMlEMVQl6udMwgVChGSA==
X-CSE-MsgGUID: 0OoAn/plR363CrN8lBHl+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292232"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3R-2roS;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 05 Dec 2026 17:55:07 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}:2398: Error: Insn jl has an instruction
 mpyuw with limm in its delay slot.
Message-ID: <20261204231201.4pctKYGC-lkp@intel.com>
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
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 6c2fd7a71e7ab490a0a9d591486d923712012f59 firmware: arm_scmi: Increase performance MAX_OPPS limit to 64
date:   12 months ago
:::::: branch date: 22 hours ago
:::::: commit date: 12 months ago
config: arc-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204231201.4pctKYGC-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204231201.4pctKYGC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6c2fd7a71e7a ("firmware: arm_scmi: Increase performance MAX_OPPS limit to 64")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204231201.4pctKYGC-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:2398: Error: Insn jl has an instruction mpyuw with limm in its delay slot.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

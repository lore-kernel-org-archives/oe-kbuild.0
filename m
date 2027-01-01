Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796871;
	b=Q4oSoHO8U+kEG9gictoWAM/HQbHad1tAWFitQKPHP/AM+VcXBTqbRLSQLAI1Tj0xYq2i
	 FjKilSeFotzA5mfDQSAI3hhlJQhxBNSONb20GNqxX3TocUnsZvrrWfGpoeJpi1Z0l6J5N
	 +Vml/KG/yi2V6TJG153AOjgVfRIy0vh0X+RUAeAL72AaeTzk4uMf1zyqLvBT/xTbPTdCR
	 iZbGVTFle/tqf8MM/QHVzMwdptLDC64XMJ+BNEt6oCOlb1ZD2gPx7MBnB7AHZzHymYIEH
	 s4Op2qEevvdbvIr3vzcQK0I9ZkcZGUUsoSuKc+cj8VIkO695Pq0c/28yeUerDlb5xkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796871;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=07l7Z0JsesJVkgZDH5BRsIJgnRpa2Zbpa/CuPwD3h3I=;
	b=tRaTK9kDQI8rX6q2NZdBBjTxmVG/Yt/9PRCzPWr2NTzpnhfZrhIOD6rIwXPGF9IfZq8N
	 pAVAku4+QoKy6Y/wiSYlH/VmWZX7h1V1qzBlLdSiEn/pmOTNW2HBxjZdsCgykOEcsqX0L
	 InvvifZd/dMQuUnZ/K+hIbnPW2oySonPANRwzIMT37YZ/3t7JfdijKdUGOPSyVTDpo4Xs
	 lZ4UXoQ5a5HE0YCywRTVwmU6oXmT4eiptDxYcoii9TwI8BxDLaU9JcPOXpRqIbDHuTjZZ
	 HiOF46Sy7AjDSE7mxT0iLYnAztqqed83bz5iVNlW1uomawOL50c/rtZss6E6vRl+z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AtEDCxPG;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69C0606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AtEDCxPG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798796871; x=1830332871;
  h=date:from:to:cc:subject:message-id;
  bh=07l7Z0JsesJVkgZDH5BRsIJgnRpa2Zbpa/CuPwD3h3I=;
  b=AtEDCxPGLOQIPi8XnRT7g+Yx1L429ncWRdrS/OPt9CNABN7h6FzvpWQp
   j4iEEWNYwjDx/tIRe9s5N0Po57C7Q24X/323w4JHVUeDil9xbKejjDHzA
   ap39YEVaVPIR2bGDVhjz6dS9fMemlvLBT+AAvGbiekoU8LPRq+wJSRhZ0
   CPIEIq2xezmze4Xi0kC9Q8ucfSdxSS8eZ+rCqaDcDvdfqeA7etH6Os3ey
   n9Ci16zbeWO1M8J8EkwTHIqmG72gca1qK1+5xPjhY8Fw1M+6KzqaOaQiZ
   L2/PvSQ2q/00mkwU+ku1V+uQbD5eiGOmRKjr4iyxIXkFNL3NM3A/0sRK2
   w==;
X-CSE-ConnectionGUID: NvMozTaHRWeCLU8lsbBumw==
X-CSE-MsgGUID: esqx4nCJQVCzgFh6VhyqIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7640381"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7640381"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 01:47:50 -0800
X-CSE-ConnectionGUID: DDrtJ9t7RWqE7xCbUlv9ww==
X-CSE-MsgGUID: abC4dtvTRPqt23fnpBTFsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="22689257"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 01:47:49 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjZEh-000000003EB-0WJJ;
	Fri, 01 Jan 2027 09:47:47 +0000
Date: Fri, 01 Jan 2027 17:47:01 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}:2398: Error: Insn jl has an instruction
 mpyuw with limm in its delay slot.
Message-ID: <20270101174201.aNTAJmBg-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 6c2fd7a71e7ab490a0a9d591486d923712012f59 firmware: arm_scmi: Increase performance MAX_OPPS limit to 64
date:   1 year, 1 month ago
:::::: branch date: 10 hours ago
:::::: commit date: 1 year, 1 month ago
config: arc-allmodconfig (https://download.01.org/0day-ci/archive/20270101/20270101174201.aNTAJmBg-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101174201.aNTAJmBg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6c2fd7a71e7a ("firmware: arm_scmi: Increase performance MAX_OPPS limit to 64")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101174201.aNTAJmBg-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:2398: Error: Insn jl has an instruction mpyuw with limm in its delay slot.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

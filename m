Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166663;
	b=dibPBfhrZQMzjqvwvxgTjGMccZrwrVygHtilEXsvuXbd7sPDTrWqxMNMJGKWItrtS8Ui
	 l88eHHYpCV2jFnFwjCHFSQfnTq2ZGISuth7xzsSJuQM/mjspJntgHVBLxahQXgt7hxwgY
	 EhR36fLlFjZuxhduaUIW5eE6I5dI459BoMxJQyJe2fnsx9A72nEawNqTJ/ezhAOaJISlU
	 RqkeKNfEZKJf80UycMT9//pIXiAhT+DFuRwIR3J26Zr6P+oDKdb8XSGPeT3RNo2EkNE8n
	 hf3CVcTiAQObgpC9pg37J4dx+pXq0bbvGN45hvuQbk53X/fQz3exgTwdy2hh/i3QMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166663;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gqe5CRxjeHx2cc8C/Mj70piBYHzLucB+Alv2OL8qNKc=;
	b=vXNKSQQDx4iarneW42ZZGFATYsOHXM0Ff/a33W14/bPCLPNhcxKw5U9UIdLY0V0NLqXW
	 DOGV3zjkm3xVxfcxcqybTK2Z3JU5yLLH5aL+wJTmWj+PjJxanviGWbQkorekR/9bH/r6+
	 NaYaRlKPQSvX2qmyv80uArPVY8WhX++XzWSLdFFcVS/K9ehsAaFADzJzlpks50oSe8VQt
	 qPsprl1nrBvoBsyWfU1o1+1c/RLDg3afEeOFau9qmKL6TOIwYTPMIE1OqyebN8g4n5ri/
	 lbvucY9gMkmNyw4Xbw92dg2somcf8xQwjoafDG1b9b7RgDV4QAeFnh8cOHwB9V/dHog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dRr1rlyT;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAFF606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 02:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dRr1rlyT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798166663; x=1829702663;
  h=date:from:to:cc:subject:message-id;
  bh=gqe5CRxjeHx2cc8C/Mj70piBYHzLucB+Alv2OL8qNKc=;
  b=dRr1rlyT3hpqL3Qj4F1RgyivnjuOMHRGFgRxNrbfO+3SW0abnfSVz8wy
   DJZ1GJnwJlE8Mk5/j9VJIqadyOEtj0aeSaHIYU+9S0ibhHYvNFLlYzkKF
   urm4Kgl0HiY0lXOJtKXHcBmOQ0vUditWOVcdyh2pMLll62j0XNk8EXW+y
   8gyTAGLXv3K755BdsqONyDFWtg9nlRBo5bFtdW3NRVS46kD1uRCVq+vy6
   plmFfdcyqrg9+p49fjnPJ4rw73n4qVVs/qFle1T4rs52MK/UxJ54RqGFw
   h90E02CzmKlgWiywMjpFvBdQj1SjMlkzI4SF9u/JHPJS0RQnhYCBYQmrN
   Q==;
X-CSE-ConnectionGUID: nQNnfhtSRAGZuddlBHZjYg==
X-CSE-MsgGUID: wvyi/fl5QEufN52nFomG4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7397180"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7397180"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:44:22 -0800
X-CSE-ConnectionGUID: Ixuho8heTXePoGsPtMx+MA==
X-CSE-MsgGUID: cR6Z6OnuQVWolh7f0Exz8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="11234511"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 18:44:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvI2-0000000028b-3Hox;
	Fri, 25 Dec 2026 02:44:18 +0000
Date: Fri, 25 Dec 2026 03:43:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 33/84]
 ld.lld: error: undefined symbol: spi_mem_op_is_dtr
Message-ID: <20261225033613.nRIpxiQ0-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Miquel Raynal <miquel.raynal@bootlin.com>

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: e9afd83c342cc120318521fb53f182df9b16e17e [33/84] spi: dw-core: Consume dummy cycles directly
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: powerpc64-randconfig-2003-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225033613.nRIpxiQ0-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225033613.nRIpxiQ0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225033613.nRIpxiQ0-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: spi_mem_op_is_dtr
   >>> referenced by spi-dw-core.c:747 (drivers/spi/spi-dw-core.c:747)
   >>>               drivers/spi/spi-dw-core.o:(dw_spi_supports_enh_mem_op) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: spi_mem_compat_dummy_nbytes
   >>> referenced by spi-dw-core.c:778 (drivers/spi/spi-dw-core.c:778)
   >>>               drivers/spi/spi-dw-core.o:(dw_spi_exec_mem_op) in archive vmlinux.a
   >>> referenced by spi-dw-core.c:770 (drivers/spi/spi-dw-core.c:770)
   >>>               drivers/spi/spi-dw-core.o:(dw_spi_supports_mem_op) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

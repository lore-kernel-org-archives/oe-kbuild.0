Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319855;
	b=3/KiThtPSZ28V/QwZwmG0mNpW/AC8iDVGjy8sdOlGk9adL4aMQ48TuGlEc2gNN4UiiYI
	 ounjixKQ6uYhjlQ7j9KhR9bijkMcB4Ot3n9fGgpicbvdTEKYhRUlZXLYNsToHxJYQw8P9
	 QxXQPABZI8vCz8QVWMU6uxnZ3j8sh4Q0XiGYuAYpi4qNTcdCvGCXOESVRlFcmJcwN80cl
	 1CyMv5EozpYev03rqJao/Whivw6s/QY+GACCZV/UMFAlmmfLA9gK0hOMbU4jcjqaakuXB
	 16cTt6z7G/0X1aw6oRkf2x741kQK2SF+OjftKVVJ6i6Ueir/LorKZ2JCJXw2OkcFicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oHK+G53guRZjg5HsXXA4kUB4+eRD78pBSRfTkMM/a1I=;
	b=5qx3x6OCs+IS24WQGz7y5A4AH/fwrlYsBdQEXQI/viKHn4W6R47JXCG8FtR4Kacd5+DZ
	 w/VbCx+Kz0XDsBdS6IiZwNfntQE+WYS5EIQdrX7OqFjr+SEQPqppwarzuSKZM4gM2hrlq
	 r4nZ7Wi9rhl0EqaEZvVLlirCnvmMu+qvlRIYbDOgV6YFHhlqVV4HHkvpatMpOvVnydMNA
	 9LFJBeyun7NmsRMhx6bOE+nPcfW7mZzf2RbypWnMaZKGQ+c7qPjMConSyPUuOf7cJSWAq
	 oGU4dSkNJhNEJQZkKZ5mpNr26H1u6EIsRBQV0GFX86fHxi3bD/6uSikt7LkPeg40X5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PksTE5V2;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3AD606A683
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F3AD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PksTE5V2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319855; x=1827855855;
  h=date:from:to:cc:subject:message-id;
  bh=oHK+G53guRZjg5HsXXA4kUB4+eRD78pBSRfTkMM/a1I=;
  b=PksTE5V2RXcByOdNNJveSnojJ9NuXEpE0z23AvCAFf/jOTJ3Plpf86pK
   wtlmeJSfVkaJXj2VIz94zhDeua2HAXOyGgnx37UkXSOcKuEfWfm84ejHH
   N+26TlVKK1/ZNBnpmaL52msCpxqDOnK5k8ubnp9dJf2S7bTrMU/fd2LL6
   MtQX7WIorIHztTABTde/HVGORwhMemQAjmSE0HE+7jIxej1j2IvakOMvE
   6hxexNPkvVeA1uWTkFvZ4dLVuz2MIcUBfBW/MxExlLC1wT46bELRXg9Cx
   JMO0iYO0bR80giDaE8R/BHfZoAMMjUfzK+HgHUu70sNPOFqerKZrqHLLu
   w==;
X-CSE-ConnectionGUID: 7KJp2zJsQCOm/RwWW6aFZA==
X-CSE-MsgGUID: 5MPH+CafQB+yEG9E8oYEIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5337122"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5337122"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:44:14 -0800
X-CSE-ConnectionGUID: b1Ys2HUpQQWDdxtFo6O2Gg==
X-CSE-MsgGUID: 3du+mxR4QUee15fkNabpLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5349877"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 09:44:13 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAqo-000000003qx-3gmH;
	Thu, 03 Dec 2026 17:44:10 +0000
Date: Thu, 03 Dec 2026 18:44:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/ptp/ptp_vmclock.c:771:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203183508.rzfBaW62-lkp@intel.com>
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
TO: David Woodhouse <dwmw@amazon.co.uk>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Babis Chalios <bchalios@amazon.es>
CC: Takahiro Itazuri <itazur@amazon.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: ddc867d0b5db6f6692a059126f69672e74bf5f02 ptp: ptp_vmclock: Add device tree support
date:   10 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203183508.rzfBaW62-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203183508.rzfBaW62-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ddc867d0b5db ("ptp: ptp_vmclock: Add device tree support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203183508.rzfBaW62-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/ptp/ptp_vmclock.c:448:24: sparse: sparse: incorrect type in return expression (different base types) @@     expected restricted __poll_t @@     got int @@
   drivers/ptp/ptp_vmclock.c:448:24: sparse:     expected restricted __poll_t
   drivers/ptp/ptp_vmclock.c:448:24: sparse:     got int
   drivers/ptp/ptp_vmclock.c:454:31: sparse: sparse: incorrect type in return expression (different base types) @@     expected restricted __poll_t @@     got int @@
   drivers/ptp/ptp_vmclock.c:454:31: sparse:     expected restricted __poll_t
   drivers/ptp/ptp_vmclock.c:454:31: sparse:     got int
>> drivers/ptp/ptp_vmclock.c:771:9: sparse: sparse: Initializer entry defined twice
   drivers/ptp/ptp_vmclock.c:772:9: sparse:   also defined here

vim +771 drivers/ptp/ptp_vmclock.c

20503272422693 David Woodhouse 2024-10-06  769  
ddc867d0b5db6f David Woodhouse 2026-01-30  770  static const struct of_device_id vmclock_of_ids[] = {
ddc867d0b5db6f David Woodhouse 2026-01-30 @771  	{ .compatible = "amazon,vmclock", },
ddc867d0b5db6f David Woodhouse 2026-01-30  772  	{ },
ddc867d0b5db6f David Woodhouse 2026-01-30  773  };
ddc867d0b5db6f David Woodhouse 2026-01-30  774  MODULE_DEVICE_TABLE(of, vmclock_of_ids);
ddc867d0b5db6f David Woodhouse 2026-01-30  775  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

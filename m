Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=rnOXKhx3HVaMgbS+0oytcVu/5WkT00QfW4afIa4geGCFc3MvZveCwW4l5BVmnjPZRIbt
	 krR4s+clvB2JGa0xWPm38O/W4gvhSacG13AICAF2fywHd4akEmcGlyQwVrBjbi30rtp8R
	 IE3zq+rvzbEQ/BiO043kY+LXIubgTh3jzOJKNJOYYZSgUz6E3YiForPK4u3jah0aedvfJ
	 32uVkMGo3iJIuxxMTQLI55iC8FedQ6oU6CTD+/GoygoZ+rU6QfsFUEKCEn26rJhE4+QJd
	 Lar1hF21cLKxnUcTXCkFgPgDkE6tCHtm9E37Hjz5UetfRoc//HMHIybxemlUl/zsADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=/7AkpDBjfITjeRyG+KIkO/Evt02FuuTSvqwWSjJtYV8=;
	b=LwFMi74xNMdfgjmoKiWlFZJNvj1U1hOY6AU3YmgdULi6ep3Ze4BxmHBAtWk+qWB7ERBU
	 5LYz+JX9EehYhNlxHugJzaRHlLSXslzUVPRP9JCmysuxrcJbb2QvH/KC8ySdQw0CdVDB/
	 Dz4jUWxTOwPOZdyv4W8zxSe+/COQ2FY73Ruc54XMkd/TZjzfov0509b4Vf/Wm0YBwkyIg
	 sclOrEyVGhnKVV9/p6l5690cF0ZazWVLX+aqKX08IJOUOr1eY/Yu2/qEDKLTtqqn1QZwc
	 irEYdvvvej4Qg7vtSNH4nXwkahBkOg9AwxTZlxd+curplrrvErB1TRxiLYSJQDf5Fuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UXc+Wb6C;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514F1606A6A4
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514F1606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UXc+Wb6C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=/7AkpDBjfITjeRyG+KIkO/Evt02FuuTSvqwWSjJtYV8=;
  b=UXc+Wb6CKocaJfTm/vQBNU8s4pvfXaDt34Fv1TjGqF2FJ9xTZgDo2Lnu
   HJEdqc+FfzGFkqR1hHjUtyZ9upEFHHAmp5eRY5SyBdaBS+auCprIhLMWx
   FyOIFzo5L1huV9+IXPKe2QJC3UcNVlHr/UL0p2GngFoi74M/CVEQRO4lC
   YfV0JJyi86HaigLkDFBdoX6z4XE0C2Z+Q9mFwuG03RxEcvL+JXRwN7WSR
   eDa4t84ig5I/AlaTNMoUum/awIXS0iq7RhenM1qAKhbMQrjjnOC77s4HO
   vEK8JlnHGxi5Tx0yK+kl7vJpFD04O5YAs/tPVYmhHYtlp06z2kQ1mShAS
   g==;
X-CSE-ConnectionGUID: XEbx6GN3QYWmJCsIXAaTGA==
X-CSE-MsgGUID: /jdFvvRLTP2hSMWOTXYByQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442064"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442064"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: YnFVSo9NQLSRm/ndCR/oxA==
X-CSE-MsgGUID: YgiWJqBGRZSI5rHh+rSj7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292223"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2s-1zUX;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:47 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205120026.I5ZwrR5B-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Ingo Molnar <mingo@redhat.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Darren Hart <dvhart@infradead.org>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Arnd Bergmann <arnd@arndb.de>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: Waiman Long <longman@redhat.com>
TO: Ryan Houdek <Sonicadvance1@gmail.com>
TO: Florian Weimer <fweimer@redhat.com>
TO: Thomas Gleixner <tglx@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: linux-kselftest@vger.kernel.org
CC: linux-api@vger.kernel.org
CC: kernel-dev@igalia.com
CC: libc-coord@lists.openwall.com
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-11-743d68d488b5%40igalia.com
patch subject: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: arm-randconfig-1003-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205120026.I5ZwrR5B-lkp@intel.com/config)
compiler: clang version 21.1.8 (https://github.com/llvm/llvm-project 2078da43e25a4623cab2d0d60decddf709aaea28)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205120026.I5ZwrR5B-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205120026.I5ZwrR5B-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: sys_set_robust_list2
   >>> referenced by arch/arm/kernel/entry-common.o:(sys_call_table) in archive vmlinux.a
   >>> did you mean: sys_set_robust_list
   >>> defined in: vmlinux.a(kernel/sys_ni.o)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

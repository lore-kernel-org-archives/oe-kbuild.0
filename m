Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=bTF3wusOSa0VHXlqtkjttu31kIeqgVydzvRQGgFpo48S9xlCA7aQJTAQFlZUXXKbkPel
	 bMH5Ow3Mej0tWlwboJc/rzZy1Qb/XshF7ckce30+l0GOys/R83AmwgPoKn/B+AZF6OYLL
	 3aXBRtTc2+boxIOppnd4VFS2Ai/SXJv6gOcNuQUrA9G93FEuy/q08YON5zRG8F4e/YICL
	 XnlJgUdzbx1rtbkcEUHIF9yXA8xY+ca1bcQTdQkYndItVvmI/sV0ZNYGYWOoGTLsoTXck
	 H3z+5bxaT91i1T9DM33AN/GqDsYDUVj5toB2Cb/nrsJgV5aOgr926MpxHM5gdhJWh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=roSJrY0n4wOa4O3PzBha/FbpyDU2y3IsCTAekVF4UzU=;
	b=NJ+fBGoBlG/xGO7H+v+h8EeMV+fCz7YX3H57KU1sLzMojlDhO3+3xxJd/xAnLRg7jmVu
	 qYh2hujsb9JTWcCM8PBk9x+Y+OLh4wd9CRZSsYQo8PMUercyoOItdnA4DsecYv+Z6MLTd
	 2gtAoCS+B7xfJ/pyWej6NqelxtdxXtEATKx/QlrbCmXty/mJ8DKNLckb61Qx5zYCNGURx
	 W+cbZr6pzkcoufpTuZ4mYgbMCUn4afVVjmLdMj/deNVLZpCv6w8g3/mR/pYM5ADqlO+11
	 lSYpddjvMhy9/lXNZrr2mhT3jQTvyT6fubQITo2o2fP4CdiupH/IJWuqggp7PCCDzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DF+qq6X5;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72207606A68D
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72207606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DF+qq6X5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=roSJrY0n4wOa4O3PzBha/FbpyDU2y3IsCTAekVF4UzU=;
  b=DF+qq6X5EcxSH3pZLt3vWL99Z2J83cZKo8sKFta2h8YItcCm0SvqAHzo
   UDGq+AMi9OTgXGrZO0Zg4H7FpR6dGveO7kVfJZ3Iu6/pf44gxtJSElfhs
   vPnoeQLDgQ3soHtDnekC8MVfU6XTAuebmwQdWVlYRhoPUr0h84XxBR++4
   c7ueH8r9yx4b0V6f99tGlsEQwfiiAn1bKqXNPpotE7DsCcfCuAMaoyf4l
   LNT5JOKQp8ykXlj0OzsigUhe6tmrhofq2Hdghnbqv5XEzfY/VMdc+5Sj7
   PRWF+IdIRy93iZSd4fgtPoh0zTvwz8hDola/7SBttBd26GaA9XQmyNIzw
   w==;
X-CSE-ConnectionGUID: oWjWKh3RQBuUkAS3AifMEw==
X-CSE-MsgGUID: tD6UBbm6SySdC0RcLjbrfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442065"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442065"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: VVA+hBGdSlOpRHbUC+uhWQ==
X-CSE-MsgGUID: ygtJzHQ0Rk2B6Iou+VOPpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292225"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2x-24Ul;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:48 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205122711.IiyyLHfn-lkp@intel.com>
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
config: sparc-randconfig-1000-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205122711.IiyyLHfn-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205122711.IiyyLHfn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205122711.IiyyLHfn-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc-linux-ld: arch/sparc/kernel/systbls_32.o: in function `sys_call_table':
>> (.data+0x764): undefined reference to `sys_set_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

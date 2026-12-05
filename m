Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464562;
	b=d1r/yOFIpUVS0zYus4uv1XP3Fj3Mn9qYDA+ARgKbrEshJWLZC5srHhK5DCJaLooyY7vY
	 8+k7D2M9Mwa+co92wFnPmuPeW+t8XbCOpC38VdSqOXJgnBJiCSLapjqclIHKWj3UN2A9q
	 1BWf1pF5aaWqeTklkvnCb3MSeYLWV0wM3srYqxUan4IFFdZxXHy3Ihkx+EdQQd6TdA2rC
	 1qR9FqDH0NdrABBsjY5b70JPfsEPkGhKktjxIcIbDq7O3bChhwuxoWLyssNuj/JJ6PRBa
	 ZZxrDpr5uAPh2utFE6FTheKwqeHcQcUFFq/odMerIxAelu0zKYHVLGq0rhde8GRjqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=eVa+rAOC0LnUe4CClUuVhM9DbfmqLkRqL+BIpteETJY=;
	b=dKMrJrtPeCYwzfdut42nJkJv5Oi3JOtneVvZrkH1SoMHomloe0jV3c7UprEGAwDW/Hux
	 LNX35tXImCZf9ob3idTuj7lSXn5Hju+jf/lHfTKp6kIMssLcZIENz9558ru0pOJeR1O01
	 9Uk0U1CzsFl3iEKJd6jW5dI5dy9A3VHoNFzNXDADITfQIO/3ZtYX/gzK5W6kvfoYuBeTU
	 LLYayi4GLjUinnY0ywzVspq0SzSfyk2+aLSRlkK3OpzUDk5N2LteXjn98E7REl/Xy0sxP
	 n1rPNJ7CAcSmKfedfS6p0QnJEwm/Ee+fzi07qnCARbsXB1t3hjrDW1pAZA3/oLfO+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MdBZIC/4";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DEB606A339
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DEB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdBZIC/4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=eVa+rAOC0LnUe4CClUuVhM9DbfmqLkRqL+BIpteETJY=;
  b=MdBZIC/4FIUNxEKwgteUSLzIBoA/gr3l3l1UgESAh4TeyyL89hi7SJN2
   ORUnz1gmCiUxzdq+1QA7kCW0DG6XAfrCLxjGaCebcubJY03lotNDoumok
   EEa+3GWzP18BhT0CY8dzMMMk66pLRN9oS8tGciTiHzeYCpH9DpdtGaXzE
   0sj8/PdWbILOHA3QsH+AYVQPzpw/91urIQwbu2Uu1khbDaKgD5SOAhO+L
   nKai85I/UdNF7L424de17+GhFfcyI4K62I/Rm0p4wahwdGQwJ5hNXMctd
   Hkg23x7WXJVDoD03NI245SL5yo//9r7gIsWJzWfAYzPtXsmr4uf1C34nK
   w==;
X-CSE-ConnectionGUID: E7UCsiunRbSebYDWxex6EQ==
X-CSE-MsgGUID: IDpQxh/lSIe+sVW//WOIsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457043"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457043"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: rt0ZVGSTTbSkOhJ/BC73kQ==
X-CSE-MsgGUID: m3fV2JAbRj+nSzGRKftz1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169164"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2z-29e6;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:52 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205125351.vxYMLHlM-lkp@intel.com>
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
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: i386-buildonly-randconfig-1002-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205125351.vxYMLHlM-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205125351.vxYMLHlM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205125351.vxYMLHlM-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: arch/x86/entry/syscall_32.o: in function `ia32_sys_call':
   syscall_32.c:(.text+0xca): undefined reference to `__ia32_sys_set_robust_list2'
>> ld: arch/x86/entry/syscall_32.o:(.rodata+0xee4): undefined reference to `__ia32_sys_set_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

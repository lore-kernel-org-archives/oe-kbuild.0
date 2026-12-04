Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346698;
	b=iQHnWeRfHB0/vwJYtefuIal9tyFzBrdFJjfmJz9t/lNuCqtvL5IBFnYAhbKVYOqSfXDJ
	 QpCvNfHqE0JpRmq4xC5ftVOu9Kgtc4WF1YGgrpbnvEmFtPlQ/WdP0wRiFuSTY6/75u718
	 NLY4JF8oyEAAmhMUnbW897zqNG7y2N7pSncbWqWaPyc8D0keFHKuZt6HXr7D7e19IZmIL
	 mcdo+dt8hEfKBzGeIz8oZ4E+JDT0wM8pwDLkF70kh61OyoGFOlfiSs0CVZlx5gTvtIrqM
	 DT4912JZeThV3tOKOIyxyVtaYBZtXAfDUBFTpRwlv/6G8xSFDrsCIFA5OcC8aT6ylpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vYc/pYbZ5fY1rTc9Zu8Kv14gABMgJ8owgUd5U7rje9c=;
	b=H+9hgjKz0uFDBEv06EG65RdkpKZ/uvrizjvRhwSuHNusiGdGdGD4PB6I4Ho0DCzHxPaZ
	 1kNPQlahhVmO70Bzl1ltIy2VGVBXOCl87Knlt9TMgiQCv/OSHk5kSfXnX+mOok5ZQbIHT
	 B/YfCIe3uUTFe7TM84t2hIVxS1APc9WR99ZQG/uNQcnG6HiFS+eYCHJ4dThiWxYYe3Ozu
	 b/fmN0NcXvF2ccxmBMMzAZmI0gc4/3lX1xaz9HuX8RMQCCG/t1htR2VGJNLTp62hHMlvX
	 Rcx3Wp2ZOUV//pkKyqRCU8tPDxHn3ees4Hd+wxaCCAxVEcbDxK2yPtf3dnKSGkEt2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMJiOMZw;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4233606A338
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4233606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMJiOMZw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346698; x=1827882698;
  h=date:from:to:cc:subject:message-id;
  bh=wCOvnX6G6bDWhpTLIcqkGY8KZB7vNbobSZr128JqeUk=;
  b=jMJiOMZw2a+uA5x958YfIu+1E8U5isdEI9BPOdHOtprGm/2YQAKUWkeM
   BPkoAy+uy1ThgYHWracM5wIkRUkrvrn5JpJ4eFzAo/UhLIQ8N2IEMt4NZ
   JwNZHxeo7zqXq6BKnYv3PkMlBmkWv9SZ/utIrJG77A9yqIPeJ+jVhyhRA
   wGXjk+eCfLLGfqF/10SQl47TATMZRnJmo8mjTHo6aPtZ4DzcsIhtzSEJA
   9Sljl6OSzIiIV40xVghKDs1yMWYHwYpIavAV1R78py7fugelkXgmr6Wn1
   qKk1tAFmZ9pGlWB52nHOMHx95ww3Cg8zEVgPioFoxBUydct9PJ/ehZiRy
   w==;
X-CSE-ConnectionGUID: wLbU/0XmRHCrYno9eJvNRw==
X-CSE-MsgGUID: TrhxMswLSwq3uN1ZJsMbqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="44797"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="44797"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:11:36 -0800
X-CSE-ConnectionGUID: tWofUctqQPGy+tl3dj+mDg==
X-CSE-MsgGUID: QKeYlpkTSsGyxjH9AUxFfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15598310"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 17:11:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHpk-0000000046g-32y3;
	Fri, 04 Dec 2026 01:11:32 +0000
Date: Fri, 04 Dec 2026 02:11:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [liveupdate:liveupdate-7.5 22/22] liveupdate.c:560:37:
 error: invalid application of 'sizeof' to incomplete type 'struct termios'
Message-ID: <20261204020625.ag61mSbz-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Pasha Tatashin <pasha.tatashin@soleen.com>
CC: Pratyush Yadav <pratyush@kernel.org>
CC: Mike Rapoport <rppt@kernel.org>
CC: kexec@lists.infradead.org
TO: Chris Down <chris@chrisdown.name>
CC: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
CC: Pratyush Yadav <pratyush@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git liveupdate-7.5
head:   6f8be8fa8e6f98d30949762d4e73cedad280dbdb
commit: 6f8be8fa8e6f98d30949762d4e73cedad280dbdb [22/22] selftests/liveupdate: Test ENOTTY for unknown ioctl numbers
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: powerpc64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261204/20261204020625.ag61mSbz-lkp@intel.com/config)
compiler: powerpc64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204020625.ag61mSbz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204020625.ag61mSbz-lkp@intel.com/

Note: the liveupdate/liveupdate-7.5 HEAD 6f8be8fa8e6f98d30949762d4e73cedad280dbdb builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   In file included from liveupdate.c:31:
   liveupdate.c: In function 'liveupdate_device_unknown_ioctl_number':
>> liveupdate.c:560:37: error: invalid application of 'sizeof' to incomplete type 'struct termios'
     560 |         EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
         |                                     ^~~~~~
   ../kselftest_harness.h:767:20: note: in definition of macro '__EXPECT'
     767 |         __typeof__(_expected) __exp = (_expected); \
         |                    ^~~~~~~~~
   liveupdate.c:560:9: note: in expansion of macro 'EXPECT_LT'
     560 |         EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
         |         ^~~~~~~~~
>> liveupdate.c:560:37: error: invalid application of 'sizeof' to incomplete type 'struct termios'
     560 |         EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
         |                                     ^~~~~~
   ../kselftest_harness.h:767:40: note: in definition of macro '__EXPECT'
     767 |         __typeof__(_expected) __exp = (_expected); \
         |                                        ^~~~~~~~~
   liveupdate.c:560:9: note: in expansion of macro 'EXPECT_LT'
     560 |         EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
         |         ^~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

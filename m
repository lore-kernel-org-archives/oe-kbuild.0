Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948383;
	b=cIhLODVr7MvMMjJU+53R/J93YC1jDLcUclKT42R581+j/SMWPhAcc9fIkSociPstuDm6
	 PDWDPMMxarU/VZTLRY3cXRf7NCfm8NELCdyNLXGC/51fSS+UxjuzAyc5FQOAWSZ4sKu8w
	 Pg80d+uQHnYIzXC/o1rvcxzJ0HNxTcVypnGDYFjzv1ZsvQb054Qq++08fd+fDDjbQnkyX
	 XHEAwcTVjgZTM0IDvqFJnaeM8T9wAzHB/CIxYrMPABtzzeV5lsFv4g7qGVV/q8d78Oa5W
	 yB4VG5alsDQ9eQ/ifRiBhWdROmnvIbfJc3faGmVOYQ7kkfhy70UsNEXtnntp67LxN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bPsKRzmgpY9bg2C3I6y2IDd3bQ05PW7lFR9xxi9iqwA=;
	b=mth7gw1bC2avIW+VZY395CMPrY5WxiN3Sbs60gGTslEYzUBLmQ9vxEpxlDiDpJcd7W/L
	 i9/7spYlinNpOBRW7MrDquIRST1pCSh6xMDJQHFtVoXbG4pr/xf3p/bnVOgn9Bm8T0VsT
	 B/0Nkw5X9FV8tTi9jCzi+CdH2n+wCx1fXYU3KPTnveN42t1EucHJw51xw6GdcGUU8Nyim
	 i2VsGctVhJ04pREpDHObFZJsGcAV6ZjGJwnXquXWijTIkUws26t1O7X5AIGjAhisc8FLj
	 /+NdZnTe9vM647040/3K6rAlQfisiDwajdLpeZtFUqOXwfcgDDceBTtwMLXPGC3qg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h5eRCVvX;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE7C606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 00:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h5eRCVvX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796948382; x=1828484382;
  h=date:from:to:cc:subject:message-id;
  bh=bPsKRzmgpY9bg2C3I6y2IDd3bQ05PW7lFR9xxi9iqwA=;
  b=h5eRCVvXvzAlu5Nj/r9gk/x9MQ1CwFdMsEswmSoN/1BkCk2CJKFAnPg/
   sRBF3vEBNdyfWk++8dgtEuqorb0Bs4iLkFvuuO25U11EB8fOaHVNF3mUc
   B+sJrLoi44zdDjaK5POU6vJZcI6bZfstnxH4UBr1F4xjtnfECQEVyZjty
   DvBIZFJIXESDy9ZWYsmk86ZNu2Sd0SqjmJRbCK9Rb6aftA0UBfAQIDVXN
   hHy47jx76gt4rvqoXC7JBu6h2av512Dtl97L8OGwA7fGUeRR3DHqQ7M4w
   XF+hPVQeezWLwQUf29cqOjhWtV5sdLEd65/ZR+zBongrxWVFe8AKoAYns
   g==;
X-CSE-ConnectionGUID: wEC8oDN0SPu7s7m/kMgJHw==
X-CSE-MsgGUID: lDYIGIWeTCWYd89Hso5uOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5972445"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5972445"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:19:42 -0800
X-CSE-ConnectionGUID: mfyyPtfxQUKdtbkJuYNOgA==
X-CSE-MsgGUID: IkrhuGrqSUSADrjg3M2wLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15602421"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 10 Dec 2026 16:19:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xboMM-000000001gF-2Mzc;
	Fri, 11 Dec 2026 00:19:38 +0000
Date: Fri, 11 Dec 2026 01:18:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [brauner-github:work.pipe.mutex.legible 28/36]
 splice_socket.c:270:20: error: 'struct tcp_info' has no member named
 'tcpi_bytes_received'
Message-ID: <20261211011314.UdYboJEG-lkp@intel.com>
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
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christian Brauner <brauner@kernel.org>

tree:   https://github.com/brauner/linux.git work.pipe.mutex.legible
head:   cacef235e74262450b29ae7999ae7838d77bc1c3
commit: ed17b8f9fe138b0ec597c81b245f67dd415b1e32 [28/36] selftests/splice: test splice() from a socket into a pipe
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261211/20261211011314.UdYboJEG-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211011314.UdYboJEG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211011314.UdYboJEG-lkp@intel.com/

Note: the brauner-github/work.pipe.mutex.legible HEAD cacef235e74262450b29ae7999ae7838d77bc1c3 builds fine.
      It only hurts bisectability.

All error/warnings (new ones prefixed by >>):

   splice_socket.c: In function 'tcp_bytes_received':
>> splice_socket.c:270:20: error: 'struct tcp_info' has no member named 'tcpi_bytes_received'
     270 |         return info.tcpi_bytes_received;
         |                    ^
>> splice_socket.c:271:1: warning: control reaches end of non-void function [-Wreturn-type]
     271 | }
         | ^

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

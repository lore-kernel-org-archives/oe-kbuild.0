Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395587;
	b=Ozkrq6UbMvRSvDWCpl20b6F0GfIvfxggZBxIa/yuBTKtKztQGSfAOWQ53NyVeDOco+kp
	 V98caZ8SPoNCSyJLOlmKm3Ux5WQW64aqjqzI4SwaSwhwrwIWD+lwShMW4QsjVW93ihY5x
	 9fPynjhsYzD6MUeob34j6JKgLb4xw4W3eGs2WwdepJKz5312VyWhrUeSb2wnLS7f8y5vM
	 /QvfM0cgDcz45NxO3cTBUqtuxOXtaxjSALAhOVapRD4uto8MlqJmc4sZ+3K2/zxbCpnng
	 ZLvJ0l1cxuiMWZdHjy2tHUeoUdcwJ+6+cBcma+ixTCCgMJVdGXQm0LDFR6e6pCGmR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=XCnuxnLX4RfWqlfB3G0xFem6MPCcEyIH1CW/8d5PaIU=;
	b=NROsu+OpZfuN7ISE+aDV6cwkU2xHgY8wZddogd0JpUdZH3DbKr7aK/S1KsUpqEFWp+vV
	 31y/u/SYdbENbhmwWweOiU/GXigU8zTBjddtzQ6/CNA75lo3jO2qzJjeGMzNi8Vfqzilr
	 Sjyg8bMsOTSI4v3jkY3i2zno1ELJzeW984Hlfrn/RWs53mlAnnJR00EiqNEj8zjwcC4HU
	 DtziDaMgwXHHZFPyttRCsGrY3rzxvBZ8zJ4EgpoybkOFS5tq2EnKDG3cLaCUjWzyNkqis
	 /XOUf9P20qvPnGOOmUTM9Jqo1pqh3ty8qM6tn80p9d06CQcdD4BdVL3AEEn4SYToJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JqAbh1vW;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A89606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 04:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JqAbh1vW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797395586; x=1828931586;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XCnuxnLX4RfWqlfB3G0xFem6MPCcEyIH1CW/8d5PaIU=;
  b=JqAbh1vWaQy6puf+Svj1OWSDkMFW6K4vTQ9C+xCbn/BAQQpEtvOG7nAS
   SgKz1HNqocdiLaDzvuAnWb0URHWFXTLuui/qLQlYgbiCVvbxZeDpIMTfy
   F9ySO2mncH2cAa2DdHponUa38Xl7wEXChZRkSIR728jHvs83c9xOho55J
   dHTkiax+1o6ug3MoEzEOEsjRQkTb+fEEJ0ZZXX5hpu8wAF02JjVo91VaZ
   m1jFidFffIzkHJw19/w/86Fc+1R7EawmPXvWElE19tJHFeElFJ+AQc/E2
   N4SteSR97mmVgoDGug74NCPrv++Hb6UasdWZgiEFc9I3imIfX9EGQ/wQs
   w==;
X-CSE-ConnectionGUID: /SFzrCu7RAOTSFmOqJb2Gw==
X-CSE-MsgGUID: +R1wVdNyTsiS1OVrlo3tIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6441715"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6441715"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:33:06 -0800
X-CSE-ConnectionGUID: j+NrrDsvR+uCElYui8kcOw==
X-CSE-MsgGUID: BXJEYYgsTbmTWhX6zGX4fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17469920"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 20:33:05 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdghK-00000000KOF-0WYP;
	Wed, 16 Dec 2026 04:33:02 +0000
Date: Wed, 16 Dec 2026 12:32:35 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] smb: client: check read caching and mandatory
 locks in strict splice_read
Message-ID: <20261216122735.a2D6SvXH-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261213210826.393215f323a91427@gmail.com>
References: <20261213210826.393215f323a91427@gmail.com>
TO: Peter Graham <petegeeg@gmail.com>
TO: Paulo Alcantara <pc@manguebit.org>
TO: Namjae Jeon <linkinjeon@kernel.org>
CC: Ronnie Sahlberg <ronniesahlberg@gmail.com>
CC: Shyam Prasad N <sprasad@microsoft.com>
CC: Tom Talpey <tom@talpey.com>
CC: Bharath SM <bharathsm@microsoft.com>
CC: linux-cifs@vger.kernel.org
CC: stable@vger.kernel.org

Hi Peter,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Peter-Graham/smb-client-act-on-a-pending-mapping-invalidation-before-caching-on-open/20261212-212640]

url:    https://github.com/intel-lab-lkp/linux/commits/petegeeg-gmail-com/smb-client-flush-dirty-pages-on-writable-handle-release/20261213-202955
base:   https://github.com/intel-lab-lkp/linux Peter-Graham/smb-client-act-on-a-pending-mapping-invalidation-before-caching-on-open/20261212-212640
patch link:    https://lore.kernel.org/r/20261213210826.393215f323a91427%40gmail.com
patch subject: [PATCH v2 3/3] smb: client: check read caching and mandatory locks in strict splice_read
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216122735.a2D6SvXH-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216122735.a2D6SvXH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216122735.a2D6SvXH-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/uapi/linux/posix_types.h:5,
                    from include/uapi/linux/types.h:14,
                    from include/linux/types.h:5,
                    from include/linux/kasan-checks.h:5,
                    from include/asm-generic/rwonce.h:26,
                    from ./arch/x86/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/cleanup.h:5,
                    from fs/smb/client/file.c:11:
   fs/smb/client/file.c: In function 'cifs_strict_splice_read':
>> include/linux/stddef.h:8:14: error: passing argument 7 of 'cifs_find_lock_conflict' makes integer from pointer without a cast [-Wint-conversion]
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
         |              |
         |              void *
   fs/smb/client/file.c:3823:54: note: in expansion of macro 'NULL'
    3823 |                                             0, NULL, NULL, CIFS_READ_OP))
         |                                                      ^~~~
   fs/smb/client/file.c:2235:62: note: expected 'int' but argument is of type 'void *'
    2235 |                         struct cifsLockInfo **conf_lock, int rw_check)
         |                                                          ~~~~^~~~~~~~
>> fs/smb/client/file.c:3821:21: error: too many arguments to function 'cifs_find_lock_conflict'
    3821 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
         |                     ^~~~~~~~~~~~~~~~~~~~~~~
   fs/smb/client/file.c:2233:1: note: declared here
    2233 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
         | ^~~~~~~~~~~~~~~~~~~~~~~
--
   In file included from include/uapi/linux/posix_types.h:5,
                    from include/uapi/linux/types.h:14,
                    from include/linux/types.h:5,
                    from include/linux/kasan-checks.h:5,
                    from include/asm-generic/rwonce.h:26,
                    from arch/x86/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/cleanup.h:5,
                    from file.c:11:
   file.c: In function 'cifs_strict_splice_read':
>> include/linux/stddef.h:8:14: error: passing argument 7 of 'cifs_find_lock_conflict' makes integer from pointer without a cast [-Wint-conversion]
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
         |              |
         |              void *
   file.c:3823:54: note: in expansion of macro 'NULL'
    3823 |                                             0, NULL, NULL, CIFS_READ_OP))
         |                                                      ^~~~
   file.c:2235:62: note: expected 'int' but argument is of type 'void *'
    2235 |                         struct cifsLockInfo **conf_lock, int rw_check)
         |                                                          ~~~~^~~~~~~~
   file.c:3821:21: error: too many arguments to function 'cifs_find_lock_conflict'
    3821 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
         |                     ^~~~~~~~~~~~~~~~~~~~~~~
   file.c:2233:1: note: declared here
    2233 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
         | ^~~~~~~~~~~~~~~~~~~~~~~


vim +/cifs_find_lock_conflict +8 include/linux/stddef.h

^1da177e4c3f415 Linus Torvalds   2005-04-16  6  
^1da177e4c3f415 Linus Torvalds   2005-04-16  7  #undef NULL
^1da177e4c3f415 Linus Torvalds   2005-04-16 @8  #define NULL ((void *)0)
6e2182874324727 Richard Knutsson 2006-09-30  9  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

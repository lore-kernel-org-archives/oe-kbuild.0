Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683407;
	b=Z9JwDmXOykJKqhYeMyWQhONErWgR/m8jSjMxQ6ZLSU2ptQdr2QUSKKpg/pVSQHivn2pV
	 7iwq7g5QVZDtAKfnweL58EFZByUgr87Jl1/6vQSM8juthIn8jEsaBCB1D9TDTADouej5s
	 B4HuvnB7Wf2JbpCXSuqRETxBWVkDsrniGpMr5h6Zhfb11xxrPiGCqpkMMxxaLfl1+3Cb3
	 NvLrRyL/zw2H9sY2ygwRoUWrkBNUUH+pJXG6JFQyvX4qZPH6n0VSnZgG58FafsGl18wIi
	 pVzqQnJh8EQCvWPzYMtsrrKD2rAFhPokCJOL7gW4WCWoBgDolaKsbbqO7waZTAUlTvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Yq+ixoC4K8k2YvbRusnuinSLeKD3ybGWnJthnGcmsLA=;
	b=Fywd1HaUOqGOUNEKNmaCLRYjLusjZjvhMxx/D/oWRyxi+c+lAQT8NdAXj01ecW1rl8Zy
	 DEFdBvvvgaBpFmRQvASA0HTLiUg4HuQOLbwa32AnzSAiHxOtistlgnn4ewyjba7GCNNuI
	 ciSHvORlHLtsl39Q9v8+PtJqazNpqgK4WOMqG+lBfyq+75z2zXcoHiBQ/ey+0zkLBCLmy
	 vHOxQ8xSPWuyK+5myZuGBmE+QwVJC2jbhxJotCZJFPQouW5Xd12lS+pjC2F93M3fCvjEY
	 Y3YXddqMKxHib/U5hHJHqIG/QoNKJtBFwhAPNvlfXYwy2eQfu+CnXmValLFxT4gSsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZyycxIhc;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9E6606A683
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9E6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZyycxIhc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683407; x=1830219407;
  h=date:from:to:cc:subject:message-id;
  bh=Yq+ixoC4K8k2YvbRusnuinSLeKD3ybGWnJthnGcmsLA=;
  b=ZyycxIhcygGS2E3q/OaRfSThOehJsxOoUD0OEoc4bZPFYurNcv8kmFwl
   n+Ko6GY/69PpBC6JUHZ3ZJrMSmW1eXSovgEP/j3rEK3V01MjcJU3DgaWt
   Ku8gNUfE48h+7Lz8ZZt1PBeF8wpuH6r6q3rcs2Tb3eP6Zk9oyc1VUblD1
   iKhvN5bN2KmHHNudr0fDOi3ESy2YoOLdxUv/p4Db66vmyqyUTzw32iIo5
   Jp23cF+Ut/+Hutt9d2KG7E7aBbbXp+QIgNNrNHC9WvUwlSiFbRNeun6Fo
   nPmvJTYRgFY+fC04dyxjeLrS1wTN4wsXet2Qv/7ftDgmgk8e1lTFMS4zQ
   w==;
X-CSE-ConnectionGUID: TVKten8dTqy86HquqcaFEA==
X-CSE-MsgGUID: 0pEmYTI4Sl6xHRhRbTiRYA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7602493"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7602493"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:16:47 -0800
X-CSE-ConnectionGUID: aHlt0sPCTbW0oLX1R2yyEA==
X-CSE-MsgGUID: n0z9HRSAQo+a6DUuHedOOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17993780"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 18:16:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5id-000000000DW-2E9m;
	Thu, 31 Dec 2026 02:16:43 +0000
Date: Thu, 31 Dec 2026 03:15:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fuse_mnt.c:46:49: error: parameter 6 ('flags') has
 incomplete type
Message-ID: <20261231031535.ehKgHylD-lkp@intel.com>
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
TO: Luis Henriques <luis@igalia.com>
CC: Miklos Szeredi <mszeredi@redhat.com>
CC: Amir Goldstein <amir73il@gmail.com>

Hi Luis,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 1ee5d3698ee66fa1cf2ed0b874caa8dcd59c6c7f selftests/fuse: convert fusectl test to fuse3
date:   3 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 3 months ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261231/20261231031535.ehKgHylD-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231031535.ehKgHylD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1ee5d3698ee6 ("selftests/fuse: convert fusectl test to fuse3")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231031535.ehKgHylD-lkp@intel.com/

All errors (new ones prefixed by >>):

   fuse_mnt.c:46:30: warning: 'enum fuse_readdir_flags' declared inside parameter list will not be visible outside of this definition or declaration
      46 |                         enum fuse_readdir_flags flags)
         |                              ^~~~~~~~~~~~~~~~~~
>> fuse_mnt.c:46:49: error: parameter 6 ('flags') has incomplete type
      46 |                         enum fuse_readdir_flags flags)
         |                         ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
   fuse_mnt.c: In function 'test_readdir':
>> fuse_mnt.c:51:35: error: 'FUSE_FILL_DIR_DEFAULTS' undeclared (first use in this function)
      51 |         filler(buf, ".", NULL, 0, FUSE_FILL_DIR_DEFAULTS);
         |                                   ^~~~~~~~~~~~~~~~~~~~~~
   fuse_mnt.c:51:35: note: each undeclared identifier is reported only once for each function it appears in
>> fuse_mnt.c:51:9: error: too many arguments to function 'filler'
      51 |         filler(buf, ".", NULL, 0, FUSE_FILL_DIR_DEFAULTS);
         |         ^~~~~~
>> fuse_mnt.c:52:9: error: too many arguments to function 'filler'
      52 |         filler(buf, "..", NULL, 0, FUSE_FILL_DIR_DEFAULTS);
         |         ^~~~~~
>> fuse_mnt.c:53:9: error: too many arguments to function 'filler'
      53 |         filler(buf, test_path + 1, NULL, 0, FUSE_FILL_DIR_DEFAULTS);
         |         ^~~~~~
   fuse_mnt.c: At top level:
>> fuse_mnt.c:138:20: error: initialization of 'int (*)(const char *, struct stat *)' from incompatible pointer type 'int (*)(const char *, struct stat *, struct fuse_file_info *)' [-Wincompatible-pointer-types]
     138 |         .getattr = test_getattr,
         |                    ^~~~~~~~~~~~
   fuse_mnt.c:138:20: note: (near initialization for 'memfd_ops.getattr')
>> fuse_mnt.c:143:21: error: initialization of 'int (*)(const char *, off_t)' {aka 'int (*)(const char *, long int)'} from incompatible pointer type 'int (*)(const char *, off_t,  struct fuse_file_info *)' {aka 'int (*)(const char *, long int,  struct fuse_file_info *)'} [-Wincompatible-pointer-types]
     143 |         .truncate = test_truncate,
         |                     ^~~~~~~~~~~~~
   fuse_mnt.c:143:21: note: (near initialization for 'memfd_ops.truncate')

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

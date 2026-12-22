Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944533;
	b=TMJVoL77dztQfrNa1y1vzKHF854Qw2CPhXwUggqknaeVMhLFMOyfYzXR+noV9t//u+tp
	 w3YIjC1ntxeHq1OEph7FJ9ySWUrhpsQb10v4uQ10AMLAQIhWB4szTCX7pediEZj4eWjUm
	 VVGQ44xRqKSMk6gyAyRkx5DFAepwoD+NzQNs3A23Gh5Rn/tFKMAhstqBlxe4XxCMMgxqb
	 1qmxul9RBxG1fCYdhbPQM1ehRZjfm7HdbBQizhdkM09eQSQX1CmiYv9agW/MbjTHcrywn
	 mLTvTFIyEdgm1tSR3L/Pq/nU13U4aWiuhAgTN7RqBHms3ntwqbLWU0ecug8P/cdc4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944533;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cp2Rgme+QlBXeKoUxehGoRxkH19G0ze0O58RyEW8n54=;
	b=xVcAIMwiRF92DaoaiwvFdrjTIECQHUzHDU+80t08TPcw3ZSN1aNITSxfVlDbXGFt+EWV
	 KGzPRy5p4Orfov77q9N9L7SEx9E+2acT7N/rEyy8BwmGueKUC3MJkoAw/JKFSIWCISC1D
	 hoBza9y1fSdAlN+oMDKgigfKD/+f6QAQJhYsDtINaTJw+RM8cicvEyC/LosWLVAkeJhAq
	 VW9VAjyA0LtawlxqV02L92bms9/cG6ezITlqW+u8JYhbn7ogTPbo4FvrSt78SX71qFamO
	 Cex3d1sHulXGIL6BMn1U1yUOQaajdopqowssBVPUADiw9Haj1fgG/Un4RDUfu84TOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZemguXTG;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D2606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 13:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZemguXTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797944533; x=1829480533;
  h=date:from:to:cc:subject:message-id;
  bh=Cp2Rgme+QlBXeKoUxehGoRxkH19G0ze0O58RyEW8n54=;
  b=ZemguXTGNdssE1+FXKChLYUFy+YfIHkviasS8XKl5tYTKj+kfZIQobXy
   AVC+Z3P5LP+14sJUVWOyL1eap8xeJWo2N9i5kwl7eokOoP5Nw9cVZ+My4
   9Bwi6birU0+eCR6LZsVg3dJpNd6fv5rnsBADf5kBL5lZc5EcxrRghSV4+
   yLw28b2pZwqaia/K87KPYoR/85hwdq4kCvBZd259JWWeBMqXTNPs+68K6
   GqxHkrKdlTvmuTFulN+/yjAAgknzW5RbPHfXCgd6MLt7UF03VtkkHYOT6
   Z6r4TJEROyzUkreNO2o+S1ec1vJXNoA0GpJ87lGwgxGKRCOUYN1QBnmKM
   w==;
X-CSE-ConnectionGUID: MSc8RxOVQiaeQ1FBB6onhA==
X-CSE-MsgGUID: Ve6YoAKQR2+z4wjrUXqodQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6950931"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6950931"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:02:12 -0800
X-CSE-ConnectionGUID: YGjNkX4PTY2iFvai9qFSQw==
X-CSE-MsgGUID: 5gYqhTEXTnWFHdcA/BdJkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16799562"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 22 Dec 2026 05:02:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfzVC-000000000qo-3TPr;
	Tue, 22 Dec 2026 13:02:02 +0000
Date: Tue, 22 Dec 2026 14:01:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fuse_mnt.c:46:49: error: parameter 6 ('flags') has
 incomplete type
Message-ID: <20261222135309.l3LAlK1d-lkp@intel.com>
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
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 1ee5d3698ee66fa1cf2ed0b874caa8dcd59c6c7f selftests/fuse: convert fusectl test to fuse3
date:   10 weeks ago
:::::: branch date: 12 hours ago
:::::: commit date: 10 weeks ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261222/20261222135309.l3LAlK1d-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222135309.l3LAlK1d-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1ee5d3698ee6 ("selftests/fuse: convert fusectl test to fuse3")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222135309.l3LAlK1d-lkp@intel.com/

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
   fuse_mnt.c:52:9: error: too many arguments to function 'filler'
      52 |         filler(buf, "..", NULL, 0, FUSE_FILL_DIR_DEFAULTS);
         |         ^~~~~~
   fuse_mnt.c:53:9: error: too many arguments to function 'filler'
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

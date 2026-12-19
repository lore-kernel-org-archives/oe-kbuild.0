Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666202;
	b=GsZwmOlCZ7sRBWGETbkqG1KT/Wt5sQcHMtNN7xJAJyIhHytIo+6QCJN0t1H5OjqlO9z5
	 ggOq8P8QGBZRTVQDkFJHjYAVIGGkim7B5aedm9DLmNG/rrLBaceY9wtu4V41nn1d2nLAU
	 y3JE+G/YyC21JWqqRxBKj/m6kwrZjDLgMO3ZzEU/LZWQCYPRz1mRPXUY40/xVSsklRbEx
	 Lq9T8YRnLy2sNoLBUOiSQk9D8fMDer48wfl3frPeXz9GKsLjDPvWPRCNI0/BSUBuJX6CW
	 yP54mbeCN+9Qv21M6lBZTY1HpofCJ8FRswoHpSS487nOloWWPnFqMbL6mtJdT2Ozysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=g77VinHA8PWimpnJ5WZIvkftG5g+9iqM7GrimPD7fAk=;
	b=ElqninadJ1CJu2V+Dpgqcb2XXGMUtrBn+8SCbN2bTztfPoFOMT/5/x+1QcE2/50uvLHy
	 jtt4ExgnPsVRt7zNUtH/hxs0Gcq1SZPyOlzyoZHPL4S++VyP+4v1t0XLQeJ70aaaYKRP7
	 8j8lqkp6jfjYyyy11n4MK+k8g1GorOSGaKsLFCANBsEI0qyb6Tu69pv//VgIiVzjfUQhb
	 wsdo3BPUEsZwkCuVI2y7E0ZLiKQAIIIBi3jbqPnIQl39JX5SVvaSxsC+OIboa7WRo4nr8
	 3A4R/uKGiDN15DshaaTDDYKbIu1vYv7IS2KY0JuuTaZJSOWvqstujb5Cpej2EcoeC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DCsR1Mbi;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DD1606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 07:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DD1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DCsR1Mbi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797666201; x=1829202201;
  h=date:from:to:cc:subject:message-id;
  bh=g77VinHA8PWimpnJ5WZIvkftG5g+9iqM7GrimPD7fAk=;
  b=DCsR1MbiLfUTvFXKICLZfNB4y50vy2Ocmgz80dORWt3wYQ5vjf80WL8p
   7XBGdadNV44s0KyzrvrIEu4c7eRVeMep4ybZrtOBpOx29WnmA5wj5R6+r
   PRoPShn+GHKWIDdpotmMUrPem0WpxjE+Puhppr42Bf9lU+2mg+UHeP4tA
   6ob9W9zbejPeuPFNR/zFQ2ZeROfwxMBAfT77yIgfYPZmJ4QLjxt2IHjvU
   RKogh4DGEvU97EuUouBnSCZnZ0G2NCwIJOqeXm5bW2ASj+oUViyXSeY3D
   i2YqFQyiXyjRZ1aj4r0NZAn1QoNYQkeRkJ+lOzq422+3UdYmfB+IUBfZX
   Q==;
X-CSE-ConnectionGUID: f1eD49QhTjyYTo7QYfKQCQ==
X-CSE-MsgGUID: UMf+E0fqQmuzYu+VfQlMvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832653"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6832653"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 23:43:20 -0800
X-CSE-ConnectionGUID: JmsAMbT1THayzTpGcB14zg==
X-CSE-MsgGUID: 7XTUlDkIRwi83BGq/ssgug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18118942"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 23:43:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xep65-000000004tB-2ugY;
	Sat, 19 Dec 2026 07:43:17 +0000
Date: Sat, 19 Dec 2026 08:43:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/compiler.h:63:3: error: '__if_trace' is static
 but declared in inline function '__memset' which is not static
Message-ID: <20261219084211.JsWn64BH-lkp@intel.com>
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
TO: Magnus Lindholm <linmag7@gmail.com>
CC: Matt Turner <mattst88@gmail.com>

Hi Magnus,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   01501348095533e86c662735e2b45e32950f77a6
commit: d1ee975398a357be8f56836a87ae55c51770e4f0 alpha: enable lockdep hardirq state tracking
date:   5 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 5 months ago
config: alpha-randconfig-r2305-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219084211.JsWn64BH-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219084211.JsWn64BH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d1ee975398a3 ("alpha: enable lockdep hardirq state tracking")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219084211.JsWn64BH-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/cleanup.h:5,
                    from lib/test_bitops.c:8:
>> include/linux/compiler.h:63:3: error: '__if_trace' is static but declared in inline function '__memset' which is not static [-Werror]
      __if_trace = {    \
      ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                                        ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
    #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
                               ^~~~~~~~~~~~~~
   arch/alpha/include/asm/string.h:36:3: note: in expansion of macro 'if'
      if (__builtin_constant_p(n)) {
      ^~
>> include/linux/compiler.h:63:3: error: '__if_trace' is static but declared in inline function '__memset' which is not static [-Werror]
      __if_trace = {    \
      ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                                        ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
    #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
                               ^~~~~~~~~~~~~~
   arch/alpha/include/asm/string.h:35:2: note: in expansion of macro 'if'
     if (__builtin_constant_p(c)) {
     ^~
   cc1: all warnings being treated as errors


vim +63 include/linux/compiler.h

a15fd609ad53a63 Linus Torvalds 2019-03-20  58  
a15fd609ad53a63 Linus Torvalds 2019-03-20  59  #define __trace_if_value(cond) ({			\
2bcd521a684cc94 Steven Rostedt 2008-11-21  60  	static struct ftrace_branch_data		\
e04462fb82f8dd9 Miguel Ojeda   2018-09-03  61  		__aligned(4)				\
33def8498fdde18 Joe Perches    2020-10-21  62  		__section("_ftrace_branch")		\
a15fd609ad53a63 Linus Torvalds 2019-03-20 @63  		__if_trace = {				\
2bcd521a684cc94 Steven Rostedt 2008-11-21  64  			.func = __func__,		\
2bcd521a684cc94 Steven Rostedt 2008-11-21  65  			.file = __FILE__,		\
2bcd521a684cc94 Steven Rostedt 2008-11-21  66  			.line = __LINE__,		\
2bcd521a684cc94 Steven Rostedt 2008-11-21  67  		};					\
a15fd609ad53a63 Linus Torvalds 2019-03-20  68  	(cond) ?					\
a15fd609ad53a63 Linus Torvalds 2019-03-20  69  		(__if_trace.miss_hit[1]++,1) :		\
a15fd609ad53a63 Linus Torvalds 2019-03-20  70  		(__if_trace.miss_hit[0]++,0);		\
a15fd609ad53a63 Linus Torvalds 2019-03-20  71  })
a15fd609ad53a63 Linus Torvalds 2019-03-20  72  

:::::: The code at line 63 was first introduced by commit
:::::: a15fd609ad53a631a927c6680e8fb606f42a712b tracing: Simplify "if" macro code

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Steven Rostedt (VMware) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

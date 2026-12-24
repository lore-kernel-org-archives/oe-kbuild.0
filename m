Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107181;
	b=v0MSYwa9gBb3iWk8/l0Um4tLN+aylwMa3ChaX6em3Xz4KpOTRVFl9sESZi9RFPn9Os7I
	 SxMDmptqsdMCDmU+FaPe2cfxsf1/5oadKjhfR5Qz+B58jtonwAyskjUwlukYy1sQp5JJu
	 0jeLCUB8pP0h6DDuM5gUtd8M2gLve5nlPPI9hzbJ+hnfRJNy5B+MAa/DMij7FbuAGODRV
	 M9mKw7S5kkQ70JSKIE6bmWdT2FeVpvZKuhccOzIheCIRnYc1wQ7m1gwBrWFBvaUUYg9e2
	 Wqk4VjNqJqb4ajDOFVyGWecHorUFa/sTX2+L3vOrX3y5qSsplFQl8ewaQ7zr05uJlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vUAF94t2JIwL3psGDj5r/8P5Qn6YYwiqeB9y929LGac=;
	b=o5Wnt4u0tbvsJUycsC435hH1PNoNKY4NNW1EODzJhriIdqLXriAqsoma3qE30BhTQYSP
	 NGBVcJ0cvxrBXr4EJe4L1DxUeSroVOYvTGSGa/b2GyuEusBvyGQAg0M0gZ8KuEbqUxrjh
	 1p50xHQjHgB9/ZhsAmY36zZvyWk1hPeF82nzGFfiOYXJ6ppFqqYEk1V8GflyC1FjSDKlM
	 L0YbjM1Xbf4ehTXfBtmOvc8qeqcAcVOIoWKd8eUAt3UVo+76QZMoumw7k8cybTM5e638r
	 CAPquiNM5mkLStBco7r8d5OFitFLHSLPADcSEyr1Crs3YoFcCgv5jXLg2LrD1SIqD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jd4xxfnM;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84799606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 10:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84799606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jd4xxfnM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798107181; x=1829643181;
  h=date:from:to:cc:subject:message-id;
  bh=vUAF94t2JIwL3psGDj5r/8P5Qn6YYwiqeB9y929LGac=;
  b=jd4xxfnMnuOW0ittXWzAKUwQxWZD/kPduIvBzvINFJv/LDCHj7QXyD1r
   8p/ihrjlz9H0ZKOO/F8EQB5aveBwJYrB1Xm+mrDb9hA705PCWbbe3s3aM
   8WrelVKujlhcsc9EadE187gDN0OTU4lWNzpzx7rqzAGEqxfIrPlL983Sk
   fKqVHUJcU6oe8Oak9efvbSQhFCHjQ9S1EC64rVJ0p1tycWSznMQbupwqo
   9vgmN+py2y0y55f0hnI2GZWEi+hbwswfjW4IvrSHA5Xe9Sju8yQaZIVJl
   iFWgv8lPamux0SQwwOtqYFQw7DvIIKniPj5aSVA5J9oBCXHqusn57vluF
   w==;
X-CSE-ConnectionGUID: uge7FM/zRpOqfQp6pYVDVQ==
X-CSE-MsgGUID: FAB9OWX3SMijaBipJb8wBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7246510"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7246510"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 02:13:00 -0800
X-CSE-ConnectionGUID: QuXhzZx8Q/OwVUZygt/8EQ==
X-CSE-MsgGUID: wQC1StlgSUyDkcNVQwBj/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19385323"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 24 Dec 2026 02:12:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgfoe-000000001mz-2F6D;
	Thu, 24 Dec 2026 10:12:56 +0000
Date: Thu, 24 Dec 2026 11:12:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/sh/include/asm/uaccess_32.h:182:1: error: impossible
 constraint in 'asm'
Message-ID: <20261224110643.LMvFQgoO-lkp@intel.com>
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
TO: Florian Fuchs <fuchsfl@gmail.com>
CC: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

Hi Florian,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
date:   3 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 3 months ago
config: sh-randconfig-r2304-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224110643.LMvFQgoO-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224110643.LMvFQgoO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224110643.LMvFQgoO-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/sh/include/asm/uaccess.h:77,
                    from include/linux/uaccess.h:13,
                    from drivers/gpu/drm/drm_property.c:24:
   drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':
>> arch/sh/include/asm/uaccess_32.h:182:1: error: impossible constraint in 'asm'
     181 | ({ \
         | ~~~~
     182 | __asm__ __volatile__( \
         | ^~~~~~~~~~~~~~~~~~~~~~~
     183 |  "1:\n\t" \
         |  ~~~~~~~~~~
     184 |  "mov.l %R1,%2\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~
     185 |  "mov.l %S1,%T2\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~~
     186 |  "2:\n" \
         |  ~~~~~~~~
     187 |  ".section .fixup,\"ax\"\n" \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     188 |  "3:\n\t" \
         |  ~~~~~~~~~~
     189 |  "mov.l 4f,%0\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~
     190 |  "jmp @%0\n\t" \
         |  ~~~~~~~~~~~~~~~
     191 |  " mov %3,%0\n\t" \
         |  ~~~~~~~~~~~~~~~~~~
     192 |  ".balign 4\n" \
         |  ~~~~~~~~~~~~~~~
     193 |  "4: .long 2b\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~
     194 |  ".previous\n" \
         |  ~~~~~~~~~~~~~~~
     195 |  ".section __ex_table,\"a\"\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     196 |  ".long 1b, 3b\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~
     197 |  ".previous" \
         |  ~~~~~~~~~~~~~
     198 |  : "=r" (retval) \
         |  ~~~~~~~~~~~~~~~~~
     199 |  : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     200 |         : "memory"); })
         |         ~~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess_32.h:136:3: note: in expansion of macro '__put_user_u64'
     136 |   __put_user_u64(x, ptr, retval);  \
         |   ^~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:72:3: note: in expansion of macro '__put_user_size'
      72 |   __put_user_size(__pu_val, __pu_addr, (size), \
         |   ^~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:20:26: note: in expansion of macro '__put_user_check'
      20 | #define put_user(x,ptr)  __put_user_check((x), (ptr), sizeof(*(ptr)))
         |                          ^~~~~~~~~~~~~~~~
   drivers/gpu/drm/drm_property.c:485:7: note: in expansion of macro 'put_user'
     485 |       put_user(property->values[i], values_ptr + i)) {
         |       ^~~~~~~~
--
   In file included from arch/sh/include/asm/uaccess.h:77,
                    from include/linux/uaccess.h:13,
                    from drm_property.c:24:
   drm_property.c: In function 'drm_mode_getproperty_ioctl':
>> arch/sh/include/asm/uaccess_32.h:182:1: error: impossible constraint in 'asm'
     181 | ({ \
         | ~~~~
     182 | __asm__ __volatile__( \
         | ^~~~~~~~~~~~~~~~~~~~~~~
     183 |  "1:\n\t" \
         |  ~~~~~~~~~~
     184 |  "mov.l %R1,%2\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~
     185 |  "mov.l %S1,%T2\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~~
     186 |  "2:\n" \
         |  ~~~~~~~~
     187 |  ".section .fixup,\"ax\"\n" \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     188 |  "3:\n\t" \
         |  ~~~~~~~~~~
     189 |  "mov.l 4f,%0\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~
     190 |  "jmp @%0\n\t" \
         |  ~~~~~~~~~~~~~~~
     191 |  " mov %3,%0\n\t" \
         |  ~~~~~~~~~~~~~~~~~~
     192 |  ".balign 4\n" \
         |  ~~~~~~~~~~~~~~~
     193 |  "4: .long 2b\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~
     194 |  ".previous\n" \
         |  ~~~~~~~~~~~~~~~
     195 |  ".section __ex_table,\"a\"\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     196 |  ".long 1b, 3b\n\t" \
         |  ~~~~~~~~~~~~~~~~~~~~
     197 |  ".previous" \
         |  ~~~~~~~~~~~~~
     198 |  : "=r" (retval) \
         |  ~~~~~~~~~~~~~~~~~
     199 |  : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
         |  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     200 |         : "memory"); })
         |         ~~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess_32.h:136:3: note: in expansion of macro '__put_user_u64'
     136 |   __put_user_u64(x, ptr, retval);  \
         |   ^~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:72:3: note: in expansion of macro '__put_user_size'
      72 |   __put_user_size(__pu_val, __pu_addr, (size), \
         |   ^~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:20:26: note: in expansion of macro '__put_user_check'
      20 | #define put_user(x,ptr)  __put_user_check((x), (ptr), sizeof(*(ptr)))
         |                          ^~~~~~~~~~~~~~~~
   drm_property.c:485:7: note: in expansion of macro 'put_user'
     485 |       put_user(property->values[i], values_ptr + i)) {
         |       ^~~~~~~~


vim +/asm +182 arch/sh/include/asm/uaccess_32.h

9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
0fb19dcb64ec4b include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @182  __asm__ __volatile__( \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
0fb19dcb64ec4b include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
0fb19dcb64ec4b include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
8b5dba9ea4a3f5 arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  204  __asm__ __volatile__( \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
0fb19dcb64ec4b include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
0fb19dcb64ec4b include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
8b5dba9ea4a3f5 arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
9b01bd9ee64088 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  

:::::: The code at line 182 was first introduced by commit
:::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.

:::::: TO: Paul Mundt <lethal@linux-sh.org>
:::::: CC: Paul Mundt <lethal@linux-sh.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

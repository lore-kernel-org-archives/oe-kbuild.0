Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192722;
	b=OdoxvS/pTNgbKDR+qqtVSsoEJkBPgSdYe2xvYv1STVftH400cFY7wGz013Nn8p71mcuI
	 oMmpk1v/cZ2gsXrA8U/8CqMCI+XZkWNhG8oE0hK8Met51HXDlTGFJbYCqLpGWbYXNPHkY
	 I/qUMUD85MMffO9SK8n4KNg7d2kSb6v28sTqPwnvjDYt38TU0xjwtm3dhDetzfU+xOmE0
	 VIPmY93ZKzMJaqUZANFOqo5d4WXTWEdT54GvIdibkCDoR1GGokPr2rban5iDiO4VnRRrP
	 EMji2IX2KhDo8FOuRXNao71Mmt99cdfkgLXlSK0wwdRVh45trqBh5bRzVJ4nt/+U6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=l4Qf4DHtTh1Eld64kVtyatjAyuftZLrN6EOKR1jYvvM=;
	b=m/hJy58oslo/1tuOrYOtahlft+b7Iut+ybyy6V7a2TCyEl8evU15iehwO4K0gn19IxpG
	 YeAcDtlS1l363HaRJR03AVt99uffgz1P15jm0opWXIrcBw2umFMjvlx1Is/Mb1nFru0KC
	 Cmy/69/7EjMoP4CT2Oo8E74KPzHoY5w/vet00Vx7bmTasrqhDLXv3f/KpLx93eQpTqoJC
	 oyTmVpKAP6tftC9LdmlE22afYgEU6F5wL1oXa0QL0pkir5lRbd3Ywtv851m+ilM2z9jql
	 scroiTJJocD8I67d6f0pVCW4TWyOLAGnKmq0SsUS+pF2USTXi3WSHIpdV1k63EtYdVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kllByZnX;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8ED606A321
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 09:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8ED606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kllByZnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798192721; x=1829728721;
  h=date:from:to:cc:subject:message-id;
  bh=l4Qf4DHtTh1Eld64kVtyatjAyuftZLrN6EOKR1jYvvM=;
  b=kllByZnXtqjr45E2X0HEvzj2kV+geOkcUozcFfoxU6XYeHJNYhz8GL2L
   OgplP7Ndpwm7aKEcP3/20a3plh79X+Oy+DTtR/Xtsr+UTV9ofkpVk4D/i
   HIC2KraYrxjoWkTzqO7jkcshNLchZY7LSTRScNbmv8UlsDsAn4Qw+GOXr
   BlGcQDBGAwaDjD2SrHAofY2ctO83IR6GYKY0X4xtLO4s+aBi8P5IzdqLo
   y4Lo2xFS27E20Vw6+XH9yOSZfNU/HP9V5cm0z1y+T0UfDHeP1vge8OzIl
   eHlxpyOozGRwvzMa6t9aoBf0gOJ4Uj3sayyfBLrsV0lKd4LJabZ8OMydh
   A==;
X-CSE-ConnectionGUID: WQWWgSXXQ1W4aMbu8b/+dw==
X-CSE-MsgGUID: Sz+XEH/FRJKrI4D9wSTiGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7204120"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7204120"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:58:40 -0800
X-CSE-ConnectionGUID: eQCEJhGgTSux+1Qyg7Z7dA==
X-CSE-MsgGUID: 2jd0JYd+S/qIOoXJupAIjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20042186"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 25 Dec 2026 01:58:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh24L-000000002JJ-2QaC;
	Fri, 25 Dec 2026 09:58:37 +0000
Date: Fri, 25 Dec 2026 10:58:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [paragon-software-group-ntfs3:master 37/43]
 arch/csky/include/asm/uaccess.h:147:9: warning: 'retval' may be used
 uninitialized
Message-ID: <20261225105421.fsDuew5a-lkp@intel.com>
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
CC: ntfs3@lists.linux.dev
TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: bc059fdd8e3bc5fc5439cbc30ee95c5969ef1631 [37/43] fs/ntfs3: support fiemap for compressed files
:::::: branch date: 23 hours ago
:::::: commit date: 23 hours ago
config: csky-randconfig-r2105-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225105421.fsDuew5a-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225105421.fsDuew5a-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225105421.fsDuew5a-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   In file included from include/linux/uaccess.h:13,
                    from include/linux/sched/task.h:13,
                    from include/linux/sched/signal.h:10,
                    from include/linux/rcuwait.h:6,
                    from include/linux/percpu-rwsem.h:7,
                    from include/linux/fs/super_types.h:13,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from include/linux/backing-dev.h:13,
                    from fs/ntfs3/file.c:10:
   In function '__get_user_fn',
       inlined from 'ntfs_fiemap' at fs/ntfs3/file.c:1502:4:
>> arch/csky/include/asm/uaccess.h:147:9: warning: 'retval' may be used uninitialized [-Wmaybe-uninitialized]
     147 |         __asm__ __volatile__(                           \
         |         ^~~~~~~
   arch/csky/include/asm/uaccess.h:187:17: note: in expansion of macro '__get_user_asm_64'
     187 |                 __get_user_asm_64(x, ptr, retval);
         |                 ^~~~~~~~~~~~~~~~~
   arch/csky/include/asm/uaccess.h: In function 'ntfs_fiemap':
   arch/csky/include/asm/uaccess.h:170:13: note: 'retval' was declared here
     170 |         int retval;
         |             ^~~~~~


vim +/retval +147 arch/csky/include/asm/uaccess.h

da551281947cb2c Guo Ren 2018-09-05  141  
e58a41c2226847f Guo Ren 2021-04-21  142  #define __get_user_asm_64(x, ptr, err)			\
da551281947cb2c Guo Ren 2018-09-05  143  do {							\
da551281947cb2c Guo Ren 2018-09-05  144  	int tmp;					\
e58a41c2226847f Guo Ren 2021-04-21  145  	int errcode;					\
e58a41c2226847f Guo Ren 2021-04-21  146  							\
e58a41c2226847f Guo Ren 2021-04-21 @147  	__asm__ __volatile__(				\
e58a41c2226847f Guo Ren 2021-04-21  148  	"1:   ldw     %3, (%2, 0)     \n"		\
da551281947cb2c Guo Ren 2018-09-05  149  	"     stw     %3, (%1, 0)     \n"		\
e58a41c2226847f Guo Ren 2021-04-21  150  	"2:   ldw     %3, (%2, 4)     \n"		\
e58a41c2226847f Guo Ren 2021-04-21  151  	"     stw     %3, (%1, 4)     \n"		\
e58a41c2226847f Guo Ren 2021-04-21  152  	"     br      4f              \n"		\
e58a41c2226847f Guo Ren 2021-04-21  153  	"3:   mov     %0, %4          \n"		\
e58a41c2226847f Guo Ren 2021-04-21  154  	"     br      4f              \n"		\
da551281947cb2c Guo Ren 2018-09-05  155  	".section __ex_table, \"a\"   \n"		\
da551281947cb2c Guo Ren 2018-09-05  156  	".align   2                   \n"		\
e58a41c2226847f Guo Ren 2021-04-21  157  	".long    1b, 3b              \n"		\
e58a41c2226847f Guo Ren 2021-04-21  158  	".long    2b, 3b              \n"		\
da551281947cb2c Guo Ren 2018-09-05  159  	".previous                    \n"		\
e58a41c2226847f Guo Ren 2021-04-21  160  	"4:                           \n"		\
e58a41c2226847f Guo Ren 2021-04-21  161  	: "=r"(err), "=r"(x), "=r"(ptr),		\
e58a41c2226847f Guo Ren 2021-04-21  162  	  "=r"(tmp), "=r"(errcode)			\
e58a41c2226847f Guo Ren 2021-04-21  163  	: "0"(err), "1"(x), "2"(ptr), "3"(0),		\
e58a41c2226847f Guo Ren 2021-04-21  164  	  "4"(-EFAULT)					\
da551281947cb2c Guo Ren 2018-09-05  165  	: "memory");					\
da551281947cb2c Guo Ren 2018-09-05  166  } while (0)
da551281947cb2c Guo Ren 2018-09-05  167  

:::::: The code at line 147 was first introduced by commit
:::::: e58a41c2226847fb1446f3942dc1b55af8acfe02 csky: uaccess.h: Coding convention with asm generic

:::::: TO: Guo Ren <guoren@linux.alibaba.com>
:::::: CC: Guo Ren <guoren@linux.alibaba.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

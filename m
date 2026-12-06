Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554794;
	b=0+p29DRUPVhtz1X35n1SbznFNPiBXHIryB37LiBktWKP4Ybuxclom0dBH6dwDVOMSgez
	 iFN794Dc7p358ie8mZAdMxlqC2GhHkIKFafMuB4ThvYKbwZpIVYXOujK9TW5MuOMQV+EX
	 vZl9e6qoYMQQje3ZCKEfAJ92yVt3VeBVvKtd6ZWluCtwerNmlbYizXZ7kYqT/fPHbFhMy
	 F17wJk/s+hdfUt701w0cfNPsk57PNEELG3FXp9v0JoymdLWJ4sgKHthN8cLnKmtv2XNBl
	 si7b704298Knmg84W/HNaGWzR4dzOL6D+Uheh1prORh9jXX+qpNl1rgS5tSSxhbQY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554794;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kEDoh4OlYz3FngNTrYbt5knmx/ggdvCQKUp+wcriN64=;
	b=JeX7aikI2QmSyX0z/uVSMRJqVDpHOXc8OHWAk9kwnGO4c5xePcRIkSzP101wB63tigTU
	 fFa6U+g2pN16XcBnBmblg5lNeAVytfoDFcoSxK32Bcav3AYFzihYIht5PzEiiDTFXVQog
	 Ps76cetCT+KXcEbX0gTU1y1wVF1x+pwAnbxlfNEnwXXXIFh7aY0GJ5x06r/01DT8zA4UC
	 Pg1v3VJEfOswYVvWBRaBqTBITCddG5PXb0oTnG1Mu82zWXHC9FCa3cMq1+kpLJp+51D1v
	 BjRX44RiCZu4JTnW8Nh5UXS2NUGW0O2ttvZA1rZaJweBzfShDv8NAN/6ieqcN5gdqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TmiNyCSs;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C66C606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 10:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C66C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TmiNyCSs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796554793; x=1828090793;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=kEDoh4OlYz3FngNTrYbt5knmx/ggdvCQKUp+wcriN64=;
  b=TmiNyCSsg5t+ZVcj3Wa0tPgXfK7FsyP9Zp5qbXhZgFI3Exa+usjED4YM
   Y7UAszutcecwxbhz7F91IXWo74rauEMy3BJgF7GOx/3ZTxzzXRf2qXNdi
   /VxsVPsxRwc5y+1bmTH3OGZbCODLzZZGeJleXlvhErnJD/Ac72Wpayz2t
   S5OiaWf9+0qxTE1pQjfYutu3vwLxBBaC89/j5m4JTSPDpbrSqgLFbyxka
   hToFwhkZwImf66mezfmePdlGqlOk/CGa+lD/Z9X90/zmM1VcNOs+BaXEk
   7QWQie4Vbzck4kQu4z8qGn5r58reL6jAsDP2nw0SZxjQzvSaehBtGJdmh
   Q==;
X-CSE-ConnectionGUID: zj7+IvK9QC2eUhG8qATEBQ==
X-CSE-MsgGUID: 8Dn73Uo9QfebWB/ETSaFYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5580110"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5580110"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 02:59:52 -0800
X-CSE-ConnectionGUID: WUS5q2SHTl6iFIDwIxoxdg==
X-CSE-MsgGUID: po64iM+hRpqqMMCfb+1lTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="16450460"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 06 Dec 2026 02:59:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa9y8-00000001nkn-24gj;
	Sun, 06 Dec 2026 10:59:48 +0000
Date: Sun, 6 Dec 2026 18:59:41 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Message-ID: <20261206184736.XcOaqJyb-lkp@intel.com>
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
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Juri Lelli <juri.lelli@redhat.com>
TO: Vincent Guittot <vincent.guittot@linaro.org>
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Christian Brauner <brauner@kernel.org>
TO: Kees Cook <kees@kernel.org>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: willy@infradead.org
TO: mathieu.desnoyers@efficios.com
TO: David Laight <david.laight.linux@gmail.com>
TO: Linus Torvalds <torvalds@linux-foundation.org>
CC: LKML <linux-kernel@vger.kernel.org>
TO: akpm@linux-foundation.org
TO: Yafang Shao <laoar.shao@gmail.com>
TO: andrii.nakryiko@gmail.com
TO: arnaldo.melo@gmail.com
TO: Petr Mladek <pmladek@suse.com>
CC: kernel-dev@igalia.com
CC: linux-mm@kvack.org
CC: linux-api@vger.kernel.org
CC: linux-trace-kernel@vger.kernel.org
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-3-98244983d8b3%40igalia.com
patch subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: nios2-randconfig-1001-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206184736.XcOaqJyb-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206184736.XcOaqJyb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206184736.XcOaqJyb-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from drivers/hwtracing/stm/core.c:10:
   drivers/hwtracing/stm/core.c: In function 'stm_char_write':
>> include/linux/string.h:115:22: warning: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     const char *__src = (src);     \
                         ^
   include/linux/string.h:83:2: note: in expansion of macro 'sized_strscpy_pad'
     sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) + \
     ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
    #define __CONCAT(a, b) a ## b
                           ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
    #define CONCATENATE(a, b) __CONCAT(a, b)
                              ^~~~~~~~
   include/linux/string.h:146:2: note: in expansion of macro 'CONCATENATE'
     CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
     ^~~~~~~~~~~
   drivers/hwtracing/stm/core.c:637:3: note: in expansion of macro 'strscpy_pad'
      strscpy_pad(comm, TASK_COMM_LEN);
      ^~~~~~~~~~~
--
   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from core.c:10:
   core.c: In function 'stm_char_write':
>> include/linux/string.h:115:22: warning: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     const char *__src = (src);     \
                         ^
   include/linux/string.h:83:2: note: in expansion of macro 'sized_strscpy_pad'
     sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) + \
     ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
    #define __CONCAT(a, b) a ## b
                           ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
    #define CONCATENATE(a, b) __CONCAT(a, b)
                              ^~~~~~~~
   include/linux/string.h:146:2: note: in expansion of macro 'CONCATENATE'
     CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
     ^~~~~~~~~~~
   core.c:637:3: note: in expansion of macro 'strscpy_pad'
      strscpy_pad(comm, TASK_COMM_LEN);
      ^~~~~~~~~~~


vim +115 include/linux/string.h

e6584c3964f2ff7 Kees Cook        2023-09-20   71  
e6584c3964f2ff7 Kees Cook        2023-09-20   72  /*
e6584c3964f2ff7 Kees Cook        2023-09-20   73   * The 2 argument style can only be used when dst is an array with a
e6584c3964f2ff7 Kees Cook        2023-09-20   74   * known size.
e6584c3964f2ff7 Kees Cook        2023-09-20   75   */
e6584c3964f2ff7 Kees Cook        2023-09-20   76  #define __strscpy0(dst, src, ...)	\
559048d156ff339 Kees Cook        2024-08-05   77  	sized_strscpy(dst, src, sizeof(dst) + __must_be_array(dst) +	\
559048d156ff339 Kees Cook        2024-08-05   78  				__must_be_cstr(dst) + __must_be_cstr(src))
559048d156ff339 Kees Cook        2024-08-05   79  #define __strscpy1(dst, src, size)	\
559048d156ff339 Kees Cook        2024-08-05   80  	sized_strscpy(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(src))
e6584c3964f2ff7 Kees Cook        2023-09-20   81  
8366d124ec937c3 Kees Cook        2024-02-02   82  #define __strscpy_pad0(dst, src, ...)	\
559048d156ff339 Kees Cook        2024-08-05   83  	sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +	\
559048d156ff339 Kees Cook        2024-08-05   84  				    __must_be_cstr(dst) + __must_be_cstr(src))
559048d156ff339 Kees Cook        2024-08-05   85  #define __strscpy_pad1(dst, src, size)	\
559048d156ff339 Kees Cook        2024-08-05   86  	sized_strscpy_pad(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(src))
458a3bf82df4fe1 Tobin C. Harding 2019-04-05   87  
e6584c3964f2ff7 Kees Cook        2023-09-20   88  /**
e6584c3964f2ff7 Kees Cook        2023-09-20   89   * strscpy - Copy a C-string into a sized buffer
e6584c3964f2ff7 Kees Cook        2023-09-20   90   * @dst: Where to copy the string to
e6584c3964f2ff7 Kees Cook        2023-09-20   91   * @src: Where to copy the string from
e6584c3964f2ff7 Kees Cook        2023-09-20   92   * @...: Size of destination buffer (optional)
e6584c3964f2ff7 Kees Cook        2023-09-20   93   *
e6584c3964f2ff7 Kees Cook        2023-09-20   94   * Copy the source string @src, or as much of it as fits, into the
e6584c3964f2ff7 Kees Cook        2023-09-20   95   * destination @dst buffer. The behavior is undefined if the string
e6584c3964f2ff7 Kees Cook        2023-09-20   96   * buffers overlap. The destination @dst buffer is always NUL terminated,
e6584c3964f2ff7 Kees Cook        2023-09-20   97   * unless it's zero-sized.
e6584c3964f2ff7 Kees Cook        2023-09-20   98   *
e6584c3964f2ff7 Kees Cook        2023-09-20   99   * The size argument @... is only required when @dst is not an array, or
e6584c3964f2ff7 Kees Cook        2023-09-20  100   * when the copy needs to be smaller than sizeof(@dst).
e6584c3964f2ff7 Kees Cook        2023-09-20  101   *
e6584c3964f2ff7 Kees Cook        2023-09-20  102   * Preferred to strncpy() since it always returns a valid string, and
e6584c3964f2ff7 Kees Cook        2023-09-20  103   * doesn't unnecessarily force the tail of the destination buffer to be
e6584c3964f2ff7 Kees Cook        2023-09-20  104   * zero padded. If padding is desired please use strscpy_pad().
e6584c3964f2ff7 Kees Cook        2023-09-20  105   *
e6584c3964f2ff7 Kees Cook        2023-09-20  106   * Returns the number of characters copied in @dst (not including the
e6584c3964f2ff7 Kees Cook        2023-09-20  107   * trailing %NUL) or -E2BIG if @size is 0 or the copy from @src was
e6584c3964f2ff7 Kees Cook        2023-09-20  108   * truncated.
e6584c3964f2ff7 Kees Cook        2023-09-20  109   */
e6584c3964f2ff7 Kees Cook        2023-09-20  110  #define strscpy(dst, src, ...)	\
e6584c3964f2ff7 Kees Cook        2023-09-20  111  	CONCATENATE(__strscpy, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
458a3bf82df4fe1 Tobin C. Harding 2019-04-05  112  
8366d124ec937c3 Kees Cook        2024-02-02  113  #define sized_strscpy_pad(dest, src, count)	({			\
8366d124ec937c3 Kees Cook        2024-02-02  114  	char *__dst = (dest);						\
8366d124ec937c3 Kees Cook        2024-02-02 @115  	const char *__src = (src);					\
8366d124ec937c3 Kees Cook        2024-02-02  116  	const size_t __count = (count);					\
8366d124ec937c3 Kees Cook        2024-02-02  117  	ssize_t __wrote;						\
8366d124ec937c3 Kees Cook        2024-02-02  118  									\
8366d124ec937c3 Kees Cook        2024-02-02  119  	__wrote = sized_strscpy(__dst, __src, __count);			\
8366d124ec937c3 Kees Cook        2024-02-02  120  	if (__wrote >= 0 && __wrote < __count)				\
8366d124ec937c3 Kees Cook        2024-02-02  121  		memset(__dst + __wrote + 1, 0, __count - __wrote - 1);	\
8366d124ec937c3 Kees Cook        2024-02-02  122  	__wrote;							\
8366d124ec937c3 Kees Cook        2024-02-02  123  })
8366d124ec937c3 Kees Cook        2024-02-02  124  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

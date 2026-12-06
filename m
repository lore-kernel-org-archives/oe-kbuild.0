Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548132;
	b=Ftnzi703MOW4J9X7+KLG9RQb5ro+IipF0YdB9XChX3jUgXjfuRzV8TgoGKvpFdSSMA6W
	 HPsawZ9oYwKISFQt3mpoW/DruwuqyCuhyAYeRW1IhGnFjoY1WAw84dKDJyUhVjtw3AwOx
	 HMpVErG2vm0DOtLgeRFCSRyaQe/5CRTSjmyxygZH6YQtRLuCtiAffMzfK2ZFMsKsCRUNm
	 K8ZgsClJefKQrNbwtePxZqWnoyX8wlxhD8zdRgpWFdZBHfn//zVeCPzxPFD3vUdnIixqA
	 m5k8phAHLEfimQ9pVGNJXBmt3NfwFsiq4Fdxe3PnL5O51EEyY6fL0Z2EEH9oIe7BW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=cwiqDHxY3KcMRkKmTNQSkc/iZyDFEQ0hAYQ5QOueyI8=;
	b=WNhV4AA98QRY5cBDIJtyQu2bz1u6bQA7/wHBqFHFj9UvpYgrWlyEgPaHpyDaeI22pmgz
	 hEt0D9o+dbF771PzsfVGJqOhrkglulZ8eNc/kaSm1rDZzjdGgzG+xf359mWRkTbz4vNVu
	 6wOnfKEdERvLBIzshT64caa6W6+NxlvevS3qrPmS0Qaab4bfuWufrKFFwVcPi4Gq/251n
	 pczFQqFrrDygysPAT4FBIKwfDDeb6EYA24QS6BB0k98x6vyUGFsV7o1ipKVKbTO0yAgzl
	 M0g2Nv17vggRL1mkNEC0UCpkpbJUnJcS9rTpVeQSZW6g8bJ9vZ9ajmtnfPbhUvYyK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n0Eb+P/D";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00485606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 09:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00485606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0Eb+P/D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796548131; x=1828084131;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=cwiqDHxY3KcMRkKmTNQSkc/iZyDFEQ0hAYQ5QOueyI8=;
  b=n0Eb+P/DLCmXoD6Qvgs8ksWkN3ni3yanQeDVdYFDqCJzWpkne4/cveCr
   K6LrLxuFxWgmiHjXisC+8kk1t3ozrlVw8JNl/AyT7drutUfbJtSgrTYLh
   3ibxEWqRcJicLJeMr6sLNBjCOtZMXXGLc88lzHgXQNGMGB7MZWQT5C15a
   8dnGTKxIBRszybY4aGXxkkEoio8lNBvaAnKigOcfuFjtltyMY+ibW2rQi
   zL6H7Nynqm8Pyiy9rdlb4b8CD7PinevCMb0IcGEN0pv5aiNvi7IA4qSix
   t9aQV1S9p5NpIz4Uy9GFWGyykIQDkPL7U4Szwu29SVNNjOpRsNp3GYo2m
   g==;
X-CSE-ConnectionGUID: YvD/3W3eTQWPK7UI12f53Q==
X-CSE-MsgGUID: HG6zb5uWStWDlfxRRIdgBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5399148"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5399148"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 01:08:49 -0800
X-CSE-ConnectionGUID: f6junszTRKemfa/c3d83jA==
X-CSE-MsgGUID: K9SNr0OoQLOrx1R4AR/idw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14889527"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 06 Dec 2026 01:08:47 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa8Ee-00000001nf3-1KvA;
	Sun, 06 Dec 2026 09:08:44 +0000
Date: Sun, 6 Dec 2026 17:08:39 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Message-ID: <20261206170223.e3UyTAYK-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-3-98244983d8b3%40igalia.com
patch subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261206/20261206170223.e3UyTAYK-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206170223.e3UyTAYK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206170223.e3UyTAYK-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from arch/x86/include/asm/paravirt.h:19,
                    from arch/x86/include/asm/irqflags.h:100,
                    from include/linux/irqflags.h:18,
                    from arch/x86/include/asm/special_insns.h:10,
                    from arch/x86/include/asm/processor.h:25,
                    from include/linux/sched.h:13,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from drivers/hwtracing/stm/core.c:10:
   drivers/hwtracing/stm/core.c: In function 'stm_char_write':
>> include/linux/string.h:115:29: error: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     115 |         const char *__src = (src);                                      \
         |                             ^
   include/linux/string.h:83:9: note: in expansion of macro 'sized_strscpy_pad'
      83 |         sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +        \
         |         ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
      25 | #define __CONCAT(a, b) a ## b
         |                        ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
      26 | #define CONCATENATE(a, b) __CONCAT(a, b)
         |                           ^~~~~~~~
   include/linux/string.h:146:9: note: in expansion of macro 'CONCATENATE'
     146 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
         |         ^~~~~~~~~~~
   drivers/hwtracing/stm/core.c:637:17: note: in expansion of macro 'strscpy_pad'
     637 |                 strscpy_pad(comm, TASK_COMM_LEN);
         |                 ^~~~~~~~~~~
--
   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from arch/x86/include/asm/paravirt.h:19,
                    from arch/x86/include/asm/irqflags.h:100,
                    from include/linux/irqflags.h:18,
                    from arch/x86/include/asm/special_insns.h:10,
                    from arch/x86/include/asm/processor.h:25,
                    from include/linux/sched.h:13,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from core.c:10:
   core.c: In function 'stm_char_write':
>> include/linux/string.h:115:29: error: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     115 |         const char *__src = (src);                                      \
         |                             ^
   include/linux/string.h:83:9: note: in expansion of macro 'sized_strscpy_pad'
      83 |         sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +        \
         |         ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
      25 | #define __CONCAT(a, b) a ## b
         |                        ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
      26 | #define CONCATENATE(a, b) __CONCAT(a, b)
         |                           ^~~~~~~~
   include/linux/string.h:146:9: note: in expansion of macro 'CONCATENATE'
     146 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
         |         ^~~~~~~~~~~
   core.c:637:17: note: in expansion of macro 'strscpy_pad'
     637 |                 strscpy_pad(comm, TASK_COMM_LEN);
         |                 ^~~~~~~~~~~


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

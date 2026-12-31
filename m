Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746022;
	b=3WOHe/oYT0QcqFYfCevKAaUqv9kgzFNaZtRGvMmo+t10xN/fL/EQlC4OnQXrJLJnaa5n
	 0nlFlV5uXeckp2GqlbjOtNKifnSykJqcxQaHl021xHjI2wJF5WfClDSz0XlkrxmwCCFnB
	 8GFf4Sdky5yxTmpsCrOUG/pxSicCzvtywUQKMcaIS5f5PaOjyqxXFjKQr+oVXoom0o7zI
	 jYJaXlXw2MlNdMlx5wJnRq+PmMNMOgYPxfwhfiwkSDL/nWuaG+tQ1jDsYKZK8k87xcAUH
	 AkEEknmAbA4g5igb3xOudq4xVK7+0q0XW5FnbPr9fSPnlvmqHFqdiXc4M+grx2FIkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Hyv25wHSlioHfZ+rUw7f17TNvsFepVwSEiUumRfWTzs=;
	b=hYEHlYmVzdwg/J9jq7NqAPpv9gywFUr9UTIdyKpLnesAqQtqymJmo+yUc9qRSI4TLKJ0
	 DmEkwk3/PZ162iir0EF4hDFotjCn+YG3KOHZiZ04xDdN5japojkrKoymNcLZ3rsMHb8eF
	 E+1GLkq99zT/gzznHZos2UvQHD9AnFhYm0BwOOUU83LSK8KuASfIgBidjzrMRzvXt2NGq
	 O3Pi3IPnl+D6ZWVXV3G3hNJTEk1r3Z4zsrzPzyLHT0S2Gskx+ucqsLqH1VoSSc29OjntW
	 TE6ZkqVNKmbhfCZvP4dHcvYPsKeUP5F8vSr2ZnXryFHLLDhkUxkvbNd3ef0ctuXUovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbIjukq6;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A856606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 19:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A856606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbIjukq6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798746021; x=1830282021;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Hyv25wHSlioHfZ+rUw7f17TNvsFepVwSEiUumRfWTzs=;
  b=fbIjukq6ed20ZTAgn9EztHhigQGdBQS4nzdmJLlYA9xQQEbutl2/Tu6A
   2CoKfrmfW4hE9doeBRxpaje20zZkGe/zfTRckq3M3gaN7VYRqZD7H3VxK
   0lxuNIaVsNPOg2rlXkSMQiq/GZaF3FiXa7VmYiZj+k34UGVd7QPxQ9ss4
   DiiV4gV7Re0pItlm9B+vY0gzj2d9hoARasxrYr7WcUr679GLqWZ4o5ZQQ
   PnxxvjTChj7L7Z5d7gopb62/Jl8a9FKNFqw8gxOTBFk8fi1Xpb53/Mo8C
   PaWoK5jN62eNAluVNaIX9hHCdhH709ytZ6MhDifbe2Pq5dL4e/xKg46+w
   Q==;
X-CSE-ConnectionGUID: elWXQZAOSF2VK6PX8B6mZg==
X-CSE-MsgGUID: UeP8j5DqR4i8nd8NyR08SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7565686"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7565686"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:40:20 -0800
X-CSE-ConnectionGUID: UO3DKxkgRA6/JcT/M4ZQcw==
X-CSE-MsgGUID: i0FBVWA2Sf2jqekh42AnJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20997298"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 11:40:19 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjM0W-000000000Zz-3eOD;
	Thu, 31 Dec 2026 19:40:16 +0000
Date: Thu, 31 Dec 2026 20:39:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231202942.78ODkf9E-lkp@intel.com>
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
In-Reply-To: <20261231105725.293069-12-david.laight.linux@gmail.com>
References: <20261231105725.293069-12-david.laight.linux@gmail.com>
TO: David Laight <david.laight.linux@gmail.com>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
TO: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
TO: Chuck Lever <chuck.lever@oracle.com>
TO: Daniel Thompson <danielt@kernel.org>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
TO: Jason Wessel <jason.wessel@windriver.com>
TO: Jeff Layton <jlayton@kernel.org>
TO: Jiri Slaby <jirislaby@kernel.org>
TO: Joel Fernandes <joelagnelf@nvidia.com>
TO: linux-kernel@vger.kernel.org
TO: Mark Rutland <mark.rutland@arm.com>
TO: Masami Hiramatsu <mhiramat@kernel.org>
TO: "Paul E . McKenney" <paulmck@kernel.org>
TO: Puranjay Mohan <puranjay@kernel.org>
TO: Randy Dunlap <rdunlap@infradead.org>
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Yury Norov <ynorov@nvidia.com>
CC: David Laight <david.laight.linux@gmail.com>

Hi David,

kernel test robot noticed the following build errors:

[auto build test ERROR on cel/nfsd-next]
[also build test ERROR on cel/nfsd-testing trondmy-nfs/linux-next rcu/rcu/dev v7.4]
[cannot apply to next-20261229 trace/for-next akpm-mm/mm-everything tty/tty-testing tty/tty-next tty/tty-linus akpm-mm/mm-nonmm-unstable linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Laight/tracing-Fix-nested-includes-in-trace_printk-h/20261231-105715
base:   https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux nfsd-next
patch link:    https://lore.kernel.org/r/20261231105725.293069-12-david.laight.linux%40gmail.com
patch subject: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: s390-randconfig-r2109-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231202942.78ODkf9E-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 485b3a68b5d0ba37f4ac754eb6e55f1223025ddb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231202942.78ODkf9E-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231202942.78ODkf9E-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/s390/kernel/ipl.c:2176:2: error: call to undeclared function 'tracing_off'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2176 |         tracing_off();
         |         ^
   1 error generated.
--
>> arch/s390/kernel/machine_kexec.c:255:2: error: call to undeclared function 'tracing_off'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     255 |         tracing_off();
         |         ^
   1 error generated.


vim +/tracing_off +2176 arch/s390/kernel/ipl.c

7dd6b3343fdc190 Michael Holzheu    2011-08-03  2173  
b44913fceb1324b Alexander Gordeev  2021-04-06  2174  void do_restart(void *arg)
8b646bd759086f6 Martin Schwidefsky 2012-03-11  2175  {
3ab121ab1866922 Michael Holzheu    2012-03-11 @2176  	tracing_off();
3ab121ab1866922 Michael Holzheu    2012-03-11  2177  	debug_locks_off();
3ab121ab1866922 Michael Holzheu    2012-03-11  2178  	lgr_info_log();
a795eeaf851b91c Sven Schnelle      2024-07-16  2179  	smp_call_ipl_cpu(__do_restart, arg);
8b646bd759086f6 Martin Schwidefsky 2012-03-11  2180  }
8b646bd759086f6 Martin Schwidefsky 2012-03-11  2181  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

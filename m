Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892118;
	b=rxybDtCmW/nGWiDphzeCahBIquRySkhoUyE7nH4bwn5Df77OJ+h982FGAj2mi1hSQvqH
	 i6PH0Md2CzplYS7xbBZEPknXKJ09f8Do9sib/20IeeLMoQq1NcV0aJUEZaJneD2Qfb5j/
	 ZulrM/1mgs5Z76UnOJV6iW2R7q2pdQ8ctJbrDPgU5U/e0pK3Au/kObocORxojKed4oDH8
	 Fz4c3rcaLPpmxc6y463uL/LvboIdTaKGERwYdywQ6ISfmG1TURPCL2EHWADDx7JXZKP+d
	 wgaJdjq1e/uANQ+6s3f7N2foW2Z9gmHySYaAUCLyaf9jfivMxQWEDI5eQ8URo4f4mwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892118;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=bBD+0Zxxx9TUKLwD7uV1h23NDte9ETGgcsGdF+9NUec=;
	b=mGOpP1PD8HpFGg4MtwltUyyOmpiyu+n9dcOhz5FGuS+yTjuKbBmf2ytl9Knoj09OLnfn
	 MDeuThE4OuObsdAjkUv5uXTLHb5Pea57JZS9QOU5JglOxeseL56uXbGG6XVeTd9wuoIpv
	 xi+LJ3ZJwO+V+1LXx+b2tGC8dzMawbwvv5wxermQ0ZaoPklXzCFN6ZUxsI92aFs99hGVs
	 9JA55WYkIqwdITRk4nv0amVTcl6NFKFUO1IhoVnujMbAxys7bGzxofgGFAw1YqsO1Yv4y
	 CdHl9OjvjE1ounAHKNz2BvTAFfmownxX6RRqkpr6d9USnYjHMEK/ru9ub7G98fzOCBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mMcH4SAM;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8432B606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 22:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8432B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mMcH4SAM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797892116; x=1829428116;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=bBD+0Zxxx9TUKLwD7uV1h23NDte9ETGgcsGdF+9NUec=;
  b=mMcH4SAMBNHGZPeD9IL36mN3Ew21jmlf74HXrZYyJXI3RODSCWtJfh2w
   EMC0ZasvxKSZdB1g8kn9h/BlHEwUDEY+UIGSlG5TkOb/VHINRXmHKCvSE
   d8fGAF9iG0ruDRfObKrkRs1+CVJGSNckgI0yI930zH6eXfO/XQqw06YFi
   mR/LFqGxX9qHIuODbwCt2PPiENv76zD/6WWYkAXb1p2/BPxD1F6nGRk4H
   JEFILrcKzbvVu7NiLWfcFTddyfNNk63P9lQMf3x32MYezrx3AiczPyfyg
   06Gw7nivDIsz7mW+Sg6YFY0XbYi152ETPROwCijk9N9pBXQi/Zh4M67iv
   Q==;
X-CSE-ConnectionGUID: ostHycDnRzu8GcsV5KvgXA==
X-CSE-MsgGUID: S3a9CoCmSb64W+qUYvCDbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7008655"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7008655"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:28:36 -0800
X-CSE-ConnectionGUID: KF1WyhlXTeaku6Sw/9HrJA==
X-CSE-MsgGUID: RWyNKSOOQEKqs5/dMEV39w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18761704"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 21 Dec 2026 14:28:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xflrs-000000000WZ-3I23;
	Mon, 21 Dec 2026 22:28:32 +0000
Date: Mon, 21 Dec 2026 23:28:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig
 as part of "make all"
Message-ID: <20261221232448.BnFrfGFm-lkp@intel.com>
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
In-Reply-To: <20261220024640.1480089-10-sashal@kernel.org>
References: <20261220024640.1480089-10-sashal@kernel.org>
TO: Sasha Levin <sashal@kernel.org>
TO: Nathan Chancellor <nathan@kernel.org>
TO: Nicolas Schier <nsc@kernel.org>
TO: linux-kbuild@vger.kernel.org
CC: Sasha Levin <sashal@kernel.org>
CC: Shuah Khan <skhan@linuxfoundation.org>
CC: linux-kselftest@vger.kernel.org
CC: Peter Zijlstra <peterz@infradead.org>
CC: Ingo Molnar <mingo@redhat.com>
CC: Arnaldo Carvalho de Melo <acme@kernel.org>
CC: Namhyung Kim <namhyung@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>
CC: Jiri Olsa <jolsa@kernel.org>
CC: Ian Rogers <irogers@google.com>
CC: Adrian Hunter <adrian.hunter@intel.com>
CC: James Clark <james.clark@linaro.org>
CC: linux-perf-users@vger.kernel.org
CC: "Thomas Weiﬂschuh" <linux@weissschuh.net>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Thorsten Leemhuis <linux@leemhuis.info>
CC: linux-kernel@vger.kernel.org

Hi Sasha,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Sasha-Levin/selftests-lib-mk-define-LINK-c-COMPILE-S-and-LINK-S-when-make-has-none/20261219-214632
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261220024640.1480089-10-sashal%40kernel.org
patch subject: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig as part of "make all"
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: um-randconfig-r2300-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221232448.BnFrfGFm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221232448.BnFrfGFm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221232448.BnFrfGFm-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> ffs-test.c:551:7: warning: variable 'len' is used uninitialized whenever switch case is taken [-Wsometimes-uninitialized]
     551 |         case PAT_PIPE:
         |              ^~~~~~~~
   ffs-test.c:572:9: note: uninitialized use occurs here
     572 |         return len;
         |                ^~~
   ffs-test.c:531:12: note: initialize the variable 'len' to silence this warning
     531 |         size_t len;
         |                   ^
         |                    = 0
   1 warning generated.
--
>> taskstats_fill_stats_tgid.c:31:22: warning: variable 'busy_sink' set but not used [-Wunused-but-set-global]
      31 | static unsigned long busy_sink;
         |                      ^
   1 warning generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132088;
	b=LbJupZC98SQwdsNdqA4mSnUhhaTxuXX5s1U3lWM770OFOOdodvyMlhNRxY8IhHePNq3N
	 sC8RcwKKNqhucIHYNEFkPoymMuoFFpB8CL7nlwVCgtTH6DPTdbaYGboyLdSftmmsa6u7E
	 e/zko8w8OBXNCktIrkd6ckIFR6BF16sMzuWj9QzrrbOU9UmpNzb0FpRwG0Qi7rrG2Q7p3
	 hk80GZJ1BKOYWsFG8OT4tRQnh4lOBX9aVx0gKz/itdEIwphxKyizGe4eA4MTcC5aaLxBk
	 uNFKnHhf3CC9TP9dmn2BuE5c6UECLuRrCxSyaAn0LecxZuPFibsdaHiQL0RtA7cr24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=ZhmU5doBHoCWBkh/uGk1yy+NjYXPmod1iszziRvEPcI=;
	b=hlNu1CRGIqZrJ0U99C92XrcEima4DIOY9sEqxvC5Le2sZpTzv6km1M/d8mAQHnKmMHJ3
	 xtvf3sAZTIYF64h7wzh2+MOB/upy8l8D71SaTKzyRSkyS7q5WXwIhPuNGKNI4D5aat06L
	 PAYYeYwjZJ6YOXAYQL39X8EpaAa6I+M26lkzYeWz2oiHoZAGsXcqGcj3jlnHZX9Xb2pvu
	 bwEvkFqJ9rIe4pN4vukAqkiToZeOuP+cM0JnQpy4DBfAxnGmlRuU3AYMwyRFJT1OgDZ8o
	 k8tVNKW/4rs4MHCF1kqNBtn5oBRaR+PvchYfK4bqObSHnoVsDUzU9Jm/Gv7VTOlaamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPBOkdB2;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5829606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 17:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5829606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPBOkdB2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798132088; x=1829668088;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ZhmU5doBHoCWBkh/uGk1yy+NjYXPmod1iszziRvEPcI=;
  b=GPBOkdB2Fs3mKEOHoznNBGQxphl9bxS2lHJ9qw+JLD++XJy42tphie0D
   bDeWMWf8gJ6lF5emChGkWm9elRyrxljfZ20WJEREmt0Ql8kP6S7OiSwlx
   dh7Mm/WzyFaKlVQ/TgTCDdNpRvt40rBAzfdTHgynfk/1CL6BsebtdB+f2
   4j56AnewdlDVawHs+8exYj1lwNaR+hhFhCaiEGxlgY/N5oE0vnwJw9Itc
   oem5bTJw2o+NBUXhkO7VdZdUe6AHDLAllu0q9vFNQmwvgx9KVq33H02r8
   owTIp0+uIPxZHr1SwrVlyVbu8W9mnPCxYEwZuBlUI9ieBRulWVUsLf7Ld
   w==;
X-CSE-ConnectionGUID: Fm/AuK7gRpas9prbMl04yA==
X-CSE-MsgGUID: A40VqfpWTw+hzLAIoTGKEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7267079"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7267079"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 09:08:07 -0800
X-CSE-ConnectionGUID: 3nbSCl6AT5e/UrLaxFzuYQ==
X-CSE-MsgGUID: TeJTc5YYRIWZ1GZt1mH3PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19741086"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 09:08:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgmIN-000000001uV-2RoT;
	Thu, 24 Dec 2026 17:08:03 +0000
Date: Thu, 24 Dec 2026 18:07:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig
 as part of "make all"
Message-ID: <20261224175800.73wuZIFb-lkp@intel.com>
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
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: x86_64-randconfig-r2301-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224175800.73wuZIFb-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224175800.73wuZIFb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224175800.73wuZIFb-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> ptrace_syscall.c:43:12: warning: variable 'nerrs' set but not used [-Wunused-but-set-global]
      43 | static int nerrs = 0;
         |            ^
   1 warning generated.
--
>> ioperm.c:25:12: warning: variable 'nerrs' set but not used [-Wunused-but-set-global]
      25 | static int nerrs = 0;
         |            ^
   1 warning generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050982;
	b=GtAvPVgYqojJJddPC1d/HXC67DSuJKJC4ITzNuf0fasnFDgcWT3Qp+TrX35H4CTOxwxt
	 d/ID0H1YPVhE3+cIRDpyTqV+1caf4i1QlkrXRCX16Vol/V3mR74zBi2JlYYMqEWgZu0zI
	 ppvCuMKbBE0A0Fim2V+EMMdFhx7bybZih+AuRK2X+s9sIOxFQ8bV3YJpVQPrL2o5EDvSK
	 kKTFgYyU8gEcHXnpWtNK89qNeV5wnGaNFVlJFR4MSVJO8HZbFar6ZN4q0z8NEcuvxpdej
	 7cws+Wzdgwloh1kZMoTPTUJ4szM73YoA5JaUtAYUxkS+PdRWW1MciHPKaE82Yk9X/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050982;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cMmTvvAdqKbASJ7PyY6f7TB6ozsEKjoGjerrmi6mr+g=;
	b=v4HnDUSHFwVIYnSDbNBF5WFQgyhjlMXCNfnt1DUQJUEtikyUkj3a8BPaz0720GGENPP5
	 t8B+PghoalzSLH+/4FqHdMCsou7IRYdhF27tIeOZAphbuZVDVXtEA2N1mu0M3Ej2Prb1R
	 4Ld7tDFjQzjv8uwyD71Io0b5FeFtnvgi+Q2IFfzpbfNOO+r7d+MGFDJKu54/2Cp1fEW94
	 SSm1C2i+riJoHqR0ARu//hrRG7+7NUUxFGj7eoMbmpWPJAjN31VKYEo0fjcCC8DyScEaZ
	 N97qcN4ytvb1O/Ij7JMehiJbNVMZNnZ+bKKPcsM5gHu5Fn5ObhMaoBlzFt4ps6TgCDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IDJWqz/Z";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7DD606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 04:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDJWqz/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797050982; x=1828586982;
  h=date:from:to:cc:subject:message-id;
  bh=cMmTvvAdqKbASJ7PyY6f7TB6ozsEKjoGjerrmi6mr+g=;
  b=IDJWqz/ZkCEc083Kvc6ePeSxCl0g6G2A1H+E2ZkvpX2r7vMh3AhDjfes
   SU6wy0Kw9oUV8K0o2BZ+zya2F3HGdUhUrPMz2xOsrZhtA3HeDwinCiFVI
   o46yQZkllMtKEAZkja1PUsmraM2Q88z+W39vpeG6VsR5gi5sjz/frM146
   aSKjMLtgQb7AsK7ZPi2L+Wi+aNo366evBOK4rGtTJCCxcz0Zn6ZYhQuSi
   JC9KGHaRvqSde4QARIq0L9hxIhdACl96a+v2KlZhFcmTTHIuzgmIs0iK3
   KsHr9xWLfBJnBSzM98/5Ta53fNDtReRG8V81swcfHYO3A1zjOA4w+AU7h
   Q==;
X-CSE-ConnectionGUID: UxQgYmU1TQ6uKKw+BDSO9w==
X-CSE-MsgGUID: Ewz4doZ0Sgys8BuryrsVLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053804"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053804"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:49:41 -0800
X-CSE-ConnectionGUID: 81W1xH+UTcuU+JTviwa6jw==
X-CSE-MsgGUID: JhrDl8RZSAWHB9GVrNDhyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15958027"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 11 Dec 2026 20:49:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcF3C-0000000026l-0APT;
	Sat, 12 Dec 2026 04:49:38 +0000
Date: Sat, 12 Dec 2026 05:48:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [gourryinverse:b4/mempolicy-fixes 7/7]
 ../kselftest_harness.h:773:49: warning: cast from pointer to integer of
 different size
Message-ID: <20261212054208.LdomxVaX-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Gregory Price <gourry@gourry.net>
TO: "b4-maintainer agent (cyber/gpt-6-cyber)" <agent@b4-maintainer.invalid>
CC: "Gregory Price (Meta)" <gourry@gourry.net>

tree:   https://github.com/gourryinverse/linux b4/mempolicy-fixes
head:   16eeb8c5ac598cf784b58751862a9b849deae2ec
commit: 16eeb8c5ac598cf784b58751862a9b849deae2ec [7/7] selftests/mm: cover mempolicy nodemask bounds
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: x86_64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261212/20261212054208.LdomxVaX-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212054208.LdomxVaX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212054208.LdomxVaX-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from mempolicy.c:11:
   mempolicy.c: In function 'mempolicy_setup':
>> ../kselftest_harness.h:773:49: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     773 |                         uintmax_t __exp_print = (uintmax_t)__exp; \
         |                                                 ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:774:50: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     774 |                         uintmax_t __seen_print = (uintmax_t)__seen; \
         |                                                  ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:781:49: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     781 |                         uintmax_t __exp_print = (uintmax_t)__exp; \
         |                                                 ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:782:50: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     782 |                         intmax_t  __seen_print = (intmax_t)__seen; \
         |                                                  ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:789:49: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     789 |                         intmax_t  __exp_print = (intmax_t)__exp; \
         |                                                 ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:790:50: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     790 |                         uintmax_t __seen_print = (uintmax_t)__seen; \
         |                                                  ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:797:49: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     797 |                         intmax_t  __exp_print = (intmax_t)__exp; \
         |                                                 ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~
   ../kselftest_harness.h:798:50: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     798 |                         intmax_t  __seen_print = (intmax_t)__seen; \
         |                                                  ^
   ../kselftest_harness.h:533:9: note: in expansion of macro '__EXPECT'
     533 |         __EXPECT(expected, #expected, seen, #seen, !=, 1)
         |         ^~~~~~~~
   mempolicy.c:28:9: note: in expansion of macro 'ASSERT_NE'
      28 |         ASSERT_NE(MAP_FAILED, self->mask);
         |         ^~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

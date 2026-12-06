Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556600;
	b=uChdfqaYac+/p853vqxTvATjf4PlRdbzewIuBLM81AscFY8XizA1sKRSqRYmGDm4O/HN
	 992aJ9nWTII3h3suXlMYIa4QvfiCLRU4/V0M/XApbJ/fT9hlEZtHluLISifr8mA/w+Uff
	 t2QXUzsY5yDOh7h0E400P4OE+YEnxbc8rAtn3FHn4DEGKgEhILd7R3/F6N4zYAJOG/K2v
	 /29ITWhNbyFViu2hZzIhqbluJXRYKaAVpuVcXtKT+IHWE3Tn7QP08B+1RSBrA2KLexDjX
	 HKO6cPcso1Rza2W/6t8Q33nLjIROWTuspMO89k5viXp/Q9Rbg9XJ880MEFTmfWgajNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bv5EVy4ZdxmbZVyLbsjZOrqSDaX7ORTT8vqTIqxbUWs=;
	b=BHnzXy4j6/b90TDpAbaxrLrDsyDnC9FNxd+nSc05S3s1B7yIAMCQPvF8rDSIZpwmZjow
	 wCMG/of39PP7wXNbKm5tFo9u8o1NnO6w0OVel+vSpXURDDpK8erOxBDaAVelC/5R+4ZoL
	 kIYyCtHVN/yUjFW/1kjZrDG1V6CjlgDwSz9wvs8ZTXuWuTAP/ubCvMUmbjIL/iqPV4yJd
	 Hj2ZUBo85JGp+q6KINPlPeD7NpHS6KBwGInzUEgpxImmHz8DeaFpGueyxTSYVZbfqzNNU
	 P4IBbJ7kBnFOB7dWrwk9q9n8wyVE4NAo5lU794AkESY4/+VXiKp1Ck4KJz83XEYg/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fzG7FljP;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C01606A330
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C01606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fzG7FljP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=bv5EVy4ZdxmbZVyLbsjZOrqSDaX7ORTT8vqTIqxbUWs=;
  b=fzG7FljPNCIgM716gsnW2wutgVB2wzwd2uEKqZNDW7H5YNnsbEisO7wD
   BSP0iRaR/XwrpToJMpapBf6pFCwjxRhwYO3xshy2nYayzeL2l2GVIH24g
   XYZLqqLgKhSyhwWKe1GS9uhMwog855b0puuPeyGZ2G39dHcLvHPq9YvNv
   MVKsq+dYiCRQFiL+l3yNcPsFoKZE/8/63/EFnXITf6S5ifv0l103zY6qg
   mAUwB2FJqjah188yypD/yWK5F4oeQ/jhDgBaKBf8VIAgaVZAU9PgIKy4W
   mBF8/96rmw3LgCGJZBmxYkuzOn3NDhvDsJ8vC+pU9LbWCHTYY/WzjvrdW
   w==;
X-CSE-ConnectionGUID: QUGYbzm+TeeJjSmeIcfFyQ==
X-CSE-MsgGUID: hZyhKNB8Rf6l17XcPQUALQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455589"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455589"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: fy+LkpF4TUmtKPL7LiwX6g==
X-CSE-MsgGUID: ffvj3g/tSjmzWwkfuij5+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693634"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yW-0a5F;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [char-misc:char-misc-next 19/36]
 lib/zlib_deflate/deflate.c:756:15-17: WARNING opportunity for min()
Message-ID: <20261206003012.mhOKgMiD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git char-misc-next
head:   aa1f7f6a5da9729b48d6d915d6eb50399760696b
commit: cb06eb8dd78b8f45e3ad18656573fe4669b47d44 [19/36] lib/zlib: update deflate to zlib 1.2.0.1 release
:::::: branch date: 27 hours ago
:::::: commit date: 27 hours ago
config: csky-randconfig-r2107-20261205 (https://download.01.org/0day-ci/archive/20261206/20261206003012.mhOKgMiD-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206003012.mhOKgMiD-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/zlib_deflate/deflate.c:756:15-17: WARNING opportunity for min()

vim +756 lib/zlib_deflate/deflate.c

^1da177e4c3f41 Linus Torvalds     2005-04-16  701  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  702  /* ---------------------------------------------------------------------------
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  703   * Optimized version for level == 1 or strategy == Z_RLE only
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  704   */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  705  static uInt longest_match_fast(
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  706          deflate_state *s,
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  707          IPos cur_match                  /* current match */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  708  )
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  709  {
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  710      register Byte *scan = s->window + s->strstart; /* current string */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  711      register Byte *match;                       /* matched string */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  712      register int len;                           /* length of current match */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  713      register Byte *strend = s->window + s->strstart + MAX_MATCH;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  714  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  715      /* The code is optimized for HASH_BITS >= 8 and MAX_MATCH-2 multiple of 16.
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  716       * It is easy to get rid of this optimization if necessary.
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  717       */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  718      Assert(s->hash_bits >= 8 && MAX_MATCH == 258, "Code too clever");
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  719  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  720      Assert((ulg)s->strstart <= s->window_size-MIN_LOOKAHEAD, "need lookahead");
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  721  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  722      Assert(cur_match < s->strstart, "no future");
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  723  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  724      match = s->window + cur_match;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  725  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  726      /* Return failure if the match length is less than 2:
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  727       */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  728      if (match[0] != scan[0] || match[1] != scan[1]) return MIN_MATCH-1;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  729  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  730      /* The check at best_len-1 can be removed because it will be made
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  731       * again later. (This heuristic is not always a win.)
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  732       * It is not necessary to compare scan[2] and match[2] since they
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  733       * are always equal when the other bytes match, given that
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  734       * the hash keys are equal and that HASH_BITS >= 8.
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  735       */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  736      scan += 2, match += 2;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  737      Assert(*scan == *match, "match[2]?");
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  738  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  739      /* We check for insufficient lookahead only every 8th comparison;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  740       * the 256th check will be made at strstart+258.
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  741       */
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  742      do {
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  743      } while (*++scan == *++match && *++scan == *++match &&
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  744               *++scan == *++match && *++scan == *++match &&
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  745               *++scan == *++match && *++scan == *++match &&
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  746               *++scan == *++match && *++scan == *++match &&
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  747               scan < strend);
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  748  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  749      Assert(scan <= s->window+(unsigned)(s->window_size-1), "wild scan");
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  750  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  751      len = MAX_MATCH - (int)(strend - scan);
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  752  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  753      if (len < MIN_MATCH) return MIN_MATCH - 1;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  754  
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  755      s->match_start = cur_match;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03 @756      return len <= s->lookahead ? len : s->lookahead;
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  757  }
cb06eb8dd78b8f Greg Kroah-Hartman 2026-12-03  758  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

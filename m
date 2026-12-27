Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379402;
	b=JBfGNqLobuAftfiiTCpnGHfO+DSB/jZS5DiATCxBK/ZIQKCDkaSO5HOrSQhU2LFl0fvX
	 +RtWfTWUJBFDzdAO/XMyGOhnKozWYIv6WOgbVgdLW80GUEMntHH1Djv5vuz4OkFcZnDhf
	 ttdQ+gQjCTU76t41Dzq1wTOm8V1AkKwLv7GzoDrjtQYwuQcN3PgIVkSU43V6Iu5hsrRuJ
	 HftaczBiHrRT5v+7g+79JVQbYj7PD1JKNEjCrU9eC6OuFJuTzRzInn77h0CfLmX3/mbmH
	 Oz9WXahzmlRsd4JZq+Pqd1vTEdxBUawQbCOLKj49boo+JSj5Nxj7H/H/fppkkCpcVYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HfI1D5LdX6M0L7WBqL3mzP2WOCPiAp8KHtBJzfJsMa4=;
	b=hNbeo3KwRqDqTLsz0CpoXjclT8H98RdOyI1A3fBuNvOQowSATx6RKgZarKdFkBXYQ7X7
	 5Qyhjy2VNLApi7UnM9JKIhkehZLIsO/iCotpK9Q8sOu/Mfd+ao2jjpIWDgKkk2foojZyY
	 dde3jxuPdpU6VV0p0Mlnjjrvogjf1ldQJsvU3ouRi1c5LTcXG2VKHkWiWctLFCll331Iq
	 U/GyX2zgFC8ngzaXZ8q5ODK6gZEwr3PP+PabWIe9uJ/Rw7zqiCz/b7aPyqu0q9A1y69V4
	 +XKe9AtMdcGUhPafM7JTgltSyDpDoC9bQPiTDgTfZ5rCmffeSHsxktoT8e9mNFQkAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGGFqbJS;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EF3606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 13:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6EF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGGFqbJS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798379401; x=1829915401;
  h=date:from:to:cc:subject:message-id;
  bh=HfI1D5LdX6M0L7WBqL3mzP2WOCPiAp8KHtBJzfJsMa4=;
  b=PGGFqbJSj91k4LqOra7nI9S/W7kc0rrrOePAGrI64AUEmFwJwUrXjAEu
   K1g6vbAjHYWwZcfDzh0aCgBdgZ6SJz+pDzX694IbkQ01fuGoqa2feVuO2
   kZg5/h7apTERblNKaEz3ifOy860mhv3dlpEDXK9cYcTxGVaUKz3tee44P
   qWHughRz77GFpbbQWyad01b3msoSMNANjKIqrnJvjPrLBpfNVml5Lm846
   8RGj5beaKSyAR22LdACe6opzTS/lZKTADXI84fDOGep57vgTL/6dOP3um
   gXtHaLssPD9RW0h1Yib8RVmN9XORgv5O/H7Zl6NsiFpLGuNQENeLHzyYP
   Q==;
X-CSE-ConnectionGUID: oj/qTzLIR6arBYETFzCj0A==
X-CSE-MsgGUID: 583sEuS5Tp+8QI4Lp6wxBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7226390"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7226390"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 05:50:01 -0800
X-CSE-ConnectionGUID: Rd5CvxdVRwaBWQ6pMJaTbQ==
X-CSE-MsgGUID: 8mz8AjUqSJiqPDxL13uQ9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20748045"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 27 Dec 2026 05:49:59 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhodI-00000000DSU-325z;
	Sun, 27 Dec 2026 13:49:56 +0000
Date: Sun, 27 Dec 2026 21:49:20 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}:216591: Error: operand 2 of 'l32r' has out
 of range value '4294704704'
Message-ID: <20261227213828.0pxtz4Ip-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Konstantin Khorenko <khorenko@virtuozzo.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Peter Oberparleiter <oberpar@linux.ibm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 56cb9b7d96b28a1173a510ab25354b6599ad3a33 gcov: use atomic counter updates to fix concurrent access crashes
date:   7 months ago
:::::: branch date: 3 days ago
:::::: commit date: 7 months ago
config: xtensa-allyesconfig (https://download.01.org/0day-ci/archive/20261227/20261227213828.0pxtz4Ip-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227213828.0pxtz4Ip-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 56cb9b7d96b2 ("gcov: use atomic counter updates to fix concurrent access crashes")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261227213828.0pxtz4Ip-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:216591: Error: operand 2 of 'l32r' has out of range value '4294704704'
   {standard input}:216606: Error: operand 2 of 'l32r' has out of range value '4294704668'
   {standard input}:216643: Error: operand 2 of 'l32r' has out of range value '4294704580'
   {standard input}:216656: Error: operand 2 of 'l32r' has out of range value '4294704548'
   {standard input}:216672: Error: operand 2 of 'l32r' has out of range value '4294704516'
   {standard input}:216707: Error: operand 2 of 'l32r' has out of range value '4294704428'
   {standard input}:216923: Error: operand 2 of 'l32r' has out of range value '4294703852'
   {standard input}:216938: Error: operand 2 of 'l32r' has out of range value '4294703816'
   {standard input}:216975: Error: operand 2 of 'l32r' has out of range value '4294703728'
   {standard input}:216988: Error: operand 2 of 'l32r' has out of range value '4294703696'
   {standard input}:217004: Error: operand 2 of 'l32r' has out of range value '4294703664'
   {standard input}:217039: Error: operand 2 of 'l32r' has out of range value '4294703576'
   {standard input}:217370: Error: operand 2 of 'l32r' has out of range value '4294702744'
   {standard input}:217385: Error: operand 2 of 'l32r' has out of range value '4294702708'
   {standard input}:217422: Error: operand 2 of 'l32r' has out of range value '4294702620'
   {standard input}:217435: Error: operand 2 of 'l32r' has out of range value '4294702588'
   {standard input}:217451: Error: operand 2 of 'l32r' has out of range value '4294702556'
   {standard input}:217486: Error: operand 2 of 'l32r' has out of range value '4294702472'
   {standard input}:217702: Error: operand 2 of 'l32r' has out of range value '4294701928'
   {standard input}:217717: Error: operand 2 of 'l32r' has out of range value '4294701896'
   {standard input}:217754: Error: operand 2 of 'l32r' has out of range value '4294701808'
   {standard input}:217767: Error: operand 2 of 'l32r' has out of range value '4294701776'
   {standard input}:217783: Error: operand 2 of 'l32r' has out of range value '4294701744'
   {standard input}:217818: Error: operand 2 of 'l32r' has out of range value '4294701656'
   {standard input}:218216: Error: operand 2 of 'l32r' has out of range value '4294700644'
   {standard input}:218231: Error: operand 2 of 'l32r' has out of range value '4294700608'
   {standard input}:218268: Error: operand 2 of 'l32r' has out of range value '4294700520'
   {standard input}:218281: Error: operand 2 of 'l32r' has out of range value '4294700488'
   {standard input}:218297: Error: operand 2 of 'l32r' has out of range value '4294700456'
   {standard input}:218332: Error: operand 2 of 'l32r' has out of range value '4294700372'
   {standard input}:218548: Error: operand 2 of 'l32r' has out of range value '4294699828'
   {standard input}:218563: Error: operand 2 of 'l32r' has out of range value '4294699792'
   {standard input}:218600: Error: operand 2 of 'l32r' has out of range value '4294699704'
   {standard input}:218613: Error: operand 2 of 'l32r' has out of range value '4294699672'
   {standard input}:218629: Error: operand 2 of 'l32r' has out of range value '4294699640'
   {standard input}:218664: Error: operand 2 of 'l32r' has out of range value '4294699552'
   {standard input}:218930: Error: operand 2 of 'l32r' has out of range value '4294705132'
   {standard input}:218946: Error: operand 2 of 'l32r' has out of range value '4294705096'
   {standard input}:218983: Error: operand 2 of 'l32r' has out of range value '4294705004'
   {standard input}:219012: Error: operand 2 of 'l32r' has out of range value '4294698668'
   {standard input}:219027: Error: operand 2 of 'l32r' has out of range value '4294698632'
   {standard input}:219064: Error: operand 2 of 'l32r' has out of range value '4294698544'
   {standard input}:219077: Error: operand 2 of 'l32r' has out of range value '4294698512'
   {standard input}:219093: Error: operand 2 of 'l32r' has out of range value '4294698480'
   {standard input}:219128: Error: operand 2 of 'l32r' has out of range value '4294698396'
   {standard input}:219138: Error: operand 2 of 'l32r' has out of range value '4294704632'
   {standard input}:219152: Error: operand 2 of 'l32r' has out of range value '4294704600'
   {standard input}:219187: Error: operand 2 of 'l32r' has out of range value '4294704516'
   {standard input}:219202: Error: operand 2 of 'l32r' has out of range value '4294704480'
   {standard input}:219218: Error: operand 2 of 'l32r' has out of range value '4294704448'
   {standard input}:219253: Error: operand 2 of 'l32r' has out of range value '4294704360'
   {standard input}:219268: Error: operand 2 of 'l32r' has out of range value '4294704328'
   {standard input}:219284: Error: operand 2 of 'l32r' has out of range value '4294704288'
   {standard input}:219318: Error: operand 2 of 'l32r' has out of range value '4294704208'
   {standard input}:219344: Error: operand 2 of 'l32r' has out of range value '4294697852'
   {standard input}:219359: Error: operand 2 of 'l32r' has out of range value '4294697816'
   {standard input}:219396: Error: operand 2 of 'l32r' has out of range value '4294697728'
   {standard input}:219409: Error: operand 2 of 'l32r' has out of range value '4294697696'
   {standard input}:219425: Error: operand 2 of 'l32r' has out of range value '4294697664'
   {standard input}:219460: Error: operand 2 of 'l32r' has out of range value '4294697576'
   {standard input}:219470: Error: operand 2 of 'l32r' has out of range value '4294703840'
   {standard input}:219484: Error: operand 2 of 'l32r' has out of range value '4294703804'
   {standard input}:219518: Error: operand 2 of 'l32r' has out of range value '4294703724'
   {standard input}:219543: Error: operand 2 of 'l32r' has out of range value '4294703664'
   {standard input}:219559: Error: operand 2 of 'l32r' has out of range value '4294703628'
   {standard input}:219596: Error: operand 2 of 'l32r' has out of range value '4294703540'
   {standard input}:219654: Error: operand 2 of 'l32r' has out of range value '4294703384'
   {standard input}:219670: Error: operand 2 of 'l32r' has out of range value '4294703348'
   {standard input}:219707: Error: operand 2 of 'l32r' has out of range value '4294703256'
   {standard input}:219736: Error: operand 2 of 'l32r' has out of range value '4294696872'
   {standard input}:219751: Error: operand 2 of 'l32r' has out of range value '4294696836'
   {standard input}:219788: Error: operand 2 of 'l32r' has out of range value '4294696748'
   {standard input}:219801: Error: operand 2 of 'l32r' has out of range value '4294696716'
   {standard input}:219817: Error: operand 2 of 'l32r' has out of range value '4294696684'
   {standard input}:219852: Error: operand 2 of 'l32r' has out of range value '4294696600'
   {standard input}:219862: Error: operand 2 of 'l32r' has out of range value '4294702884'
   {standard input}:219876: Error: operand 2 of 'l32r' has out of range value '4294702852'
   {standard input}:219911: Error: operand 2 of 'l32r' has out of range value '4294702768'
   {standard input}:219926: Error: operand 2 of 'l32r' has out of range value '4294702732'
   {standard input}:219942: Error: operand 2 of 'l32r' has out of range value '4294702700'
   {standard input}:219977: Error: operand 2 of 'l32r' has out of range value '4294702612'
   {standard input}:219992: Error: operand 2 of 'l32r' has out of range value '4294702580'
   {standard input}:220008: Error: operand 2 of 'l32r' has out of range value '4294702540'
   {standard input}:220042: Error: operand 2 of 'l32r' has out of range value '4294702460'
   {standard input}:220068: Error: operand 2 of 'l32r' has out of range value '4294696056'
   {standard input}:220083: Error: operand 2 of 'l32r' has out of range value '4294696020'
   {standard input}:220120: Error: operand 2 of 'l32r' has out of range value '4294695932'
   {standard input}:220133: Error: operand 2 of 'l32r' has out of range value '4294695900'
   {standard input}:220149: Error: operand 2 of 'l32r' has out of range value '4294695868'
   {standard input}:220184: Error: operand 2 of 'l32r' has out of range value '4294695780'
   {standard input}:220194: Error: operand 2 of 'l32r' has out of range value '4294702092'
   {standard input}:220208: Error: operand 2 of 'l32r' has out of range value '4294702056'
   {standard input}:220242: Error: operand 2 of 'l32r' has out of range value '4294701976'
   {standard input}:220254: Error: operand 2 of 'l32r' has out of range value '4294705052'
   {standard input}:220267: Error: operand 2 of 'l32r' has out of range value '4294701916'
   {standard input}:220283: Error: operand 2 of 'l32r' has out of range value '4294701880'
   {standard input}:220284: Error: operand 2 of 'l32r' has out of range value '4294704972'
   {standard input}:220320: Error: operand 2 of 'l32r' has out of range value '4294701788'
   {standard input}:220335: Error: operand 2 of 'l32r' has out of range value '4294704844'
   {standard input}:220344: Error: operand 2 of 'l32r' has out of range value '4294704820'
   {standard input}:220360: Error: operand 2 of 'l32r' has out of range value '4294701684'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

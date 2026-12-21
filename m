Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877464;
	b=1XbhBypWoSaCyRY8+zj+wd7LTqkB6NrHXz+Rt/MGuTKimZUlbY8RMTVrhMTRYmlqBkZD
	 R7Z+n2UPnpjmXwIrjVdIW/aPWscy0UQAYU1UsH5PDz3a9kbUEhz0/vU3VuQs0d/dGXgjf
	 2rKXMdFX7fNIIOMBRST0SlsQxktzotMNbIlvMZ2KoRIYz4jNnSOOW2YxwHSZ5iZuna9aU
	 PNqmVRXlyXBMHcnGKk/va+UT8oIdQl3YC37jnwwxej6OPi+JQTUwSdyff5XDuOsxCvDwe
	 iCeI530AIBzilMPcnWe532GoZuw911T8bz3pCe8WBU5x/V51PfLDSpqHShXgWNugo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TStr1b+fi803+lYNHJC8MuhAilGOi2PcwNZMZz/xuXc=;
	b=r6llVOMAusma+/6xSuVEBBq9st+PCsBB8yWEFL8k71FaxuzyllWYZdBJhCodqZ+vQg/W
	 FW4Bjyh80LcbG3MFFrXyuocT5IY/bq+tlADZtCUJjkOYOLYD+TK5e+FGJlodG417Vbp8p
	 Vgg0l07HizToGuKySu1h9oeWiTjWVLiaecVP6Jp6u5vuo4dMsfuOUH4AeqnsRmmSjyict
	 6F+0HZf0xz8A704NNmjomlEIHf/qkg6nu3WWL/Y69+18Og0l+06bKQ09LxmjgVOnxjI+U
	 vK7ZsOTAyheoEe6DyakCygwyHehXoeA697GRcUARHLFvHC2KJBu7flMD943rwDaeUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYwYN0MB;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF84606B848
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF84606B848
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYwYN0MB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797877462; x=1829413462;
  h=date:from:to:cc:subject:message-id;
  bh=TStr1b+fi803+lYNHJC8MuhAilGOi2PcwNZMZz/xuXc=;
  b=DYwYN0MBZivTekDj7xNQGx8YTJiQWL/fRupkD2TrW8zMn/ikClnFfR6t
   PG23Z6y0+K/KVODY9ZxbVpq0LxaomsKjmrw4KpwGljOMneE6j55F3ca8e
   7CRw+MiPsPGIT1lt02a/ph0m7S6ZLsJXQ3LylUoCqACbjQnOOpe1gu6Ug
   miE3QVVRHSwdinr2/6DMsN/YxOX/Ui/CHmbbNicsYrxWJkPZkX27T9FTB
   GoOzu332QEQtcSZ8SKaZBHTWRzglo97Klm9TVeqm8CTd6kZ54JZNcMmd/
   mIvH3FT9BzE7eNrrmDljfQCQGx3zkwTEgj+In+H6kYni192Bw/JsKJWhO
   A==;
X-CSE-ConnectionGUID: T2gko3FUSvCS0+p2X8VNVA==
X-CSE-MsgGUID: tzJ78Aj3Seeu21cQo6xhyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6898918"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6898918"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 10:24:22 -0800
X-CSE-ConnectionGUID: zhijDoT+RcubPYoJkGNILg==
X-CSE-MsgGUID: 9eaLL1HUT7OqfyiBzzTTVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19353579"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 21 Dec 2026 10:24:21 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfi3W-000000000TT-2k8Z;
	Mon, 21 Dec 2026 18:24:18 +0000
Date: Mon, 21 Dec 2026 19:23:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse:
 sparse: cast to non-scalar
Message-ID: <20261221192117.5HXNrTWh-lkp@intel.com>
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
TO: Florian Westphal <fw@strlen.de>
CC: Pablo Neira Ayuso <pablo@netfilter.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   64d0b2eb8742862beb59c400a33fafcf924f1165
commit: e80456d79ec83b00a6bd44c377684b1632ccc3c7 netfilter: ipset: remove need to allocate memory on delete operations
date:   4 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 4 months ago
config: alpha-randconfig-r2309-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221192117.5HXNrTWh-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221192117.5HXNrTWh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e80456d79ec8 ("netfilter: ipset: remove need to allocate memory on delete operations")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221192117.5HXNrTWh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   net/netfilter/ipset/ip_set_hash_netiface.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netiface.c:163:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netiface.c:163:25: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netiface.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netiface.c:384:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netiface.c:384:25: sparse: sparse: cast from non-scalar
--
   net/netfilter/ipset/ip_set_hash_netnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:153:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:153:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:154:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:154:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:394:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:394:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:395:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netnet.c:395:21: sparse: sparse: cast from non-scalar
--
   net/netfilter/ipset/ip_set_hash_net.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
>> net/netfilter/ipset/ip_set_hash_net.c:120:25: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_net.c:120:25: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_net.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_net.c:294:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_net.c:294:25: sparse: sparse: cast from non-scalar
--
   net/netfilter/ipset/ip_set_hash_ipportnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_ipportnet.c:141:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_ipportnet.c:141:25: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_ipportnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_ipportnet.c:401:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_ipportnet.c:401:25: sparse: sparse: cast from non-scalar
--
   net/netfilter/ipset/ip_set_hash_netport.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
>> net/netfilter/ipset/ip_set_hash_netport.c:136:25: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_netport.c:136:25: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netport.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netport.c:356:25: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netport.c:356:25: sparse: sparse: cast from non-scalar
--
   net/netfilter/ipset/ip_set_hash_netportnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast from non-scalar
>> net/netfilter/ipset/ip_set_hash_netportnet.c:160:21: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_netportnet.c:160:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:161:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:161:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c: note: in included file:
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast to non-scalar
>> net/netfilter/ipset/ip_set_hash_gen.h:368:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:440:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:460:22: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1333:40: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_gen.h:1341:48: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:457:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:457:21: sparse: sparse: cast from non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:458:21: sparse: sparse: cast to non-scalar
   net/netfilter/ipset/ip_set_hash_netportnet.c:458:21: sparse: sparse: cast from non-scalar

vim +368 net/netfilter/ipset/ip_set_hash_gen.h

f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  343  
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  344  #ifdef IP_SET_HASH_WITH_NETS
e80456d79ec83b0 Florian Westphal 2026-08-07  345  /**
e80456d79ec83b0 Florian Westphal 2026-08-07  346   * mtype_add_cidr - Add a CIDR entry to hash table bookkeeping
e80456d79ec83b0 Florian Westphal 2026-08-07  347   * @set: Pointer to the ip_set
e80456d79ec83b0 Florian Westphal 2026-08-07  348   * @h: Pointer to the htype
e80456d79ec83b0 Florian Westphal 2026-08-07  349   * @cidr: The CIDR prefix length
e80456d79ec83b0 Florian Westphal 2026-08-07  350   * @n: The index of the net_prefix array to add @cidr to
e80456d79ec83b0 Florian Westphal 2026-08-07  351   *
e80456d79ec83b0 Florian Westphal 2026-08-07  352   * Performs an update if @cidr is found, otherwise performs COW-style
e80456d79ec83b0 Florian Westphal 2026-08-07  353   * allocation and replacement via RCU.
e80456d79ec83b0 Florian Westphal 2026-08-07  354   *
e80456d79ec83b0 Florian Westphal 2026-08-07  355   * Return: 0 on success, negative error code on failure.
f690cbaed9fe4d7 Jozsef Kadlecsik 2015-06-12  356   */
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  357  static int
f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  358  mtype_add_cidr(struct ip_set *set, struct htype *h, u8 cidr, u8 n)
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  359  {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  360  	int i, j, found, len = 0, ret = 0;
e80456d79ec83b0 Florian Westphal 2026-08-07  361  	struct net_prefixes *nets, *tmp;
e80456d79ec83b0 Florian Westphal 2026-08-07  362  	struct net_prefix np;
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  363  
f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  364  	spin_lock_bh(&set->lock);
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  365  	nets = __ipset_dereference(h->rnets[n]);
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  366  	/* Add in increasing prefix order, so larger cidr first */
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  367  	for (i = 0, found = -1; i < nets->len; i++) {
e80456d79ec83b0 Florian Westphal 2026-08-07 @368  		np = READ_ONCE(nets->nets[i]);
e80456d79ec83b0 Florian Westphal 2026-08-07  369  		if (np.count)
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  370  			len++;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  371  		if (found != -1) {
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  372  			continue;
e80456d79ec83b0 Florian Westphal 2026-08-07  373  		} else if (np.cidr < cidr) {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  374  			found = i;
e80456d79ec83b0 Florian Westphal 2026-08-07  375  		} else if (np.cidr == cidr) {
e80456d79ec83b0 Florian Westphal 2026-08-07  376  			if (np.count < CIDR_MAX_COUNT) {
e80456d79ec83b0 Florian Westphal 2026-08-07  377  				np.count++;
e80456d79ec83b0 Florian Westphal 2026-08-07  378  				WRITE_ONCE(nets->nets[i], np);
e80456d79ec83b0 Florian Westphal 2026-08-07  379  			} else {
e80456d79ec83b0 Florian Westphal 2026-08-07  380  				ret = -EOVERFLOW;
e80456d79ec83b0 Florian Westphal 2026-08-07  381  			}
f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  382  			goto unlock;
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  383  		}
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  384  	}
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  385  	len++;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  386  	tmp = kzalloc_flex(*tmp, nets, len, GFP_ATOMIC);
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  387  	if (!tmp) {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  388  		ret = -ENOMEM;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  389  		goto unlock;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  390  	}
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  391  
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  392  	tmp->len = len;
e80456d79ec83b0 Florian Westphal 2026-08-07  393  	seqcount_spinlock_init(&tmp->seq, &set->lock);
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  394  	for (i = 0, j = 0; i < nets->len; i++) {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  395  		if (i == found) {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  396  			tmp->nets[j].cidr = cidr;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  397  			tmp->nets[j++].count = 1;
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  398  		}
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  399  		if (!nets->nets[i].count)
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  400  			continue;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  401  		tmp->nets[j].cidr = nets->nets[i].cidr;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  402  		tmp->nets[j++].count = nets->nets[i].count;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  403  	}
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  404  	if (found == -1) {
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  405  		tmp->nets[j].cidr = cidr;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  406  		tmp->nets[j].count = 1;
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  407  	}
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  408  	rcu_assign_pointer(h->rnets[n], tmp);
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  409  	kfree_rcu(nets, rcu);
f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  410  unlock:
f66ee0410b1c348 Jozsef Kadlecsik 2020-02-11  411  	spin_unlock_bh(&set->lock);
8e5fd2a55e2468f Jozsef Kadlecsik 2026-07-30  412  	return ret;
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  413  }
1feab10d7e6ddb5 Jozsef Kadlecsik 2013-04-08  414  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461746;
	b=fiM4cNuP7ZvlZgrjv6y/wSm118wmUG51lAGBCNwOPBpdFGiAosn1pqJeLpRTiDJ8nKqj
	 7i1G1U7cpsuCbMlAdg5fN8fLQ5RnErGMQFQa136HFXw72FlkAnwZzCkh4nwA+6mSKWFdu
	 v6Vnqbe9azLZ7CESVgEyjcfAYK+WT4Xu3guRlnQKivj+sz9JQodK6BWDP2cbxtBE+cXqg
	 rBK8a6faSorLJIvFGATERIzJEJ/345s0epvr1sXDI4rpEYC3dcE7VQOD0MrAxClZMEvPi
	 sfec/0wsOV8sQi7kQAKMCh1VJ+t2zbJdYeV4QCUDwkRsplXilXOq8gpCYZo+1bxvrbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461746;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HufQqrL2g6S2kVcmdpUu8ewYzmwhGLsUcpD04u5U4lI=;
	b=Dusv5O8fxZP0suLEJXFrnIgkm0pZycFc3i3rIjCBJ9XFRy34QMRC+rAQxjXlATqKNBR9
	 E/ksnTCMm3jPbMlZkpqS9Mw/yKvqTD32bck/oRcs4XhrWkg3Nu83X+j9SqPP/C6IOYcpq
	 7QUCrCJ/EBH4NosLi2idWEwJpixgR7J8OkPz0rCc17lkPmIj5C4hW+IH8s9n+GrBvJ/wT
	 NnnS0VjStfvz1ZMu/X5GmzblULGTSeZKcgNYKAhM/qvKAo9nZBgra3veA//yrokVLwPWZ
	 hy9h0AICaYJ4N1sQ6bghcwevUKHwn8fVDfjyiqtXIvDzsZgaGUoaovcsSTdrm51oTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CtlY+Kvd;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA67606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 22:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CtlY+Kvd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797461746; x=1828997746;
  h=date:from:to:cc:subject:message-id;
  bh=HufQqrL2g6S2kVcmdpUu8ewYzmwhGLsUcpD04u5U4lI=;
  b=CtlY+Kvdyqb9R+CKAwkklhzFJuPr5KeJ99ahGyHfmgJaqSTAwebG3NKw
   OSc/2RarHuOKwIkM4ayYlA6IOv1gST8fz65nE1LdGvRPhzZWJnHAiCdOV
   7ImHxkM+o8y4aslOiOfimv+Ecc8A3rcrEDeKMJ+UbOg4obEECMjjbWVVc
   TbwaSCYHmbWinoEy2gaWmulHAJaipWlPe2Y8wl2XQ8VQ7jyfo9u8ZWgvc
   6sqamlbeHSH4naumbMyZ7KeM5iTJvGKUZg0H56yM1qHBRi34+EDehmpnP
   LfR+0tFmqFj1HocgRLUYHmNb34srqpxFKfRNir67dFYl6OVDmm4yoYUSy
   A==;
X-CSE-ConnectionGUID: hSpzgnooSiya0JZ037JVwQ==
X-CSE-MsgGUID: wLkAeap/TA+VZWkFasZekg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6433908"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6433908"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:55:45 -0800
X-CSE-ConnectionGUID: 0GF7BC8rTsWNPuPnVvMYLA==
X-CSE-MsgGUID: ReAzeAJqSnKl2VB4FtOxTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17744681"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 16 Dec 2026 14:55:45 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdxuQ-00000000M0X-1Pah;
	Wed, 16 Dec 2026 22:55:42 +0000
Date: Thu, 17 Dec 2026 06:55:18 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}:188: Error: Insn b has an instruction mpyuw
 with limm in its delay slot.
Message-ID: <20261217064802.KPj0rMtQ-lkp@intel.com>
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
TO: Lachlan Hodges <lachlan.hodges@morsemicro.com>
CC: Andrew Pope <andrew.pope@morsemicro.com>
CC: Arien Judge <arien.judge@morsemicro.com>
CC: Ayman Grais <ayman.grais@morsemicro.com>
CC: Bassem Dawood <bassem@morsemicro.com>
CC: Chetan Mistry <chetan.mistry@morsemicro.com>
CC: Dan Callaghan <dan.callaghan@morsemicro.com>
CC: James Herbert <james.herbert@morsemicro.com>
CC: Sahand Maleki <sahand.maleki@morsemicro.com>
CC: Simon Wadsworth <simon@morsemicro.com>

Hi Lachlan,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   0c96cc29d5403fd53da416cbb3689282fecf5b24
commit: b1906cea00b021acea22460225401d5b27bc7c36 wifi: mm81x: add mm81x Wi-Fi HaLow driver
date:   5 months ago
:::::: branch date: 24 hours ago
:::::: commit date: 5 months ago
config: arc-allyesconfig (https://download.01.org/0day-ci/archive/20261217/20261217064802.KPj0rMtQ-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217064802.KPj0rMtQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217064802.KPj0rMtQ-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:188: Error: Insn b has an instruction mpyuw with limm in its delay slot.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

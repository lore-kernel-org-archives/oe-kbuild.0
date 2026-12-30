Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671458;
	b=IvlIl0u0Py2Hku+IB+3MFbVjCTkSkfqMO2632BH2j4VRtiOJbHL8QYcUI8YnUypfJNIm
	 8Bt3cdlTekrhxcmvpzZzb+8j89wQ95VkajPWWtltsJQJVu/yehkNzq1xSibX2NnwX3vV+
	 w67yi7dc2Pjf4LN/LO6P22h+s26jYZDYe1PKm73o9raKt8mePmCOexMsA7dsL/MEAkk/S
	 aqTlqgIY3WIyeejxSE4MDsTDpCNEeDYnudylF3d9KF+gY+3tV6xq3f95GiHp20rbgoA8W
	 AEHcMgCQWJ/wXX3QUdKvTDNyt2qwot6lYIEqhkFxhPyS3d8Ysji+92vADdpkH2dmIUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+u3m3rU01lz9MT5UQAmjq0/zu/TF7lI8TPyFM7zzkvo=;
	b=XfCKy8q/n6HJVBNRnoSHTKVo6syrJO5ucJHhLGN7CejJqayN5fnPaJrTCyPWFb0GyLZt
	 SzkO9KB43tEgF1MwCG1KBK136HG7E8NfyoiBxPDQCoURHIDqqfvAOqYOriJVbnlQ1+Jr1
	 kE7RrCaa+r5EKpseqI1SOBKNURLuz6jTaU2lMtSBhH3hMh79OniMocU0DDSEsnmKp+jDA
	 BX6y0X7ZpBCxgO1bQwCWeEToOpNaEtbGyjmGqPwARkZcNXMehAnFA8HCPOJpNUNmSdI4u
	 0cMMWuHb/dincUZleexlAawzAZ+Tj37gGlYxyypdvboKdRkGosn8ScPiGv8vdPAdJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1aB6lyU;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0B3606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 22:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1aB6lyU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798671457; x=1830207457;
  h=date:from:to:cc:subject:message-id;
  bh=HGgUw5tizPXFXomwBhzB06ldB+5qJK/fAhWdc9JxGHs=;
  b=c1aB6lyU44DyJ+0Vj15EETI/7qXmhYveC4eIi6bg7wdmvgu9aQHG9Wc/
   Itkp+lBGoqhtVUYItPG1KsWJr5rBlqFF8SgbcusiNR0QS4JcC2ZyD2YCa
   3VphM+UZZdTLmsh6kv/MytGHnRGKiJqhsUGfmRIqfi+xEuTIIunqyqtBo
   pRwc80i79N0uAdsgDoal5MwxQhMXmalgfKH1nrisy44zjyyFFQw86P+H1
   0AoL76KUZ4RE0DcpLjWJ1kq7zgi8DXjcR2oeeEfnXIa+Zl2QSkZ0PdEq5
   TMiSXWdzMBMqyBIz0WlFJi0zIuA3xG6cWtA+R4zYNb/Ikl9wca/Cm/pCC
   g==;
X-CSE-ConnectionGUID: y89XYZA1SSaJ44xLAIW5CA==
X-CSE-MsgGUID: gpi+xBuqRwuJ/FeRLsqo8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="1243369"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1243369"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 14:57:36 -0800
X-CSE-ConnectionGUID: OhPuLAuHTse+l2WqGjND1A==
X-CSE-MsgGUID: hf6OS/NaT2a4mfa60AIJjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20629385"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 14:57:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj2bt-0000000006B-2WZN;
	Wed, 30 Dec 2026 22:57:33 +0000
Date: Wed, 30 Dec 2026 23:56:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: camss-vfe.c:(.text.vfe_release_clock_rates+0x20): undefined
 reference to `clk_set_rate_range'
Message-ID: <20261230235533.RNCcH59E-lkp@intel.com>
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
TO: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
CC: "Bryan O'Donoghue" <bod@kernel.org>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: b3c9799138d8b822b49fee12dce25a6a605ffb5c media: qcom: camss: share VFE clock sources by the highest rate
date:   5 weeks ago
:::::: branch date: 22 hours ago
:::::: commit date: 5 weeks ago
config: m68k-randconfig-r2104-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230235533.RNCcH59E-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230235533.RNCcH59E-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230235533.RNCcH59E-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: m68k-linux-ld: DWARF error: could not find abbrev number 90
   drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_release_clock_rates':
>> camss-vfe.c:(.text.vfe_release_clock_rates+0x20): undefined reference to `clk_set_rate_range'
   m68k-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_get':
>> camss-vfe.c:(.text.vfe_get+0x146): undefined reference to `clk_set_rate_range'
>> m68k-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o:(.debug_addr+0x7d0): undefined reference to `clk_set_rate_range'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

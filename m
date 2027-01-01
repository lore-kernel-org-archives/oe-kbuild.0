Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789425;
	b=SA47DRk5bUIYKtTjeh4pW4ji8U0ZuvKMbxBhzLZWG2Wx9xS7fM/0SqgkxBtwsBsgbif5
	 AJTYCjHnShVP0v+IRrEPRcDT9xjIuv2+NCx608tPZQ/dwqmUcrkz/RI8BLMlCY3bIbhBc
	 OxVdLHxA4q/u2WKp+q9AVLPcyOIUUOYaC9vCR90/85OiPp/smv+Ii52RAQwbrX7/YwTVV
	 I4Afk0eGOQlBTi+6uHXR6OaXRFhXuQSU4VfzqF5EoCYK4nx6ORSKqWj9Nx1vLR6ArzunC
	 S9CIqZipqU9pM1J6+Eh0nqoDS/wvuh+fqF0Y8lHgTAum2pZcKs90lHmGCSuYeMpbTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LPQXg/EPipE+mRa1ZQ1W3SKMzducPYlyC5eW9shg9CA=;
	b=EiS+SkzmJR37yv5r6vBuHAH1k16TCeIgwTykPm17YCqkv3b3dgoWbkJ6v394BE6aNkhB
	 LvJxCXiBlr2MHQCKQgInAuQMmnkTdNuGfsXp6QXPJRR/DVN2Jyf7zYdG1JTx81PN6aZNi
	 ljYNrHMmv3AKEUAxyLvm70m0UM7iMQ7e/JAdmcJOIjsTdu3/OLHppoyN9EIjamUm/wZ9F
	 qXyCZxS0G957cPOlGGGhOY6ka8IOvjB476KKf5xL9scb+ChZ97IElv8zE32IOdaxQNiow
	 jHc8oKVZ3xbztArf9Q4jjepI2K6pknh4NP9JHyMYsQmGIfbvj81Sax+PgiI3ey/gSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WFDW1n13;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAA2606A683
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 07:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAA2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WFDW1n13
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789424; x=1830325424;
  h=date:from:to:cc:subject:message-id;
  bh=LPQXg/EPipE+mRa1ZQ1W3SKMzducPYlyC5eW9shg9CA=;
  b=WFDW1n132LkMk4QiZEU4eTKwXechWgIgdHnfF5qY4/69N8Lwf6NQ3zp8
   s14KNU73gA8HkY7GfTX/lK4ZE8oflUWzr9QwYw1MtaOlfZMT0t4xUZ91G
   xGC+DMuSH871VrqjBnJDceaR27y5U/3/jyOCP1xAX7Kii58CYpgPl/fk7
   YhNkDT2np5KMMTlJc5lLZDiVesKpFbO2Tt2K0aQDKgJnP5t4T5OGn3lcc
   fPWEhWVskvlCyRECwa4u7ua5gHi7wR8ZVjST4PYH58qHlmueQt37STItb
   ojQUe4KpQppJaQX1MoQGN9GdB0RK5CqYmO/7z+VPWoy+ky9i9619KFvPQ
   A==;
X-CSE-ConnectionGUID: I+t8ZhsyQ9KbbPW0lwwq0Q==
X-CSE-MsgGUID: Bh/nO8V5QhOYw56EbF3dXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7738359"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7738359"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:43:44 -0800
X-CSE-ConnectionGUID: VuSFUJU6RLu5Xwo51LT4FQ==
X-CSE-MsgGUID: MXsZNo/nRGmNdrjuLH5IUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21728975"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 23:43:43 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXIa-0000000035X-3It6;
	Fri, 01 Jan 2027 07:43:40 +0000
Date: Fri, 01 Jan 2027 15:43:06 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android14-6.1]
 arch/x86/kernel/apic/io_apic.o: warning: objtool:
 __acpi_get_override_irq+0xc3: can't find switch jump table
Message-ID: <20270101153206.X27F6nJJ-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   55c4cdd7af47e3f623de3de344a4600651348277
commit: 38f17d1fbb5bfb56ca1419e2d06376d57a9396f9 cpu: Re-enable CPU mitigations by default for !X86 architectures
date:   2 years, 8 months ago
:::::: branch date: 2 days ago
:::::: commit date: 2 years, 8 months ago
config: x86_64-allnoconfig (https://download.01.org/0day-ci/archive/20270101/20270101153206.X27F6nJJ-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101153206.X27F6nJJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101153206.X27F6nJJ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/x86/kernel/apic/io_apic.o: warning: objtool: __acpi_get_override_irq+0xc3: can't find switch jump table

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

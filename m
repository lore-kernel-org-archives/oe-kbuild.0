Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886711;
	b=Tf6KQ8gC74MgxM3Zj9Qsh/0YmAhUV3+Rm+EH8+l3uKHpb0ZC+PacupZEDxA4B5RqA1IL
	 nD7H0zkmprHftaiQ6c1F8jg8X3p4HOs7NhjDbDJVhNX6xtdaPNWGq3x5Kau0GN7u+ZcEQ
	 0kH0ZVqx6mvI0YXg/s4PabivhCZx5WZPmbOofjmGJIuPJjjS35Za7RCqYsZ7Vnp5cvwgS
	 EtFKPoJT+J3h1cJMkC05Yxdx1GmPirXBJ31eDONqtJxpOiLXub4724YPfjkKFh5Gk4sQO
	 Qd4yddkegBzKyFr9kp5SSitTnQbhrJjTqoBpXuvv0YPtFr2J8dcYyngQPnIw8/qrRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886711;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JHvbfNErozbAzZSVsnQZstBEkGgnOhlemMH0I+nPtzU=;
	b=5dJw+rXafaxK1gx7GTsJzcthlz4D5AVkBdRIeYRr2DZi/adQL+9K6kn35WTylvxvDsne
	 LFZT7m8zt2XKZK6GqKNifOA2hf9+aPkDd6ZMev2f8KB42ZnrCJPU+1FlmT3e/RBkrV8Mn
	 rHSXBghkaKYUgmFDS1mNBPcdzSPj1o6dTTktcRFb/E/6fR6CHv5p25YmuY8noKRrDU3EL
	 cRhMUMvHzhsOeUrEL1URdmuVPx0Ae/zw55yyQbk3xl/Z5BybS+4iyy8U/K/iGjpLlvpfz
	 BsnC548g3d7rINc/kh1QJ72u5jZ4lPMjIFtNv4xk9TZ9KsBGR6KoKwnDnarD4LdhgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kgbx7j43;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8BA606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kgbx7j43
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798886710; x=1830422710;
  h=date:from:to:cc:subject:message-id;
  bh=JHvbfNErozbAzZSVsnQZstBEkGgnOhlemMH0I+nPtzU=;
  b=Kgbx7j43fVkpdoKit8Z4mPWi/NOuLrsCxn7s8QEAW7tra9By0QRG8DdR
   oPfkiBEtZvSRYETJxKRbpbQKpvh7tEjxLTcvxa9SS3jOqmjXSk4B1775m
   AOix+2POeL17MR53h2fkJpOV1Tg78T+HeVyRsBZXC7p2GXez0vlLt9VjK
   Tvts1YZGJsBGOXAsE4Gzmjiw/s4M59h3NoAaBIUwslr+I1SrNRN1UnOD1
   7zHb87c0RE7YxtZV9CWEtroXaIAyDmACYIID2My2Wk0N5IIclydtpNodo
   C6OH0zx/KqihcB/U2FvvXyu3rEI00WzwOcyx27Q8/zVcXa2ZZoBHu2thz
   A==;
X-CSE-ConnectionGUID: 4Ww0TePyR3enak16PEuC6A==
X-CSE-MsgGUID: wwMiJh/zTlizOL7eJaukvg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7708624"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7708624"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:45:09 -0800
X-CSE-ConnectionGUID: H484R5dkSzePQxbVWo8ujg==
X-CSE-MsgGUID: 3LApsy8FTHyv7UQ074/a1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="12760944"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Jan 2027 02:45:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwbi-000000001F5-2T9L;
	Sat, 02 Jan 2027 10:45:06 +0000
Date: Sat, 02 Jan 2027 11:44:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bvanassche:thread-safety 532/612] Warning:
 drivers/usb/gadget/udc/pch_udc.c:1421 function parameter 'dev' not described
 in 'complete_req'
Message-ID: <20270102114208.omQ2xTCj-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: b117c045f4a263eb82373d5d15135ec109074606 [532/612] usb: Replace __context_unsafe() with __must_hold()
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20270102/20270102114208.omQ2xTCj-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102114208.omQ2xTCj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102114208.omQ2xTCj-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/usb/gadget/udc/pch_udc.c:1421 function parameter 'dev' not described in 'complete_req'
>> Warning: drivers/usb/gadget/udc/pch_udc.c:1448 function parameter 'dev' not described in 'empty_req_queue'
>> Warning: drivers/usb/gadget/udc/pch_udc.c:2050 function parameter 'dev' not described in 'pch_udc_complete_transfer'
>> Warning: drivers/usb/gadget/udc/pch_udc.c:2091 function parameter 'dev' not described in 'pch_udc_complete_receiver'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

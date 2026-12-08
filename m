Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764625;
	b=GSWzFLxRUlP3VvzdLZncR7996MZ5A32JlpcPvzfnL+YRw5G07wenGC6swdzWYJGhQppa
	 RDezuRiD+r3ZeZtP4/bsmP1kVagVmSFcnfy8j2lMmOXZu26S0dRoyf8CHQwtN1SfUovUA
	 qLCkKHnh+rD0euGTX9IY2fbWSw7XWtiwzGThfnSvenCGNiXE/Pg+qjVXZoST3LbasfkdQ
	 IV8ufqRGgvKC0dO5aFrct3BUF3gst8sCdWB5GimMAAr2cNb9dAAU61Iv8hrTe4R/zH5g9
	 fyvv7vdDWl4Jx/AN6H80SQlHqV0Q8LbeVNtUUAIqo9hC8DO5YYJeRsPL+lebdNNN0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764625;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yrNbeW/BvsrBdObdwjQA8tVmrikJbcFF16AjXAKtC9k=;
	b=l6FdsRk234odpyl5teUqoDRzsx2v2gRQ0VYxC4+ULLseY932kK9SEJzymG/UYWZX/P9f
	 NePJreCsn3Bci5+1oJifBbYXkk2UkXWQ+K9wVQQYyxas6pA9ivQlXWZyoqtdZXRdadiB+
	 rMTHkOp3qvZssJCb5boTmLOGf9Oicbmzuzl5xVZlWtTDGvGXyev8aKqPXvjc+0OR6NbOD
	 JOzKE6iZorgYYXPLylxsMM0RqeZ9bSBO2/IiZCj2YeLzbXv8/4Rp4jCuUHmXyZ/HwA2IN
	 QeNLKw2eJlBRWXWvNp1YLUR+b9fsLKf5QdTefDiW0QtpLpQjxExgZ3zaAsTFTundrNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nTaE/94M";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEE5606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 21:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nTaE/94M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796764625; x=1828300625;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=yrNbeW/BvsrBdObdwjQA8tVmrikJbcFF16AjXAKtC9k=;
  b=nTaE/94MzNL9J9iTNVZrZrUsfDG3F/ByHPfDLBPQ/E6YRP6L9Erg1p2T
   7+arUwxpPeFM02w4nRb6Y7v6JbF70tDiV/QZ6o85r1QHuBY+74owUEsqi
   iXRFVo3O+t3UXnu64sNIruX7MulzzngxcZ44kwEgDN2kYdQJQOjGF0o2e
   XreBeVVx/s/Qgmnh74DErU12/SZgFYBE+dYbviOBJ43/8HxTS+uXYkWc0
   SSnfniQVXDIrcCvwXlAbMMp04erWu/US90N3uHn/VRcshWrycZzi5adYs
   D2wgjkIw93+ECf8YaK2wKEva1WHEd8kMyHhEXilBGy9JFU4e6ctcHlT/V
   g==;
X-CSE-ConnectionGUID: gRnBbS+gQWilIsnMVe1P/Q==
X-CSE-MsgGUID: oYcJRQwCRUu/rm+dOspVTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5769769"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5769769"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:17:05 -0800
X-CSE-ConnectionGUID: 9Rf4tgv/SY+4iIv702hawA==
X-CSE-MsgGUID: 04Q9skkmSfawDpfrcSRvTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14861069"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 08 Dec 2026 13:17:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb2YY-000000000lK-0AdX;
	Tue, 08 Dec 2026 21:17:02 +0000
Date: Tue, 08 Dec 2026 22:16:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39] ERROR:
 modpost: kernel/time/aux_clock_test.ko: symbol 'tk_aux_capture_mono_conv'
 undefined!
Message-ID: <20261208221018.29KqJn43-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh (Schneider Electric)" <thomas.weissschuh@linutro=
nix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/auxclock-nanosleep
head:   589895d109b49cfdbab51f7b43557859bb5ba0d0
commit: 933dd3b92d5ba040a0a1efbea9ce72ce8bb0453b [15/39] timekeeping: Add a=
 test for auxiliary to monotonic clock conversions
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: i386-randconfig-2001-20261208 (https://download.01.org/0day-ci/arch=
ive/20261208/20261208221018.29KqJn43-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261208/20261208221018.29KqJn43-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208221018.29KqJn43-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: kernel/time/aux_clock_test.ko: symbol 'tk_aux_capture_mo=
no_conv' undefined!
>> ERROR: modpost: kernel/time/aux_clock_test.ko: symbol 'ktime_aux_to_mono=
' undefined!
>> ERROR: modpost: kernel/time/aux_clock_test.ko: symbol 'ktime_mono_to_aux=
' undefined!

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

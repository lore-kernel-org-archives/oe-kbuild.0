Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628042;
	b=Tj5pCD5/w7FO/Uh877ufAg7enBi5L+ICpUwvp+9jXFqDZHOGwZW9GuBTSHawXlNaZuUw
	 yqqcYk16f9AOGj8OKrw5lYp/P7pbKf2FLO2K82JI48UnP367xQ83mpI9NR30pIgNt2/3L
	 ZRdJ7dnysUOWV3rhZXiIGfrOtKRyOP/WM3cgcmQUdcFOSWwFhSIyWqfg3btEDKmE9MbFG
	 Xryj/cXZCI5lERaS+UcanNK8uz8YAbMTXkdEXkTtFakExmsj9cZyVoJcE8QlDNFGN0KnZ
	 V51IFzXDapq4asoxDQsWPosoO4CsjL0VhRoxWvTfGWi+c1Ra8Qen7fdVCr7Id9xXm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XmT1loUIhTPRzcvyNY4itxp3hUPF2wMkGpm3imueGbQ=;
	b=vS7/LHUhxYgLEOt3zWbuzwI1B6KBow9DneyJXbxHVpUggB0xYAR8G8uc8d2nyXWWvDqk
	 tB8gyTr3YF6ouYt2WO7L9XGJ2d/VQAC1VKUx2WBdheq08tbfOCt7VXsin+T54O5numF4l
	 ZXJv9DSmWQh0/W65zKq5fxrOlcBmZTkNQNwiWf4uyHzg3Onq/DDqlIJ9z+wj2NeSblzS4
	 rDdnFzYYVBv+CWf25YoZ14FbOumBbN50xvmGnwssJh6UZRaxSewAjqTcZbhjnHjIBjMWB
	 3IZWVsg7c8GrEiwFMMptTVYCzo1kwuDFt/I5wvJImVSY3AE5EQsBNzohV/E5KuRt70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4xCJdIv;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A336606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 10:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A336606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4xCJdIv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798628040; x=1830164040;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=XmT1loUIhTPRzcvyNY4itxp3hUPF2wMkGpm3imueGbQ=;
  b=D4xCJdIv3jkWXEUu/NXy8V1K+wROsJLQp4nHtX3p2y8860iDSPZhS1FG
   KsU0NtuWW3okm3zpQqV5DIba6X7lh4M7tWmjT5aiYfD0x+lYAp/AcvRdq
   H5fxC/yISqtZag/smy/CAN7OS/1R6ARIO55N9VmMo7g8C5e5kPg8LBc1m
   QiR4XPygEVKNfDLc/2CfgosvQ6o6ggDKJeze6KQFuIEfw15D1OL1kZLuc
   mgVfuxDPEWPPQVinMesgE2lXkudwSozq4H9cDu+tZWtz5DCEZ2fRgNmOP
   cKFG9lKePMjwU+Lm9VB4wNeEiLH4aEYviTeul90Fo7AZfPTKL6kIpRgEi
   w==;
X-CSE-ConnectionGUID: dd3p1IfjRh2ae2uMiPCdNw==
X-CSE-MsgGUID: JdJv9HVlRcSR9PtKTjmPaA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7566905"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7566905"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 02:53:55 -0800
X-CSE-ConnectionGUID: C3IXRa+HRwakhItiOtOKVw==
X-CSE-MsgGUID: xp7epRVYTH6SK5deswuo/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20329902"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 30 Dec 2026 02:53:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xirJX-000000004ar-3K16;
	Wed, 30 Dec 2026 10:53:51 +0000
Date: Wed, 30 Dec 2026 11:53:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 57/64] error:
 symbol '__export_symbol_tk_aux_capture_mono_conv' is already defined
Message-ID: <20261230115039.jVOftkGu-lkp@intel.com>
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
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: 7f901a590fad08d08f71a1dafbaa3a57e5869fd4 [57/64] deduplicate
:::::: branch date: 19 hours ago
:::::: commit date: 22 hours ago
config: i386-randconfig-2200-20261229 (https://download.01.org/0day-ci/arch=
ive/20261230/20261230115039.jVOftkGu-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7=
f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261230/20261230115039.jVOftkGu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230115039.jVOftkGu-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: symbol '__export_symbol_tk_aux_capture_mono_conv' is already defi=
ned
   1 error generated.

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

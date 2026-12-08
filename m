Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772072;
	b=f5jfFgNnY9noKkpqfKgTbIgrvw2bSMMKtOVh0oAMlHFcW/D6pBWmNWa/YMujvmBVFilF
	 hl2mKaFaMPKIdlTpvi3HQRV14y4s2+Uihzkig3BQaDB2vNGuWWYAWdnu+eNzZj9IJawvS
	 vgsFJA57LKkPXEEedjkU6Nb3xqeWxGwe9qsAbO0d4GR3bMkvt34sb9nAJiMNULqYhd5j0
	 WTGJK1e6I9bIISqvW0cghkWKU7ImIb/qGfiB1ITENwtpVyQUEfCsj7RwqMltTGHgBinIZ
	 R5zWn+bIAdt2JEiQLqQJHVcCUPR7F6UVwjEXQIRS3W0BDnF1OcP55lOJumO6UO8sS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aQRyf16TBwqj5G1F/lVqkLTWE6PFWN1Z+ojiqdsufJc=;
	b=v53+uw2fgbhQrRqolVAIY+twoUfv4Xuapch/oQJJl1Bhcz/IJvC1YY0aFi6Pi0H1MGKN
	 QyNE8meinkkhGtwaXCPcqGv2LgJRMksVZHJJQBoWAzWO7anJ8N5t3m/sO19PtZd+lgNRx
	 1JZEHosbfRXSICPHlUkcmpUZEyh6RCXyCALMiahInzL58H8Qk80ph32EWiggMLVvEQaPz
	 E0RCfN6xAFDJSvpjSENdh5LApuWvPbjHLUoVff7xVdoblj/gct6t+Ztv/W9pNbanGuJCX
	 JfdvonnMDQNnYW6ZZ2UsgcT0P+pX6q0w7hKKCQB6P8yXU4Qh/L5wiQawpy2C5ZSyrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFSlQ+1i;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFE3606A32F
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 23:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFSlQ+1i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772074; x=1828308074;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Rdk65weHDSZruQ0JTzG16IALueZHx+gMN8LQwLG22PU=;
  b=QFSlQ+1iCa6Ng4fo55PYvIqfA6idv95PFijDfq1EI/4EyQ+oGE6yAHu4
   qPyFQUuoK4ofOHA86lXboDdmwbSK16hZ07LjLshCt7JjXz4tW/EfiqmD5
   CWnOl4/09V5IlID397TYewuUL4M9lQFVoPHvQdJS4AkF72lGQvi4CvtdS
   ckq/ljKne0wPfpfbB7tdErSUWD6YAnkWGRDETXcgAl8f79KNicI6KvnRZ
   QgDvpqsetI6HGcLxrAUX3i5p7TkxU789Hs8utwpFprxhFgCpfeUoj6UN7
   IWL1YAT1Hjz9ZO9rYYooiifWvr5j2QxrfA/46O8NyN26GBxoZrxWueBs+
   Q==;
X-CSE-ConnectionGUID: 9XZ5QvPrR+Kgma2eULfwig==
X-CSE-MsgGUID: +24iGwLwROCfkF7FzXrXzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="486469"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="486469"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:21:12 -0800
X-CSE-ConnectionGUID: Hy04pCUBQY23lKYylR1TiA==
X-CSE-MsgGUID: D25wp8pJQVSNt6pRMHA8Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17085781"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 15:21:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb4Ud-000000000qN-1CuT;
	Tue, 08 Dec 2026 23:21:07 +0000
Date: Wed, 09 Dec 2026 00:20:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 xtensa-linux-ld: kernel/time/aux_clock_test.c:18:undefined reference to
 `ktime_mono_to_aux'
Message-ID: <20261209001136.Hi0sopN4-lkp@intel.com>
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
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: xtensa-randconfig-2003-20261208 (https://download.01.org/0day-ci/ar=
chive/20261209/20261209001136.Hi0sopN4-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 11.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209001136.Hi0sopN4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209001136.Hi0sopN4-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: kernel/time/aux_clock_test.o: in function `tk_aux_mono_=
conv_error':
   kernel/time/aux_clock_test.c:18:(.text+0x218): undefined reference to `t=
k_aux_capture_mono_conv'
>> xtensa-linux-ld: kernel/time/aux_clock_test.c:18:(.text+0x230): undefine=
d reference to `ktime_mono_to_aux'
>> xtensa-linux-ld: kernel/time/aux_clock_test.c:18:(.text+0x238): undefine=
d reference to `ktime_aux_to_mono'
   xtensa-linux-ld: kernel/time/aux_clock_test.o: in function `mono_conv':
   kernel/time/aux_clock_test.c:113:(.text+0x2d8): undefined reference to `=
tk_aux_capture_mono_conv'
   xtensa-linux-ld: kernel/time/aux_clock_test.c:159:(.text+0x406): undefin=
ed reference to `ktime_mono_to_aux'
   xtensa-linux-ld: kernel/time/aux_clock_test.c:165:(.text+0x4ac): undefin=
ed reference to `ktime_aux_to_mono'

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

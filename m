Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772731;
	b=KH7KelqRqGQB5ZxXVdY9fbl9E+DwN/qvD0ml6+QKQuuedCTa0nnHTcTUBNWqyZ6k2eaf
	 zpM66c/gSn8KmOwPLr1ZgJPHH1mrO1yfR1IYth5KTIKRTiwiBvHq86QW1qOemgpt55ILl
	 S4rAlj9fjgiohfoViX8fWaRN2yG7KcBqg/ywKGx4a8Jmq/2ykwYcjMYrB2+cd2X6tXogD
	 4yFNLcIG138kWhgig/5ZEmNbRhVYEnqyfDar9JSDdF5u/IV65NjwRY20JE+9BZTHX9Un4
	 +HC1ZLAPaYNKT+45W39pHCHKyOnZHkulqRkh+In+mb6VV/zyZ62fGFegJqQgx7lvVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MMi4yUTkzY6mpZMbEVlWJQ3A7dMw0bQG6HpjJDg/elQ=;
	b=krwgikH5kXim9z9vYIelZpgHJslIUT4Oy74WI9PKhJRFuhd8/wIYgNZ+bwHuMwNoDBW8
	 L+QKZRszRO/SP0OReLOFq0qD/uJ3zMrrjB6+Z/ykyt88KyG6/8p9UqbzGswjFcRH8k9p2
	 QOWDJOl8G9hSrGmYbld89ITpi1/R2mCWmiiuplNzOcNaeATTTWEvk9eQBfSn59XlcjIba
	 x4bQK0U/XaJdU1FrTjGzWWbjBAZIZS1v51isIEGImADWWwQUofX8+qB8Xj9NaDNjoQRZe
	 UCs8Sd54eMeGPUl8AjAEupHuiGt9rV8khaztblCBvyHTChJuU79gvRTj6eBUdctwk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=latLh2Vh;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E9606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 23:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=latLh2Vh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772731; x=1828308731;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=MMi4yUTkzY6mpZMbEVlWJQ3A7dMw0bQG6HpjJDg/elQ=;
  b=latLh2VhNrQH+ACI0gacpMkxDOivZz08VsFw6Nfu9R0UE19SG43DzhkG
   ClBwcxxHaizS0rm7meVzwnS7KwnYgCKIgxL1yzFjjHubvJk8yR8GRQBPT
   SYSzMbGFou3zlQalCseu+ozTZgib9P2s7ZhhM9sV1TZWTvQ0lPAs4r59R
   JYoMYKYyUn8yXsfkcWilwq3qctS2R/7vtXTf0pFSlWzgXQsAfjMi+Qw9O
   CPw1276Ssv93kwOOjdTPLoLtQfNCRpCf7j7W8eYdXdalIK8u3VfbE5Cey
   zhA36EDUdoWOQ83oPbQCEna0uVKKIjn3BKO9a18gZZel7b0YH2BNGyZt2
   w==;
X-CSE-ConnectionGUID: ofHuAyauRsu6O0swDfj5yg==
X-CSE-MsgGUID: Ep4afdLSR6mryAR5k93K6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5715989"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5715989"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:32:10 -0800
X-CSE-ConnectionGUID: p2zXKuzZR+2vBYyukp0I4A==
X-CSE-MsgGUID: XK4R4LWoTwu6IYJxNBA8Kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14926956"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 08 Dec 2026 15:32:10 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb4fH-000000000qx-2mZk;
	Tue, 08 Dec 2026 23:32:07 +0000
Date: Wed, 09 Dec 2026 00:31:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 aux_clock_test.c:undefined reference to `ktime_mono_to_aux'
Message-ID: <20261209002652.EVyjoP54-lkp@intel.com>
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
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: um-randconfig-2002-20261208 (https://download.01.org/0day-ci/archiv=
e/20261209/20261209002652.EVyjoP54-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209002652.EVyjoP54-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209002652.EVyjoP54-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/bin/ld: kernel/time/aux_clock_test.o: in function `mono_conv':
   aux_clock_test.c:(.text+0x1bb): undefined reference to `tk_aux_capture_m=
ono_conv'
   /usr/bin/ld: kernel/time/aux_clock_test.o: in function `mono_conv.cold':
>> aux_clock_test.c:(.text.unlikely+0x26): undefined reference to `ktime_mo=
no_to_aux'
>> /usr/bin/ld: aux_clock_test.c:(.text.unlikely+0xca): undefined reference=
 to `ktime_aux_to_mono'
   collect2: error: ld returned 1 exit status

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

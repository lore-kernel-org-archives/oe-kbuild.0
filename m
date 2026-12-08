Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770209;
	b=0QNmiRzlPW/Rw9FW49Nk/Pu8G1NzaqQFRtQewZv1Hb1LRnOTLr4BS/2JkkXSjwqQTYYn
	 JcS13D5iyMaO3Ut4m1yfRKnhb/es02qsW6PvJafak/uBMGDxys63DhcT9axMg/xIM096H
	 OtLLV2J5fbpBrBNPVbgoOLZj0PrGwugO9vS1s+Yzwu5at38stq1paopvZe1uzcxRJ+QVX
	 rh78ZapqyZ2E5LIJP6vbCc1oVTQk5BYG6qAC5h7pBHv7OUZ/8TEGdI/sTfG4/MPFfE6rj
	 gB/kjF+gDstpXb70NPGzJm/3CykArVC4CKCOeW51K9Dl3emRSwAVQOvvV8qnrdOLoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770209;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5sZai4NC7+R3JE9y3k9K1Nvx4VS/8q/aLmnrbuD/ZyQ=;
	b=1jOvtfkaLhhIdzTVm/pOdMvCO1lgtgu8zFG6oXPk6RJgU0BAZry0w+zIJnPRduOrZ55C
	 LyrNEeO5OFJROJLIRtUM2Canl88sNWFvsMsazfmbpZFSXbei6IYezmcTU+khw4i4I5D1S
	 Ddf9/gGEP74QUvJx+Q3hbchWUpbLazsFOgThcYMP6CG2aCGJEL08GqhA2Kpv8AWubvTPw
	 zrXQt2lh064swi8sg/1MLyxvdUf/+nmJvZnF4ZsshdlD93lYDAVmXH+mno+YAfuLU7oge
	 wzomlqMkBzBBcVtaTnnysqjKytT6xyx/wetvG2EmQ8oRkgE6SgEuyyTFXSXFTwmcqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kjza7nuL;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A623606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 22:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A623606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kjza7nuL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796770211; x=1828306211;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=5sZai4NC7+R3JE9y3k9K1Nvx4VS/8q/aLmnrbuD/ZyQ=;
  b=kjza7nuL0gbURWVShzQJ/AHTh9t+5mCH6io90G7Sddd+FhcJnAvmSCAS
   7FTNx8Dw75nCLH7AXrlfA30ZlljzKXIcGPOfbrWLDcjfuPlORE0Gnq/45
   jlVvm5fli73kkScoS5cuGXVqFKzSgAAmWDg5nywaMdMSVAdwOKfRSz81t
   xpCUdyIN5dgaioxYt94TrgRdpR8GVY9LvHZlCmOW/524wgzcBjpsL9PxJ
   8sQkDqofkfEqYzF3Ly0TEOil3d6DF1JR95YV63W8xEZvGJqBwjIl5xFML
   NoS6gRVDstjAcfsLL8xCQ63WxU6A4fTIQ+xLU7olyL48yNMvh1QiFad/U
   g==;
X-CSE-ConnectionGUID: Xa7LxpuzQO+DaGETdq3iuA==
X-CSE-MsgGUID: 25JwXQSfSzOZ86RSuNjeLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5583133"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5583133"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 14:50:09 -0800
X-CSE-ConnectionGUID: zo4zSkefReOzQ/UY+yl6kg==
X-CSE-MsgGUID: abpQUCpHT6KiwJ/uKvUwZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15139008"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 14:50:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb40a-000000000o4-2wuB;
	Tue, 08 Dec 2026 22:50:04 +0000
Date: Tue, 08 Dec 2026 23:49:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 aux_clock_test.c:(.text+0x106): dangerous relocation: unsupported relocation
Message-ID: <20261208234642.mt1E0QrX-lkp@intel.com>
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
config: arm-randconfig-2005-20261208 (https://download.01.org/0day-ci/archi=
ve/20261208/20261208234642.mt1E0QrX-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261208/20261208234642.mt1E0QrX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208234642.mt1E0QrX-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: kernel/time/aux_clock_test.o: in function `mono_co=
nv':
   aux_clock_test.c:(.text+0x106): undefined reference to `tk_aux_capture_m=
ono_conv'
   arm-linux-gnueabi-ld: (tk_aux_capture_mono_conv): Unknown destination ty=
pe (ARM/Thumb) in kernel/time/aux_clock_test.o
>> aux_clock_test.c:(.text+0x106): dangerous relocation: unsupported reloca=
tion
>> arm-linux-gnueabi-ld: aux_clock_test.c:(.text+0x1d8): undefined referenc=
e to `ktime_mono_to_aux'
   arm-linux-gnueabi-ld: (ktime_mono_to_aux): Unknown destination type (ARM=
/Thumb) in kernel/time/aux_clock_test.o
   aux_clock_test.c:(.text+0x1d8): dangerous relocation: unsupported reloca=
tion
>> arm-linux-gnueabi-ld: aux_clock_test.c:(.text+0x244): undefined referenc=
e to `ktime_aux_to_mono'
   arm-linux-gnueabi-ld: (ktime_aux_to_mono): Unknown destination type (ARM=
/Thumb) in kernel/time/aux_clock_test.o
   aux_clock_test.c:(.text+0x244): dangerous relocation: unsupported reloca=
tion

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

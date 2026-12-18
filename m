Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616686;
	b=JM3kkxnR8MEonfNeyZUg3+OM5SoQUQnBGEAKplBN35Ps8jQoSJ5rLdln4j6srb1u0jel
	 fviVbt95Q9cmwOmb1kpVzdJpCvFThq2klx4DixEWnH2FMQUxDiSaR81SRepqVhPN9s6Vo
	 kD0H3WDzDjWSTe3ELl+J5l6HsMWwJRoAbcdja3/k9QTQ9fYZmn7XRUBf+0R26YsWCU4dJ
	 wScGryeLA8xW3SOP5WU0td8s3yOhB3ktlyTC11Xcrajf8PO0Fv6yHWAAeMKMgfHF0kZrG
	 CbsyCmgXoqkrlCBm8cJCiqCBRQv9xq3Z+XeyzuMiqsUWI9jcuXBKhSKXo1HriBefnEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616686;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c4iwE2knsAhKy086ccJ175CoJFnpHOhPPlYzNNlBeow=;
	b=EpfNNmBlavOD9QDO1C8mhgXdHvCnZbDk7KhMTgbnC94+4T8UIlRZTt5ObL6FkVkgPfDU
	 OnSt4AxO4RZQC+hQjOgIfEXspK/3dC9p3Al6kp8x6GsdH32qM9Abt2Uv3gbHU9M0xQhih
	 btFfDH1HLnE/BWHs0dg3lAWwDlZIzR+fgelwYPI14CwkDEZFS0m9jtbQCVzoVw2V9wHpz
	 J3Q/QQoAn8f6W79YsuxqrZdCuSKPXmrlQRW+BxT2M4pZk69doklowdEIgw4GnuQ662hTc
	 +IUeq2plL1Iewv0a2t8Ey8aRzFK7rMx+y/PE+dDPCMqL9uuJFbzpB/Vx4vxtJ1Es0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzsN27KY;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C89606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 17:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzsN27KY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797616686; x=1829152686;
  h=date:from:to:cc:subject:message-id;
  bh=c4iwE2knsAhKy086ccJ175CoJFnpHOhPPlYzNNlBeow=;
  b=NzsN27KYUhmdrRw1/Ivqw7rp1AKc2RJDbsx1Z2b6ojGba2RpPWc+gWZu
   r7sE+H9r0PHpImxe5TWCwbw//a6TdhbWKwAYKr309Yw/qGTmOytwU9Nzn
   TV+kVucv6QSrYocblnTZgnfqpDV/TmGFAEKVwnLTsgpfGQoaWubyehiBB
   Wlx1Ad38XtCiqTFXiWdqZbCXia8WNFhXIKVecfcFlJfoAGL+SjLSDweJv
   ypH+Z5aKT3LyRhsokdIDL8+LT/CxBsifDEVgyXlw7kb+cXvPVWgA9pwvw
   SPatH4F5Z0vetGUh2Gg5vXjlAwKItIOAovBb/Ttnh47cQHNfJtdy8NqIJ
   Q==;
X-CSE-ConnectionGUID: HYOZUXH5SRmjZQJtbIMU3Q==
X-CSE-MsgGUID: WSB4funKTkWa/xGF/AG7NQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6694429"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6694429"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 09:58:05 -0800
X-CSE-ConnectionGUID: CNzvb8c7QfaiBPRodYctbg==
X-CSE-MsgGUID: 07B4gEUmSraVbqH9DqV22Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="19786988"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 18 Dec 2026 09:58:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xecDS-000000004ft-2F4Q;
	Fri, 18 Dec 2026 17:58:02 +0000
Date: Fri, 18 Dec 2026 18:57:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/inode.o: warning: objtool: iput_final+0x7c: unreachable
 instruction
Message-ID: <20261218185302.Prt21Dna-lkp@intel.com>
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
:::::: Manual check reason: "loongarch: unreachable instruction"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Mateusz Guzik <mjguzik@gmail.com>
CC: Christian Brauner <brauner@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: be97a4b63ca8c3ed8f5c3f5606a15a8379c78afb fs: assert on ->i_count in iput_final()
date:   1 year, 2 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 1 year, 2 months ago
config: loongarch-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218185302.Prt21Dna-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218185302.Prt21Dna-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: be97a4b63ca8 ("fs: assert on ->i_count in iput_final()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218185302.Prt21Dna-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/inode.o: warning: objtool: clear_inode+0x40: unreachable instruction
>> fs/inode.o: warning: objtool: iput_final+0x7c: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342194;
	b=pbr7wPY0bv4f+XjjEghHJ9HMKVCaS0Ddg7lm5U4KH2iLvBpZkNBLOD6ZeBMrA1CALyGf
	 Ybkln7ruKwx45zkewTeXZgDLNaapJoKRwV7NxKOUXBP0hZihKIJe2aH34tIUW7kvLLmr+
	 RvkioyeIMunc0J4mEAgAMetAyXmwnR+krg+LyApw7VFyI4pviwDlgecnwP2AMXNRWvEVQ
	 ACYX//y1qbH/hzz12k8OPDYvW4oovWJsLqbyWmMp6AweE3iAOXgVUU1r0KQj2BSnvUoQ3
	 WxRRupbKlB774zIOkRJkhm4yvXI4JVI/pxckalp/t8e6Q58uZbjmSrYFFr2GqhRntAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WVX99OGoHxKHV6/7XQC1lzrsnJE2IKaX+yN6+NGOP5Q=;
	b=3xmupXyJnWnnW6Bo5qO5HMi5WwzY1n/uL3kwa25ix/0tnRNKmizgIgh/pY+FfxQNs+0w
	 xXfXui44V28V1SWe3Jle2IHad67lbrVbGWlCbsgrQ11YXhBSJjrPbyOvwgKmuK49fB6Zm
	 vyy+Z+Ojr65ub7gaKGJFxvhOAo9RydQvJxSB/jnQ1hELuHCWv6ipFCEz+d7zuCOK0uXR1
	 /sISPUrtNRYTr4nvbCSaehCit1zP0oiN3i63y29fmZxIvUXqFeFFjLgnX8idEJPmGZmYi
	 cOvoZ2STp6i55IxWICEMQc1q7kZs6RV3spWPckE+8GI4LH4vRBsxQ8P6Ku2Uq3n6EnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcYcHIGX;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896FA606A330
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896FA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcYcHIGX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796342192; x=1827878192;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Q/1H6Lu2bzY/Vzuakqu6l4ptVXAInVM+4fk7kyprMD0=;
  b=TcYcHIGXgX4jmRCeup/Z4W0tX1si5qyU5SZ4thsCHtYeNJPklr5jSnUt
   ZIbycU8Z5fGDPQ/SzODR9mYzLreXyBwTb6hf5rCHVJo6EL+8GSuDVlJOC
   a3LWDYKW5jDdBZttpI0P+RT+HCFQjYHW9r+B7PDN6Vb2XkCiXMPLaq7hR
   U3Aa023Ppi+0//zloJvWWzYyCD+ZVZABeH3lGlDCrYWAsJ4V48u89+l3+
   DIZeC2fP5KmPXZfxjlGz2vfsBht1gENTVAURBGPmGzJbDm4vBPZUU+W/Z
   X8WvynFIjuL1twb8GI2bHTuOPnChuraAIOhyvro0xkSqR16BIWfPSgH0R
   Q==;
X-CSE-ConnectionGUID: Q2sTnBq5Rwu8IA4B3QRSKw==
X-CSE-MsgGUID: tike2jNcRRCai3hKjU/rSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="41871"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="41871"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:56:32 -0800
X-CSE-ConnectionGUID: CSdVA2vyT8m1bunDCin0AQ==
X-CSE-MsgGUID: fevi2NHxQHyhj3+0WarC3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14063508"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 15:56:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZGf7-0000000043c-0mQh;
	Thu, 03 Dec 2026 23:56:29 +0000
Date: Fri, 04 Dec 2026 00:56:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6724/15362]
 drivers/net/dsa/microchip/lan9645x/lan9645x_main.c:446:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204005349.tK3JzHRQ-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Jens Emil Schulz =C3=98stergaard" <jensemil.schulzostergaard@microchip=
.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Steen Hegelund <Steen.Hegelund@microchip.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 8138a7745064c2b5c5439594dd9fa8a270d471dd [6724/15362] net: dsa: lan=
9645x: add basic dsa driver for LAN9645X
:::::: branch date: 4 hours ago
:::::: commit date: 2 weeks ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/ar=
chive/20261204/20261204005349.tK3JzHRQ-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204005349.tK3JzHRQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204005349.tK3JzHRQ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/dsa/microchip/lan9645x/lan9645x_main.c:446:9: sparse: sparse=
: Initializer entry defined twice
   drivers/net/dsa/microchip/lan9645x/lan9645x_main.c:447:9: sparse:   also=
 defined here

vim +446 drivers/net/dsa/microchip/lan9645x/lan9645x_main.c

8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  444 =20
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  445  static co=
nst struct of_device_id lan9645x_switch_of_match[] =3D {
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11 @446  	{ .compa=
tible =3D "microchip,lan96455s-switch" },
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  447  	{},
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  448  };
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  449  MODULE_DE=
VICE_TABLE(of, lan9645x_switch_of_match);
8138a7745064c2b Jens Emil Schulz =C3=98stergaard 2026-11-11  450 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

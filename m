Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578728;
	b=ECxzg5BA3pxAe7T0JTHcMcsgYJdqONB1xVWLkT15BFBxi0LnsdoV7aSCuggFbepum/YB
	 PAKB1AUBEMrXTGG+C6NTrBg6T5O/nbjzso/SiuNTkU55DBqFc5LJiatl0/jixgasidefG
	 yFWw4lH5IjLep7DM+CcgCRf4S/O7eG7islOCfuxB9px3CkobOWSRlBeEUs2ouS0a58HWD
	 P/itfNn7fQL36YnrruVitL2PBPe6sAwjJ2O92BAsPWXGDWErRtSuCeliIr54lZZbtUgHe
	 Rqugv2DcGLNMdzMp99D5mWLorZsUyfypY2cCbWMLNv+YGAt0hyzTgLmzajSC6ijA/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5KafXhkjNBHEfztmyMoafJX05WzI1RbPNSMBRfV6xw8=;
	b=h8kf83U4oBynR16r/kEixfw1hDW6vN5w3hhLmbjAXokwYKuLijtbhVK1Xhj7uy7GW24c
	 hTE3Y3m5WhD/oe4fM67GLRS7YUgLLz8IoCjgQYqaN0wJJikK//vBuoVpSt6NHC5Kpl64m
	 BHetwUwJ0QnljDov9ez7dGFRM6BoQ8Ftx/yH+2RKSfwc7j+PTkVcewioZZoug9IfKHTHY
	 2Q+8pQ/EJxEKMIpY46lSXG/dv768ee+Cb56nKZ+8XtfXp9aP3Sn+/z7fVc0Z0DwfZEdHW
	 iZxrg7PKCKiwrdlUMFt97XyPIwWNb048E3B3F0h8R5A98NE1uQIxUxORVniBlsL3u0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TrwC02GQ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D81606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 21:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TrwC02GQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798578728; x=1830114728;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=5KafXhkjNBHEfztmyMoafJX05WzI1RbPNSMBRfV6xw8=;
  b=TrwC02GQApfPosjRuDCwGolpjvUPX2HgsUBKpDZ2ITnSRp66TM+BRTed
   TcCvClMAxLoX45bTYG486J6laILnK+LaoqdXpy1Fwve4ceGqYOtS20sTd
   SxhNbyVK2F/yjsLIaUqCOhRX7rYNtE+q4cDGRulmfvmo2yGcq4GiA/Iby
   LTaCcnr3adU6izaTZdBJdBMag5vU5JtrgzgVe1sN077Apz93VenJ4LuI9
   fj38qWgueo00/WEalXzvlZLcMyWhUSDSHXmsV6l55pGvUGOAhT1Df2VsY
   bIgv6C/olLX/gJoQLULObB9Fto811OopnAi7vpL1xpdEZq5QcdglmezLO
   w==;
X-CSE-ConnectionGUID: 0jx5n1nSSa6aNGnbLDyFqA==
X-CSE-MsgGUID: dFnYGvc7R7K+sitVYVpAjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7533380"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7533380"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:12:08 -0800
X-CSE-ConnectionGUID: zhM7SD9RTiCeLcQsAiVAPA==
X-CSE-MsgGUID: jFWfjG+JQlGyDj2okYBkMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17350057"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 13:12:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xieUG-000000004Lb-2rLR;
	Tue, 29 Dec 2026 21:12:04 +0000
Date: Tue, 29 Dec 2026 22:11:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 57/64]
 /tmp/ccyWAKGi.s:6: Error: symbol `__export_symbol_tk_aux_capture_mono_conv'
 is already defined
Message-ID: <20261229220150.3qewZThY-lkp@intel.com>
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
:::::: branch date: 5 hours ago
:::::: commit date: 8 hours ago
config: microblaze-randconfig-2001-20261229 (https://download.01.org/0day-c=
i/archive/20261229/20261229220150.3qewZThY-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 11.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261229/20261229220150.3qewZThY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229220150.3qewZThY-lkp@intel.com/

All errors (new ones prefixed by >>):

   /tmp/ccyWAKGi.s: Assembler messages:
>> /tmp/ccyWAKGi.s:6: Error: symbol `__export_symbol_tk_aux_capture_mono_co=
nv' is already defined

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

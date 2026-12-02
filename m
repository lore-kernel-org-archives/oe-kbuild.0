Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193596;
	b=EjcQO1ZVG8yggxupX34+ai3HktkFEPWwX9HhRpon2+uucFojjWvKurrOrDFuUKIgUU3F
	 MfjhVMiCQ4yDPtykmUuLxzYJU8ZRWVHRnnpExR85K4fK9onnyip2+ObMk9zgBOmSOvON3
	 8K1Mt10XDD0kPt70QDfejoZlLLeyXR0cOfhKZowcIxVAAw/E8M8NGf+nJDX6ucR+eK/av
	 A6oZCZZPMwLGthSE3R4urOu0PCD0aDunoVKrdmnHXcC2HooTjwkUzTwNxSqTRi2jacIod
	 VryJd9+OXSy4GU5BkVyw4CoSlPJhfqxS1zpFpWA6ICp8NgF3fHm0Im6FQNVVilAAiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdLKexWigSWqKmQ1GDrAENz02N/iiOks42m2Szliq6A=;
	b=pgIN7eMCH7+wLuwmvYD4zel6DEjDG+cjrO/ZW0yO2IFA17H8/USd4PF8Q32mD6Ae83u0
	 +lSkjrWflSXqBRq6JvCNpUsxg2aVF/u0DI6dpHwvCVVCoSqA8CdO/Wkp1z4G5fn3vhJDf
	 rFsBmCS1vDeVjgXLUwJSEh7czcHe3HUGNrSk0qBussxiwc6kE8muoMizkfSudR/9KQUor
	 UL5rSvS57NYZbRjB1lcLHHL30tD6K4latHZcoqgcVi91HDzSsG/kYUvXkS5cR0xv2w111
	 AkSvsZfzBi3RB/ei8Eu7L8SAQhdwVFABxzOXT02grt/ivNFcJhSlRjV+eKMdgLy5MdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jZuyCx3/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4C6606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 06:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZuyCx3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796193596; x=1827729596;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=qdLKexWigSWqKmQ1GDrAENz02N/iiOks42m2Szliq6A=;
  b=jZuyCx3/aU2rQL6CiLDVbgNoD+LZN8GDN8Lew7L4K5PHtV314sFiy9i+
   6TEY3XZjGwfnZIAY9DMFh+gc0dHZ9wTy3eXprNVkFlszQNOWie0EdI//a
   iRIpz4LlTCsOVLHe142JRQZWuFZOVNElxloAAJpEOL9VX264llE82479Q
   hdx1rgIqs/APEPC3Ei8cWBvQ5yxd0vECv7MvDuUh+bq24eiLpvKRyrhr8
   Lc5fJuDUUnLzMSnu/KqW1fTkSEEp6bEriQMu1qhiPAwrSLOSg6NtPJRII
   8hi1kBwOTt7JhbgDZR8WAQ6HJ0cCpdcJTJi2ox1lMqMt5KV1NIA9Hp/Rs
   g==;
X-CSE-ConnectionGUID: /M+c7RCZTd6MsIEzcHTamg==
X-CSE-MsgGUID: l3moifFaT/yKYKjXUMJVvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5009136"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5009136"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:39:55 -0800
X-CSE-ConnectionGUID: pz/P7z70QdeSs1mwa/x1UA==
X-CSE-MsgGUID: I8Bx+43sTbK7odAJXriUjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13406112"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 01 Dec 2026 22:39:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYe0N-000000002qW-1sl2;
	Wed, 02 Dec 2026 06:39:51 +0000
Date: Wed, 02 Dec 2026 07:39:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c:69:9: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261202072926.QtdmwlGM-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/h=
id/i2c-hid/i2c-hid-acpi-prp0001.c:69:9: sparse: warning: Initializer entry =
defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "=E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang)" <Yeking@Red54.com>
CC: Jiri Kosina <jikos@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: fd7c67d05fb695b1deb07f9e213dd7e80e3a8427 HID: i2c-hid: Refactor _DS=
M helper and add i2c-hid-acpi-prp0001 driver
date:   4 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/ar=
chive/20261202/20261202072926.QtdmwlGM-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261202/20261202072926.QtdmwlGM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: fd7c67d05fb6 ("HID: i2c-hid: Refactor _DSM helper and add i2c-hid-=
acpi-prp0001 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202072926.QtdmwlGM-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c:69:9: sparse: warning: Initia=
lizer entry defined twice
   drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c:70:9: sparse:   also defined =
here

vim +69 drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c

fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  67)=
=20
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  68) s=
tatic const struct of_device_id i2c_hid_acpi_prp0001_of_match[] =3D {
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30 @69) 	=
{ .compatible =3D "hid-over-i2c" },
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  70) 	=
{},
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  71) };
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  72) M=
ODULE_DEVICE_TABLE(of, i2c_hid_acpi_prp0001_of_match);
fd7c67d05fb695b =E8=B0=A2=E8=87=B4=E9=82=A6 (XIE Zhibang  2026-06-30  73)=
=20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

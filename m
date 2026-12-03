Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275136;
	b=yWWlCrEa5Pq+lwVN5owRcyqV9enzYm+9ucYOYq8MZJ4ks9b93ePTgrfeqNVjM01DM1sb
	 3KSvq1mqZ2bDYBlYS5AzwTS/4t7HrkAGOW6IXAJF50fchqD9c9IudOKnah/ZNiYbrp4Jv
	 ZBD/rk/nFbOS6vvpM0AbMpHXeqzebdhpAfLCLh4yzw13oln9TnAMkB3rcXYiqBeMlCFSI
	 +CYW8xoqe2G8CQ4niwnppjgQALMH8d0wK3tP7c1QMnN7ZjccP8s3S+D0hI6BVoY9RHGSb
	 YPw6kvsBa0tqhtVUdY/9k1AjmF/y2KRidiwiKq00hdsbn+mxv2BO+Lav+a7HhjPlFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HN4devzADtBLl3ptrAeThZw+ApglFzb+Kbi3GZB3ZO0=;
	b=gkHhmyCZ14DAfHxm7/ejW9AICYKlJQ2J3acFlup16LUK6y3jFs2GdBw3cSs5Kdnd40ou
	 pILeQ/XJZevtIpaCq7wGAYpVlxOWh6GyWx3Jy19Vg0VjrBAoiVZIKU34FpYKFnX0tOQFU
	 OmJZuheMO/yQpjMuBKfKcfOlai/OfZeR5ufKUPdbrQW16mShvQZcOthi84b2EqXdnoMRz
	 c5B12kK4QOdgwraOVvOZCicSMaMt0JcNxadEPvHbAh44XvOZKi5BhTsfdXlAu3RyKqanz
	 pZk3/zJ7sbDB1u8aZofhfLh/A2tGAUZWJvIsdiwBthTbXMbVu8OxeIjTpiKWgIhu3DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nBxD0+GL;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE28606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 05:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nBxD0+GL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796275136; x=1827811136;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=HN4devzADtBLl3ptrAeThZw+ApglFzb+Kbi3GZB3ZO0=;
  b=nBxD0+GLSubqq3tjMOJXIFCXhrlnJR6XXaHJNEOrYoT7BNksMeMKATSv
   YDCPywefGCvfESlDFhQb9ha5PRWDiTmWly/vqDsp+ohnNKU8hIy/PatxZ
   A29bAp1cfRtmpqZjpROhZdFmpN2C/auNKorHqSGJ0dAXl6C34g2SZ951S
   tnC8h9pmL3mfIMmResOiP8idCTyeQWpfHIuKAezMvkDOIRu20g1iUgwg7
   ZGMMdv4RCCTU7L/hzW66UP9GkodZ2fqRClHcPPPwR/3yRUUUR036AdR2t
   Tmnpg2BLolWawn7Y0/uIJV7ZCAsQIaYGbnaD/z4qgydgGTprWZCYMtHXD
   Q==;
X-CSE-ConnectionGUID: SXwPTWIYRFq5Bg+x7ujqEw==
X-CSE-MsgGUID: OZUE2gknRnCNeF5AL+Q6Nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5216874"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5216874"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:18:46 -0800
X-CSE-ConnectionGUID: Jv1z93XvT3uSXvmPKztUHg==
X-CSE-MsgGUID: Dvn7UIjrRguKjvTwfkfD6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13647119"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Dec 2026 21:18:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYzDP-000000003Wm-0SFk;
	Thu, 03 Dec 2026 05:18:43 +0000
Date: Thu, 03 Dec 2026 06:18:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: /usr/powerpc64-linux-gnu/include/asm/elf.h:162:9: error:
 unknown type name '__vector128'; did you mean '__vector_quad'?
Message-ID: <20261203061312.xazOtCju-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "only suspicious fbc files changed"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Thomas Wei=C3=9Fschuh" <linux@weissschuh.net>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

Hi Thomas,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 9b93f7e3277490f0356309c9b241eeeaa27ba859 tools/getdelays: use the s=
tatic UAPI headers from tools/include/uapi
date:   8 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 8 months ago
config: powerpc64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/=
20261203/20261203061312.xazOtCju-lkp@intel.com/config)
compiler: powerpc64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203061312.xazOtCju-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9b93f7e32774 ("tools/getdelays: use the static UAPI headers from t=
ools/include/uapi")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203061312.xazOtCju-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from /usr/powerpc64-linux-gnu/include/asm/sigcontext.h:=
14,
                    from /usr/powerpc64-linux-gnu/include/bits/sigcontext.h=
:30,
                    from /usr/powerpc64-linux-gnu/include/signal.h:301,
                    from /usr/powerpc64-linux-gnu/include/sys/wait.h:36,
                    from getdelays.c:25:
>> /usr/powerpc64-linux-gnu/include/asm/elf.h:162:9: error: unknown type na=
me '__vector128'; did you mean '__vector_quad'?
     162 | typedef __vector128 elf_vrreg_t;
         |         ^~~~~~~~~~~
         |         __vector_quad

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

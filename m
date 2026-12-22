Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931488;
	b=VsJ5UmcuLj6rOJVjmkSV0N2H3Tw2Kl9aFiX/wiwGZW7cN1Du+61so/rNm+wqt4kgAjM0
	 gwcR/pE9zRCE1XVn95fphmtNgg6hd/acW/Ajc9r4XLURc228Z4Kfd0NoLo9URkY+urGi+
	 xZyMTc4zFDDC7Kqsdz7BzpMxF4PazUMcHv457EfJMHgsfqWXfD+eP5YTftLOe0VAdkfKm
	 1P1psKfz0AVI6R6pTkZYmqv+kph/xWl1fxEu6ZIWDFOMrgVs2KFGv6GguQ+7hpEkhUNHS
	 vzyBXtEdez1vQv07F5kyK1jyzv5YQ5xbXL8NrHRWqkX4ktbUHLOiyp2ADRx5zx4y97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DAoPdfJwuCHvj8HF/Ky9G/Yll5d1RXcHNQj5FgAf6QI=;
	b=HJt6O3JJMNsFVe7PmyYXqVIzK1ZJ+0EG8iyTvpB6ijIKae+C8DFN9bWPyd6pXbuYBUw5
	 eT09AGrt9l/mHSnDCFaGdf56ojtn/D7yt1v9CuXuM7WHIUQ4fNKSwNuy5T+q0yeq4GXtb
	 JPIBPElJ7VHBFfjz1kZDrnIwc8r0vJEaCFHzp0wqboREjJoV0XlVwNQSVvoy8D8jrT6ua
	 efDYG0xnOy9MLht8nppf4Bf1UwDIxq/iJdypuLGW8B/HYZsvl/Cs5Zc665IE0L5/jl5BS
	 ukbjIBcocviLHo3hTeiUR5IwMhWYy3lm2iF96xRwyFW0iW2GJsYFWrUj0ar4KUPRCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PveLRllq;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B2E606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 09:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PveLRllq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797931488; x=1829467488;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=DAoPdfJwuCHvj8HF/Ky9G/Yll5d1RXcHNQj5FgAf6QI=;
  b=PveLRllqKTMdT2416l5DlBodf6bzJHWvp+SveDPknLxh5TDD4Aqxp8NT
   V50Mr+smRVeuUqOGAIrFa+lh4Jd+20x+KANXKuM/i3udVP9MupmZTAd3a
   /ZI+Ek18hz36EEQsylRFBzqrHFh4xjFrwHoowTgx2Q4tXaN7zHZn4IqmL
   yU2dplKM6sHLDN3XCuReqRyJ11iyy2bA+yCFXkIisJMIOlRKQX4S6jAwO
   ywXpISJLF79+6Aph4DWxAG68Sai1R0YkqcAFW/KRk8XDm2oXqK6v9lnv1
   dZXUbyunDqLbOJbX10QLxSZFI3pIU/D8pJjyfeluwiognkA6PQojzFKx/
   Q==;
X-CSE-ConnectionGUID: QqK6ZZ/gTUuGaSI04BHoSw==
X-CSE-MsgGUID: 9kXdTGC6QGeXYtyZcFS9nA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7028834"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7028834"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:24:46 -0800
X-CSE-ConnectionGUID: ELmUE1xVSbqvzBnT3dG3vw==
X-CSE-MsgGUID: lglDHaJBTRqdho+Ck2frfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19719936"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 22 Dec 2026 01:24:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfw6t-000000000kl-0yPZ;
	Tue, 22 Dec 2026 09:24:43 +0000
Date: Tue, 22 Dec 2026 10:24:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [tip:timers/vdso 13/20] internal error:
 arch/mips/vdso/../../../lib/vdso/gettimeofday.c:356 SQL error #2: near "and":
 syntax error
Message-ID: <20261222101749.G8dsXm3W-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: x86@kernel.org
TO: "Thomas Wei=C3=9Fschuh" <thomas.weissschuh@linutronix.de>
CC: Thomas Gleixner <tglx@kernel.org>

Hi Thomas,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/=
vdso
head:   1e8c597f99eeedc46548cc3321e4e766fbc67132
commit: 258200bbd4d7398c4dbfc3732c0a29684706247c [13/20] MIPS: VDSO: Direct=
ly include the generic vDSO implementations
:::::: branch date: 2 weeks ago
:::::: commit date: 2 weeks ago
config: mips-randconfig-2200-20261222 (https://download.01.org/0day-ci/arch=
ive/20261222/20261222101749.G8dsXm3W-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 600970=
8b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261222101749.G8dsXm3W-lkp@intel.com/

smatch warnings:
internal error: arch/mips/vdso/../../../lib/vdso/gettimeofday.c:356 SQL err=
or #2: near "and": syntax error
internal error: arch/mips/vdso/../../../lib/vdso/gettimeofday.c:356 SQL: 's=
elect * from return_states where  and type =3D 1044 and parameter =3D -1 an=
d key =3D '$' limit 1;'

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

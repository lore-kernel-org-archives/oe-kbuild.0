Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976791;
	b=DylwVaZzBi63PVdySryH8mhXErO2h4juIcqPeTV/pbtO82qMuKRYp0cKXCD2+bzB01ev
	 YBjz+dMW803wAk4JYEhifPaIKdK65JX12+/SHt6XW9/rZmS/nya90iWJDSC57FvOoxUTi
	 Fh1YoEegDhOTnoQhaXqGd/osLM+Cz6S97kdAlQDFsZHDYQKuj9mWT7hnpOOiNRoYIGhPj
	 Uxc1VXhrazUGTjzmfbMhxfF2gSloAV6aFSbah1vDuQAoYgO/CL8ygoB5TBebbjEHEAGg9
	 3tNhVs3ElOoiSN7copWR9+vZbZQ2epfjkrF4J9ZXlc5FunEyp8piJ6u6YIP7BQ+1E7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976791;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dl/HRbsL302h6v2T/AXuPlvb5OQ7kBgffyJTkrOhBVY=;
	b=uhlSsb3E+bKK9iuYQ6prZs/LdUJt9jq2xrtMpBlP9b22df2Zx8JGdVpcE9s/5C5xeOp0
	 jsFXi4S7IVZJPN6pQrlzlyfdn6HYNNz5KfGr6O1ryeU4jEUiq/VYd25UkbkCGWLHmx6lg
	 3QfJsxFzJpL/EvzYTOrrNNwc4SuG+7+8d8N0KoiD98EMmNE+sSFXWdS6kNdPVvEghTwEq
	 p9ljFIgRy7b25RDsrGUP6I+7x9vUqILl0hZqhOOUFTN9fNOZw6e/cKAqdbw65SzM8mrw4
	 EylIoMHE5a809Fyq3ZfDalaxVqUn21bKWUvBdNQKfhYbCBmBXhKVu8/onw80NB+c+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQSQ8Qvj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52804606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 08:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQSQ8Qvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796976790; x=1828512790;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Dl/HRbsL302h6v2T/AXuPlvb5OQ7kBgffyJTkrOhBVY=;
  b=NQSQ8QvjW6GOOs2pjonceoB8CsH5MPz8dKG055WjA7x1sgqWIMr1JXlf
   FAjody1esVDol8xJhGfGxp+LxAHM9jOXM80lp5SWYxTufinwrbUeMV2hI
   JBbY+/mPw7zpNnUAVSOOVJr0Bdbn5I6eqpj/lYAdOUgyHB9cqzO7xbiH/
   pqwidGi4wqKYLSNpyQgCUEjsrQNL4cBVs/rwTTH+4L06+BZGv0eHKmz3v
   VoG4gakQDQ5orQgmvfwmbzN2hEnGKqFu7Hq6gDO38kKg8sECMskyHNjm/
   fTun8DxZ2M5rIC1+Jl149qFG3BJJbQw4By/653VbeH7sR2ucJ2DkeYBvw
   A==;
X-CSE-ConnectionGUID: b4Mp+HPdQLuR5e5KRCNHjQ==
X-CSE-MsgGUID: 07LE1GfpQdSickxVx2bGOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6010355"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6010355"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 00:13:09 -0800
X-CSE-ConnectionGUID: DFQypq0NTCmT2KaEgNH8AA==
X-CSE-MsgGUID: zt3xPjPJQHyL7NABTMDKdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15819468"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 00:13:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbvkX-000000001lX-2wXU;
	Fri, 11 Dec 2026 08:13:05 +0000
Date: Fri, 11 Dec 2026 09:12:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: /usr/powerpc64-linux-gnu/include/asm/elf.h:162:9: error:
 unknown type name '__vector128'; did you mean '__vector_quad'?
Message-ID: <20261211091148.mOD2EHgI-lkp@intel.com>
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
head:   b3b75d4f18c4fe2f2be3cb718095483d46330808
commit: 9b93f7e3277490f0356309c9b241eeeaa27ba859 tools/getdelays: use the s=
tatic UAPI headers from tools/include/uapi
date:   9 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 9 months ago
config: powerpc64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/=
20261211/20261211091148.mOD2EHgI-lkp@intel.com/config)
compiler: powerpc64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261211/20261211091148.mOD2EHgI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9b93f7e32774 ("tools/getdelays: use the static UAPI headers from t=
ools/include/uapi")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211091148.mOD2EHgI-lkp@intel.com/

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

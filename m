Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872727;
	b=YHUukk5O0WrucM2RSQNCLQOJO0iICFZW829Dk01ZP8QBu35iI08fw4d0Yn9nBs6ysRP7
	 fGROtKW9FPdGyN4lW7SuFJSDX15vB7U1yobx0mwTFtargvvqWnygCqqjYyyYNlyWFuOnl
	 bzeCYT2O5OwS60YwVas1ju4M/jfD1dPGN+81p9uaPg0zoH3LG76RJCaUtfzGNfB3w3X9c
	 iSrSxpXGr99BySAzEbn4AccC72DXqMQ0tWp/F8bRQeUFRRbWwAfoErVes+Jdhc1uC5dIH
	 3F2jCeOkyDpBJrEZK6QM1zSVNBFcDCwbdp0Vr/s3nDi+vz98NPm5GMrcz2+ch/ozTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872727;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=6mGBpGadmysxmQ50e7LPc/tV0MaRQeWdsd0Z+2pha/U=;
	b=f/GXzlwWfDuyyqYr6RUHVe/KPB4w7+LWL44BjFm3mPnFSEHPzhTNwt88ILrOpM7uhhY5
	 wpaTMOc5gsLtyi6w+oCCXeYJJ3EPuZu91eBKb4DXc9bn1bLUSQYSJucdr4LX45hpVMcGR
	 FBk0yg2lyO2shw8IyEoYT1ytXzo2NB8iu/lHtA0/OrlrTt+aBJwVXAamESHHreY+2FjSP
	 y/IaXVSqv5g+MZaCIiIZcbVdWxyYCu2xlBeJamNQvo25wPENoyV+Y/HAbUNcNi011JfEF
	 efGKRomrNZk7VdpXPtBPON/6/a6A4XsAVSVPFp5d7DDchyqKdsKdnhoSukWDXfUG9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=czWRUSac;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49254606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 06:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49254606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=czWRUSac
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872727; x=1830408727;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=6mGBpGadmysxmQ50e7LPc/tV0MaRQeWdsd0Z+2pha/U=;
  b=czWRUSacT69cKcWOoSI3GIHUOAoPUZLWJV0TcBIB19XrYStit0FDPk7q
   1Si8tjlK46kndrC9xRekpk3d8XJ81FvW8fbb3U3nyYyneirERqn4igYdr
   UPW2mA5IB3Sf/qCYark+P1pT1DH5cYPW3fre9NKgzuEXWREszKS68KdQY
   KwxPqA1KkWnvzwwPqijLEtteHsHBPuGe8GjFnDdf/WWCF8U6pd1gri6Si
   G6/y09IxXAKGTYFq30zIpkwz0itDkd6qtTYVWrONiDvjr+oPYFuvYfGvr
   fTqCDODJ+TPUatb7JRWLDh3vnuNZu9L+yg6chdVaqot0xrEv+RZNiG6fW
   Q==;
X-CSE-ConnectionGUID: KRv2XHLMSoaqgvCE543FLQ==
X-CSE-MsgGUID: ADwele55STiMszIfgDSO4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7558219"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7558219"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:52:05 -0800
X-CSE-ConnectionGUID: XX7AA27nQai7HQSaexdZ0w==
X-CSE-MsgGUID: Qmp9vONDRNm22Y0oGuHQag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18371405"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 22:52:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsy9-000000001AV-3s6n;
	Sat, 02 Jan 2027 06:52:01 +0000
Date: Sat, 2 Jan 2027 07:51:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v8 5/6] nvmem: disconnect cells before removing their
 layout
Message-ID: <20270102074335.O7RP9Dlg-lkp@intel.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-5-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-5-fefead5f6833@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Srinivas Kandagatla <srini@kernel.org>
TO: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
TO: Michael Walle <mwalle@kernel.org>
TO: "Rafał Miłecki" <rafal@milecki.pl>
TO: Linus Walleij <linusw@kernel.org>
TO: Bartosz Golaszewski <brgl@kernel.org>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Miquel Raynal <miquel.raynal@bootlin.com>
CC: Paul Cercueil <paul@crapouillou.net>
CC: linux-kernel@vger.kernel.org
CC: linux-mtd@lists.infradead.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: stable+noautosel@kernel.org

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 63b268a54b726430b613a61fd1582d8b20edfe3d]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/nvmem-disconnect-published-devices-before-registration-rollback/20261219-155441
base:   63b268a54b726430b613a61fd1582d8b20edfe3d
patch link:    https://lore.kernel.org/r/20261219-submit-nvmem-provider-lifetime-v1-v8-5-fefead5f6833%40gmail.com
patch subject: [PATCH v8 5/6] nvmem: disconnect cells before removing their layout
:::::: branch date: 13 days ago
:::::: commit date: 13 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102074335.O7RP9Dlg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102074335.O7RP9Dlg-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/nvmem/core.c:853:1-20: nvmem_cell_entry_missing_error() asserts &nvmem_mutex is held but lacks __must_hold(&nvmem_mutex) or __must_hold_shared(&nvmem_mutex)

vim +853 drivers/nvmem/core.c

bee1138bea15a6 Bartosz Golaszewski 2018-09-21  850  
9b520171a054e1 James Hilliard      2026-12-19  851  static int nvmem_cell_entry_missing_error(struct nvmem_device *nvmem)
9b520171a054e1 James Hilliard      2026-12-19  852  {
9b520171a054e1 James Hilliard      2026-12-19 @853  	lockdep_assert_held(&nvmem_mutex);
9b520171a054e1 James Hilliard      2026-12-19  854  
9b520171a054e1 James Hilliard      2026-12-19  855  	/* device_add() makes the provider visible before registration completes. */
9b520171a054e1 James Hilliard      2026-12-19  856  	if (!(nvmem->flags & FLAG_REGISTERED) || READ_ONCE(nvmem->layout))
9b520171a054e1 James Hilliard      2026-12-19  857  		return -EPROBE_DEFER;
9b520171a054e1 James Hilliard      2026-12-19  858  
9b520171a054e1 James Hilliard      2026-12-19  859  	return -ENOENT;
9b520171a054e1 James Hilliard      2026-12-19  860  }
9b520171a054e1 James Hilliard      2026-12-19  861  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

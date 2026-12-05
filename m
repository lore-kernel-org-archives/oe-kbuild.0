Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=euRMAHm4yiO5oN5vfHpHUhpmln4fs7HVV49OEmo0tMQYmSM9k8sPmr3envpdH1SM4C9Y
	 yBWQOIta3+9VqJ2LKBdC1Ld27zpvNQPe+zVOJXE4f+bP6RDmCXzQVIoian4BXi3xIIB/s
	 4FAmxslFqU6jBwPIdkUgxI/gnJeyOCRIbKD5j177WniFX9T/8n2MOOlf7jy+RC9inB5xI
	 JfupKt4qusS8VaU86THP3ZN5UPf8fQoP3uYM09erzp+H3aZKt41FpZmQq0FciegNb2XwZ
	 ftmH/NCKkMYa83QmNn8L+/aPoDp6AXq4Jwg5pGmOmoyAJohWWQ2LcB9w9J7T3ACxiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=9WsGRVhCumIkOeuWDesuxGDYTG3n26fv5FH06afrZPA=;
	b=VNe23/CovQKnbFLC+J7dYD8T6sZXmM3aJsuEebkXbpnzo5NmKUJCOL913QL+rmP+GykQ
	 XLuq3kOIcKmy3RS59/WTFkyzrMw95FcjJrdqIXwg7zbyKsD2OcJoAcxHpa8qaJyulmyD8
	 I6iipnBq3x6sslbkilHsUTI18Wva56y0YIOm6+RzUYEQRgrJgEJu+nXg9zGN+M6lsVM2R
	 HEQOWL0RK2z01FDhq/e60EgmAtbIX4zH89B4FLk5q+ThgOMI8aD9XvzsEaNNHFmTdvBg3
	 E3as6ISAlkAvVbV+nlMIdk8b/Kjslzc2SUIrDqfwt9nPeQ/aFXs/JudS8XGQc/TcLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nzr0LeIJ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E3606A68B
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6E3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nzr0LeIJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=9WsGRVhCumIkOeuWDesuxGDYTG3n26fv5FH06afrZPA=;
  b=Nzr0LeIJUm7At/0WpSNGJMO3WasOhOoSuKcgaogRUF7fe12u+LrvRPpC
   7hCsXz6+wcTEkjflj9K/ew18//DCM1OOMAQPDPSqwzARv2nSV34hOygfq
   rPcYPf7JFKYfbaQD+fG0vVC8Ys+RBhaVfSfW+J49SHrNuY26/nKwKpeAY
   sDWDU6gwHkSyDRz9GvMj/LP1g4eLVqat5VLiU9nJB3gnXIMtZjQYMMOvN
   1uPpyBNQRxiLAd5EWz9qUctOxfAvDapvgnfZq5Gj5rriOF7HyNo4CQZxP
   fineSyxmSm9hKK7alauaj+8LhSU/hbt0sJhucgCxECaCRl5DCt7TMjtJn
   g==;
X-CSE-ConnectionGUID: H4zdw+UiRNKm1wYJS4t/mw==
X-CSE-MsgGUID: hnc2n+/mSoipyXAzLAw0rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442062"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442062"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: G1alfnBxSjyiUoq8VTcazg==
X-CSE-MsgGUID: J/WBobxfSYen1U3TUkMpIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292219"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2T-0yB2;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:51 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261205124041.rC9kOR7B-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
TO: Ahmed Tiba <ahmed.tiba@arm.com>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Tony Luck <tony.luck@intel.com>
TO: Borislav Petkov <bp@alien8.de>
TO: Hanjun Guo <guohanjun@huawei.com>
TO: Mauro Carvalho Chehab <mchehab@kernel.org>
CC: linux-media@vger.kernel.org
TO: Shuai Xue <xueshuai@linux.alibaba.com>
TO: Len Brown <lenb@kernel.org>
TO: Saket Dumbre <saket.dumbre@intel.com>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Jonathan Cameron <jic23@kernel.org>
TO: Dave Jiang <dave.jiang@intel.com>
TO: Alison Schofield <alison.schofield@intel.com>
TO: Vishal Verma <vishal.l.verma@intel.com>
TO: Ira Weiny <iweiny@kernel.org>
TO: Li Ming <ming.li@zohomail.com>
TO: Mahesh J Salgaonkar <mahesh@linux.ibm.com>
TO: "Oliver O'Halloran" <oohall@gmail.com>
TO: Bjorn Helgaas <helgaas@kernel.org>
TO: Ahmed Tiba <ahmed.tiba@arm.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Jonathan Corbet <corbet@lwn.net>
TO: Shuah Khan <skhan@linuxfoundation.org>
CC: linux-kernel@vger.kernel.org
CC: linux-acpi@vger.kernel.org
CC: acpica-devel@lists.linux.dev
CC: linux-cxl@vger.kernel.org

Hi Ahmed,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Ahmed-Tiba/ACPI-APEI-GHES-wait-for-RCU-readers-before-unmapping/20261203-134006
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b%40arm.com
patch subject: [PATCH v8 22/22] RAS: add firmware-first CPER provider
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: um-allyesconfig (https://download.01.org/0day-ci/archive/20261205/20261205124041.rC9kOR7B-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205124041.rC9kOR7B-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205124041.rC9kOR7B-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/bin/ld: drivers/ras/cper-esource.o: in function `cper_esource_get_estatus_len':
   cper-esource.c:(.text+0x4bc): undefined reference to `cper_estatus_check_header'
   /usr/bin/ld: drivers/ras/cper-esource.o: in function `cper_esource_process':
   cper-esource.c:(.text+0xe05): undefined reference to `cper_estatus_check'
>> /usr/bin/ld: cper-esource.c:(.text+0xeb4): undefined reference to `ghes_severity'
>> /usr/bin/ld: cper-esource.c:(.text+0xf16): undefined reference to `ghes_estatus_cached'
>> /usr/bin/ld: cper-esource.c:(.text+0xf97): undefined reference to `ghes_cper_handle_status'
>> /usr/bin/ld: cper-esource.c:(.text+0xfde): undefined reference to `ghes_print_estatus'
>> /usr/bin/ld: cper-esource.c:(.text+0x1032): undefined reference to `ghes_estatus_cache_add'
>> /usr/bin/ld: cper-esource.c:(.text+0x11aa): undefined reference to `__ghes_print_estatus'
   /usr/lib/gcc/x86_64-linux-gnu/14/crtbegin.o: in function `deregister_tm_clones':
   crtstuff.c:(.text+0x7): relocation truncated to fit: R_X86_64_32S against `.tm_clone_table'
   /usr/lib/gcc/x86_64-linux-gnu/14/crtbegin.o: in function `register_tm_clones':
   crtstuff.c:(.text+0x38): relocation truncated to fit: R_X86_64_32S against `.tm_clone_table'
   collect2: error: ld returned 1 exit status

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

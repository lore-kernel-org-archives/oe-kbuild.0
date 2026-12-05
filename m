Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464621;
	b=1WtvYoKXclMoTBQRG47lJdgBubJ11rZE6ATfr8bpSNY6ci5dHdvlCZdbNegd8jE5t8Pg
	 bJ4GBrjb6kT6+6quvphn5akJ1yI67SmVc4bxRKXQ0pmjPBe/ju7eSBXx6LAe6MYahp57H
	 NlHQFm6SeaRMdM7rfV0wF2RriZkwktDqZbtxSBmwjOaWx8cG8sacl0/DifczkgDS4G8y2
	 CLJU5m/1pPpuULGbb6BIoRnsrCSFF2wr7icd0Ag+WqlzcgpUZXmooETJ+c4DoQFXpXU8x
	 9GK4oz5xixG3KOCR1VqK+FLNf03HVbZmadqhkTGUfebqLOYKcEeAFn4q+p5Vydh965w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464621;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=ajVcXB7mcHd17G5E7DPwUjZjotWYhS3g7ZMIGPWK3yo=;
	b=5ZewhDuWcEmzSb6OkhBC5NEtrj7ecOLivcuGA9c7dy6ZVIyJbA7XYdOJLfh3akAQcm62
	 julFmd4hbY1bVIFR9Q70WlyeMmu6hVAZQHkUK+qxO6J0OEUUjLYYUff6bjCjWjU2HpqWY
	 9/9sRasp3z/GP/+cUbzZySq8J3r00NOrKMnLjb+FsdDUnSYasPqmV/djoYxIXvFEVbD/e
	 5ydGdRysfAEjKuCTcKOmUkpP/YU05tnLD8LjlAvruOAl5R9g2qhhMVaqyKsXx3XfuLxb8
	 BrFWo2s/pf2bkbfE+qV3Fz8w1mT0WZyH06+apSgOgOuJZR1UmRoWDneXXu/Ihjl8Mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7Y1Fxs6;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB39606A330
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB39606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7Y1Fxs6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464622; x=1828000622;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ajVcXB7mcHd17G5E7DPwUjZjotWYhS3g7ZMIGPWK3yo=;
  b=G7Y1Fxs6OCNPeMpk+xtxiE6Ehq5g0QQLlcLKJDXNwkJRqIOFMvorEVnd
   CG+fGF9gaOVgGsZ/ltykVkDhFlSKR8hXbQ53Wk4XX+l77dt3ZOLBSg8RT
   MKSfxwMAONHyiav1+mtut83pmadmXq8j50GcRwFTrhAUW2lHfXf3XbJ85
   kqfh6HOa19iibGWrr6orS+AQXqvWN2lvDgOOLTys7JE1RG/WFIYtPMIIO
   nSVq421mvhW3Y29/mlH1vWdwc78EJCqcl9dEaijWPWBtuE+9WPWZShIs/
   alfwfxUrO1VI506KENgIsilbeKqi5RRNcFZH4fVVkBYhIPTpbslgd+sY6
   g==;
X-CSE-ConnectionGUID: /fHmKULZSK6NBjLRY0wOcg==
X-CSE-MsgGUID: SELiL7KoSYWVXMxDjcqAqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357632"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357632"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:57:01 -0800
X-CSE-ConnectionGUID: O5KbndemQIObf4PpU/U0SQ==
X-CSE-MsgGUID: X5rYes6pT8Ws3DrG2a+/QQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059282"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:57:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmVl-00000001m4d-3Otl;
	Sat, 05 Dec 2026 09:56:57 +0000
Date: Sat, 5 Dec 2026 17:56:01 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205172849.wb96gHDf-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261204-tonyk-robust_futex-v9-12-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-12-743d68d488b5@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Ingo Molnar <mingo@redhat.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Darren Hart <dvhart@infradead.org>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Arnd Bergmann <arnd@arndb.de>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: Waiman Long <longman@redhat.com>
TO: Ryan Houdek <Sonicadvance1@gmail.com>
TO: Florian Weimer <fweimer@redhat.com>
TO: Thomas Gleixner <tglx@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: linux-kselftest@vger.kernel.org
CC: linux-api@vger.kernel.org
CC: kernel-dev@igalia.com
CC: libc-coord@lists.openwall.com
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-12-743d68d488b5%40igalia.com
patch subject: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: sparc-randconfig-1001-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205172849.wb96gHDf-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205172849.wb96gHDf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205172849.wb96gHDf-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: arch/sparc/kernel/head_64.o: in function `sys_call_table32':
   arch/sparc/kernel/hvcalls.S:928:(.text+0x22da8): undefined reference to `sys_set_robust_list2'
>> sparc64-linux-ld: arch/sparc/kernel/hvcalls.S:928:(.text+0x22dac): undefined reference to `sys_get_robust_list2'
   sparc64-linux-ld: arch/sparc/kernel/head_64.o: in function `sys_call_table64':
   arch/sparc/kernel/hvcalls.S:928:(.text+0x23514): undefined reference to `sys_set_robust_list2'
   sparc64-linux-ld: arch/sparc/kernel/hvcalls.S:928:(.text+0x23518): undefined reference to `sys_get_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

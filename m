Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794613;
	b=memru660E7UvT7ypDyHai3eBndM1u25+qFPdJG/TcM0Qy3MNHsaLqZdseBGt9wxzOWtv
	 BvFXDtKSBGxNNpXhjT2Qj89hncaFCVrAJsBiTWkqKmpF7wlR7WcN0d9caXMrbo1YDUbHM
	 iltb2aDAoFhqMNud0fMmPdS+uDD9RUwdBof5cTIU/Oy8QkMaUmTwv7WpeC68m2KTKNfxk
	 mvROlGCO8LIsHqWG5EQEZCP7t94Haks8yaz9Nuwcf4XMArLuXBY0dGOO4pElxa4cAdMi5
	 03fXv1lh0c0lk4AQ6iC6n8oi40C60v8xX9Sgs4dizCvEH4A2VJbdfKglC3WPfWTljyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794613;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=RDDTrYRNCxC5HJ6ukJLmayGw4oyOazJrmmmR8xejQWQ=;
	b=eFCDhJtm7OBL1w4SjZMWYePt79aOP6M6KfXBQn0MozvR8yOPdNjby/cPVV3H0utTLttl
	 7ug7mA03zOgSu0F8AP+0OeHy1hA9GnteKjOQqXhbj38YxoBH7n64O8l1u+NdH8LspABFE
	 Kmw0EBddAusFGaoNhxpUJiJVkerg49+yyEC6TOu7mbp7TPk2xWbskLzc6MAUfn1o87jYw
	 6xhqk+dHvyfncS/xM0qseN7h50zTSBnzQa2V68zuIC7VumhhewFalX2ocssCQb42hXbsv
	 3vbZjPm3XsAxtKuGIjgdDrKXRkjKOCzZDbQJzB8bYbk/oSYo/oLOrC06iRo5P04TGiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AJM+8C/u";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063E4606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 19:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AJM+8C/u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797794613; x=1829330613;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RDDTrYRNCxC5HJ6ukJLmayGw4oyOazJrmmmR8xejQWQ=;
  b=AJM+8C/uBznICovMvH86+PvjXFfL12qbdlGXgm8Igk2UztA/vx1SKTqw
   vh2aojPqTp+6HUU6OVW4RPIQCgROIEBRhtE5ipLqKXRcsGGj3YXR4O7nD
   WD0nPUYag/5+TDp5vCD6AZlMAL5T/LLpwUYjkEFAkcoUEc0oTGj1SZYxk
   Kbx/JgRoESCH0UP9i8Bd3CP71FnIDYB73RCxd7K1ctY1HyovjnbjjJwgs
   B4+idtXgOAF89jMiuRsV7wmgX/jj47BD8Brgml73RxMpdjTXSze/2fDba
   eiFHkya/hG1s+TUS62auAU9R4TPkhZEKvtdvnE1S/0Rwz+VaIGwNG5Knr
   g==;
X-CSE-ConnectionGUID: t3y+2X8vRqW8UXd9bbaWYw==
X-CSE-MsgGUID: oxK5b8YISQyzduNy+3YULw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6882157"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6882157"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 11:23:32 -0800
X-CSE-ConnectionGUID: yIif2UhjQFeukNhJUyLEnQ==
X-CSE-MsgGUID: pLVXS3BpTRWbeAq0m4qn+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18589973"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 20 Dec 2026 11:23:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfMVF-000000000BH-2bNQ;
	Sun, 20 Dec 2026 19:23:29 +0000
Date: Sun, 20 Dec 2026 20:22:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220201252.imr0YSoQ-lkp@intel.com>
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
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: dri-devel@lists.freedesktop.org
CC: jani.nikula@intel.com
CC: jeevan.b@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm-randconfig-r2104-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220201252.imr0YSoQ-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220201252.imr0YSoQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220201252.imr0YSoQ-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol '__bad_udelay' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

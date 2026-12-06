Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556479;
	b=WrrASz7tYrPLiQd7jfxRZBCDg1ECg6QuGILcpEeFNu3JS2kNB9+TlFNyRAyTcQEDwPo/
	 JnXi/qSKcpNFB4AD+8dmZeh2hDBelayyZEFE+J3RFRrODovJdzwo3gPqW+WuKGhmlxGjP
	 0o49NMIDkprXALXf4PkLs8T6dVu3XvTOnEoph6uHjYg1he6/z/0MSQ84eVRcCm9mC6qR9
	 gV9C3ScquHWPNYaqqfun2V0PsMOxPgXtGvrqArZG+SoM65tWpb+q2fpCQlP3zUs7zbIkO
	 SkpsK3CuLZTD+JPqb6Oe0Qh0r7L1/XO0sDPTMnCixRE9MdNUOKVkYWWPlk3o4avmMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jOZYzxLHpsR5c40SMXRnw+Ik/jPeqtdOPvRqQVtRYXE=;
	b=pYCUEe65zji9zlfC70PRQrIPU8o3O1KUfA6C846bB2Avhs17ZMKQ5Nh0QJH3ziFYzxxH
	 LFIcfCy07TuagcRENDtyNkX+JUzLqheDKyLCe2YDumwC1+35g73ERSY5crCxaAb6XwzxR
	 xGGtTZatvi9zng+yUDJEyeizS0ASo5M/3sSMXD1Tk+p1MMQEvb3Yz2zsLdBAV/1kVn6mw
	 HMr771QfTlqVaM+9SvLKCBScJOikh5It1a8l6fv0ujQjyciplifeWz0EJfgzkF5GK2DRp
	 lWU0nrVG0CZ2stQBwFOtpsSh1AZGyserAcub0qe9GE96wK+vEuurZAVDBf4KcIuGe2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZ3z4PFe;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7761B606A6B1
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7761B606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZ3z4PFe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=jOZYzxLHpsR5c40SMXRnw+Ik/jPeqtdOPvRqQVtRYXE=;
  b=GZ3z4PFeLzRHAKqzLcpQkJHh4SBEXTIG2tTM3udni+XxX7sCFzlh/q/y
   5QMpc8HqwjFY/EYq2kGItdFJr8SRd67A2ASXIyzbCFdOQ8FqCKoCagOMu
   JMCbLcUJVAQQ/kb8quuRZbBn3BElo/6cF084YdvsGqLqojf2zvAtgVwgT
   P/7WdSpsnauTp/cVwAJluifS6YXZOy4VJdwtvougdKad98LICTNbXNtId
   GUBrlh5WdV3R3B/PyaQxQHCs1w4txuaG2Ku4qIAlA6mUWEgrDEqxIb/Q3
   aZTplOGpCQaDXW+LNLmxQyl/jF02CwUFHzu2m/2SuY/yD/QmuCjYwmOrD
   g==;
X-CSE-ConnectionGUID: DR6glkQxTeyK+XuZcqxzzw==
X-CSE-MsgGUID: wwcgUxYOTPGI5S2vcelgDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384258"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384258"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:55 -0800
X-CSE-ConnectionGUID: KkJXLdmhRlqhmUm8fBlkyA==
X-CSE-MsgGUID: uoUnEj42RTidiBoJSkwwcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498764"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004ts-0bAQ;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1050:47:
 sparse: sparse: incorrect type in assignment (different base types)
Message-ID: <20261204140801.ljbFWDwT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Alex Hung <alex.hung@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Harry Wentland <harry.wentland@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 43c9f7cba9f9fcd09a5e23686ab4f0f67b62d888 drm/amdgpu: Pack nested ucode_info struct
date:   4 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 4 months ago
config: arm64-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204140801.ljbFWDwT-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204140801.ljbFWDwT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43c9f7cba9f9 ("drm/amdgpu: Pack nested ucode_info struct")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204140801.ljbFWDwT-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:60:28: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:61:29: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:62:26: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:63:27: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:64:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:65:26: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:66:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:67:26: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:216:44: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:315:14: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c: note: in included file (through drivers/gpu/drm/amd/amdgpu/atom.h):
   drivers/gpu/drm/amd/amdgpu/../include/atombios.h:4533:45: sparse: sparse: array of flexible structures
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:352:14: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:355:14: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:358:14: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:361:18: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:362:26: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:370:30: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:372:38: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:374:30: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:378:30: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:380:30: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:385:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:399:43: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:401:38: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:406:67: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:407:53: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:410:66: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:421:80: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:427:57: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:434:69: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:435:53: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:438:66: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:446:66: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:455:69: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:456:69: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:505:30: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:508:45: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:509:45: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:516:54: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:563:35: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:565:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:609:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:613:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:615:21: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:618:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:622:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:630:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:632:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:649:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:653:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:655:21: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:662:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:664:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:676:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:680:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:682:21: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:689:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:691:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:694:21: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:696:21: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:708:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:720:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:722:47: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:728:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:827:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:828:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:831:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:832:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:835:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:836:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:843:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:844:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:847:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:848:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:851:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:852:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:859:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:860:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:863:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:864:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:867:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:868:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:875:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:876:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:879:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:880:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:883:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:884:40: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:947:47: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:949:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:951:52: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:965:47: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:967:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:969:52: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:987:47: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:989:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:991:52: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1050:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClockParams @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1050:47: sparse:     expected unsigned int [usertype] ulClockParams
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1050:47: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1061:50: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1062:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1070:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClockParams @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1070:47: sparse:     expected unsigned int [usertype] ulClockParams
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1070:47: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1083:50: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1084:49: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1092:33: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1092:33: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1092:33: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1099:40: sparse: sparse: cast to restricted __le32
>> drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1105:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClockFreq:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1105:48: sparse:     expected unsigned int [usertype] ulClockFreq:24
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1105:48: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1111:42: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1112:41: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1116:40: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1146:38: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1146:38: sparse:     expected unsigned int [usertype] ulClock
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1146:38: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1155:47: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1156:44: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1191:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulTargetEngineClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1191:34: sparse:     expected unsigned int [usertype] ulTargetEngineClock
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1191:34: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1193:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1193:40: sparse:     expected unsigned int [usertype] ulClock
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1193:40: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1217:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1219:34: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1220:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1254:28: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1259:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usVoltageLevel @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1259:40: sparse:     expected unsigned short [usertype] usVoltageLevel
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1259:40: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1265:28: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1298:20: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1307:27: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1424:57: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1426:57: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1430:67: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1489:68: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1493:50: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1495:61: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1503:63: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1511:49: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1513:66: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1517:72: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1522:86: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1534:75: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1536:45: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1689:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1689:17: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1706:39: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c:1864:30: sparse: sparse: symbol 'amdgpu_vbios_version_attr_group' was not declared. Should it be static?
--
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1322:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1323:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] Sclk_ss_slew_rate @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1323:9: sparse:     expected unsigned short [usertype] Sclk_ss_slew_rate
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1323:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1344:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinMvdd @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1344:48: sparse:     expected unsigned int [usertype] MinMvdd
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1344:48: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1356:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] ActivityLevel @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1356:46: sparse:     expected unsigned short [usertype] ActivityLevel
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1356:46: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1359:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MclkFrequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1359:9: sparse:     expected unsigned int [usertype] MclkFrequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1359:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1360:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinVoltage @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1360:9: sparse:     expected unsigned int [usertype] MinVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1360:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1409:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] Frequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1409:17: sparse:     expected unsigned int [usertype] Frequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1409:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1410:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinVoltage @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1410:17: sparse:     expected unsigned int [usertype] MinVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1410:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1458:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] Frequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1458:17: sparse:     expected unsigned int [usertype] Frequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1458:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1459:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinVoltage @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1459:17: sparse:     expected unsigned int [usertype] MinVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1459:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1483:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] McArbDramTiming @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1483:36: sparse:     expected unsigned int [usertype] McArbDramTiming
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1483:36: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1484:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] McArbDramTiming2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1484:36: sparse:     expected unsigned int [usertype] McArbDramTiming2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1484:36: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1569:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] VclkFrequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1569:17: sparse:     expected unsigned int [usertype] VclkFrequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1569:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1570:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] DclkFrequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1570:17: sparse:     expected unsigned int [usertype] DclkFrequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1570:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1571:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinVoltage @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1571:17: sparse:     expected unsigned int [usertype] MinVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1571:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1610:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootVddc @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1610:9: sparse:     expected unsigned short [usertype] BootVddc
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1610:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1611:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootVddci @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1611:9: sparse:     expected unsigned short [usertype] BootVddci
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1611:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1612:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootMVdd @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1612:9: sparse:     expected unsigned short [usertype] BootMVdd
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1612:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1838:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a0 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1838:50: sparse:     expected signed int [usertype] a0
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1838:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1839:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1839:50: sparse:     expected signed int [usertype] a1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1839:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1840:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1840:50: sparse:     expected signed int [usertype] a2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1840:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1841:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a0 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1841:50: sparse:     expected signed int [usertype] a0
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1841:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1842:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1842:50: sparse:     expected signed int [usertype] a1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1842:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1843:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1843:50: sparse:     expected signed int [usertype] a2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1843:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1844:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] m1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1844:50: sparse:     expected signed int [usertype] m1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1844:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1845:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] m2 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1845:50: sparse:     expected signed short [usertype] m2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1845:50: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1846:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] b @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1846:50: sparse:     expected unsigned int [usertype] b
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1846:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1849:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] m1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1849:50: sparse:     expected signed int [usertype] m1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1849:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1850:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] m2 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1850:50: sparse:     expected signed short [usertype] m2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1850:50: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1851:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] b @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1851:50: sparse:     expected unsigned int [usertype] b
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1851:50: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1854:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] MaxVoltage @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1854:50: sparse:     expected unsigned short [usertype] MaxVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1854:50: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1855:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1855:51: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1855:51: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1856:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1856:51: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1856:51: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1857:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1857:51: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1857:51: sparse:     got restricted __be32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1858:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] DC_tol_sigma @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1858:51: sparse:     expected unsigned short [usertype] DC_tol_sigma
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1858:51: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1859:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] Platform_mean @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1859:51: sparse:     expected unsigned short [usertype] Platform_mean
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1859:51: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1860:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] PSM_Age_CompFactor @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1860:52: sparse:     expected unsigned short [usertype] PSM_Age_CompFactor
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1860:52: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1861:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] Platform_sigma @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1861:52: sparse:     expected unsigned short [usertype] Platform_sigma
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1861:52: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1865:56: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1865:56: sparse:     expected unsigned short
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:1865:56: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2098:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BifSclkDfs @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2098:47: sparse:     expected unsigned short [usertype] BifSclkDfs
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2098:47: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2100:58: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BifSclkDfs @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2100:58: sparse:     expected unsigned short [usertype] BifSclkDfs
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2100:58: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2104:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2104:32: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2104:32: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2106:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SystemFlags @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2106:9: sparse:     expected unsigned int [usertype] SystemFlags
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2106:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2107:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] VRConfig @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2107:9: sparse:     expected unsigned int [usertype] VRConfig
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2107:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2108:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SmioMask1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2108:9: sparse:     expected unsigned int [usertype] SmioMask1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2108:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2109:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SmioMask2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2109:9: sparse:     expected unsigned int [usertype] SmioMask2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2109:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2110:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SclkStepSize @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2110:9: sparse:     expected unsigned int [usertype] SclkStepSize
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2110:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2111:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] CurrSclkPllRange @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2111:9: sparse:     expected unsigned int [usertype] CurrSclkPllRange
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2111:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2112:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitHigh @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2112:9: sparse:     expected unsigned short [usertype] TemperatureLimitHigh
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2112:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2113:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitLow @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2113:9: sparse:     expected unsigned short [usertype] TemperatureLimitLow
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2113:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2114:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] VoltageResponseTime @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2114:9: sparse:     expected unsigned short [usertype] VoltageResponseTime
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2114:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2115:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] PhaseResponseTime @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2115:9: sparse:     expected unsigned short [usertype] PhaseResponseTime
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2115:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2221:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] TempMin @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2221:27: sparse:     expected signed short [usertype] TempMin
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2221:27: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2223:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] TempMed @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2223:27: sparse:     expected signed short [usertype] TempMed
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2223:27: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2225:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] TempMax @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2225:27: sparse:     expected signed short [usertype] TempMax
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2225:27: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2228:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] Slope1 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2228:26: sparse:     expected signed short [usertype] Slope1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2228:26: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2229:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] Slope2 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2229:26: sparse:     expected signed short [usertype] Slope2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2229:26: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2231:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] FdoMin @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2231:26: sparse:     expected signed short [usertype] FdoMin
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2231:26: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2233:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] HystDown @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2233:28: sparse:     expected signed short [usertype] HystDown
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2233:28: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2236:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] HystUp @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2236:26: sparse:     expected signed short [usertype] HystUp
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2236:26: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2238:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] HystSlope @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2238:29: sparse:     expected signed short [usertype] HystSlope
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2238:29: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2240:31: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] TempRespLim @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2240:31: sparse:     expected signed short [usertype] TempRespLim
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2240:31: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2244:33: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] RefreshPeriod @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2244:33: sparse:     expected unsigned int [usertype] RefreshPeriod
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2244:33: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2248:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] FdoMax @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2248:26: sparse:     expected signed short [usertype] FdoMax
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2248:26: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2396:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [assigned] [usertype] low_sclk_interrupt_threshold @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2396:17: sparse:     expected unsigned int [assigned] [usertype] low_sclk_interrupt_threshold
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2396:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2614:33: sparse: sparse: restricted __be16 degrades to integer
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2615:57: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] ActivityLevel @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2615:57: sparse:     expected unsigned short [usertype] ActivityLevel
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2615:57: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2620:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] tmp @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2620:37: sparse:     expected unsigned int [usertype] tmp
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2620:37: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2622:33: sparse: sparse: incorrect type in argument 4 (different base types) @@     expected unsigned int [usertype] value @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2622:33: sparse:     expected unsigned int [usertype] value
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2622:33: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2634:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [assigned] [usertype] tmp @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2634:37: sparse:     expected unsigned int [assigned] [usertype] tmp
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2634:37: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2637:33: sparse: sparse: incorrect type in argument 4 (different base types) @@     expected unsigned int [usertype] value @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2637:33: sparse:     expected unsigned int [usertype] value
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2637:33: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/polaris10_smumgr.c:2649:33: sparse: sparse: restricted __be16 degrades to integer
--
   drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:47:19: sparse: sparse: incorrect type in initializer (different base types) @@     expected unsigned short [usertype] out @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:47:19: sparse:     expected unsigned short [usertype] out
   drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:47:19: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:77:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] lpI2CDataOut @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:77:35: sparse:     expected unsigned short [usertype] lpI2CDataOut
   drivers/gpu/drm/amd/amdgpu/atombios_i2c.c:77:35: sparse:     got restricted __le16 [usertype]
--
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:336:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:336:27: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:336:27: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:405:59: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:405:59: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:405:59: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:415:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:415:50: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:415:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:421:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:421:50: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:421:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:599:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:599:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:599:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:634:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:634:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:634:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:654:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:654:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:654:46: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:703:68: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulPixelClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:703:68: sparse:     expected unsigned int [usertype] ulPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:703:68: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:827:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:827:52: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:827:52: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:833:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:833:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:833:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:835:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:835:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:835:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:837:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:837:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:837:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:864:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:864:52: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:864:52: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:870:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:870:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:870:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:872:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:872:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:872:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:874:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:874:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:874:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:906:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:906:52: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:906:52: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:912:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:912:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:912:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:914:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:914:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:914:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:916:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:916:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:916:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:965:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:965:52: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:965:52: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:971:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:971:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:971:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:973:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:973:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:973:62: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:975:62: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:975:62: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:975:62: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1027:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1027:52: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1027:52: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1029:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1029:52: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1029:52: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1084:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSymClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1084:52: sparse:     expected unsigned int [usertype] ulSymClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1084:52: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1086:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSymClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1086:52: sparse:     expected unsigned int [usertype] ulSymClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1086:52: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1237:58: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1237:58: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1237:58: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1253:67: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usConnectorId @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1253:67: sparse:     expected unsigned short [usertype] usConnectorId
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1253:67: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1255:66: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1255:66: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1255:66: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1696:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usDeviceID @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1696:50: sparse:     expected unsigned short [usertype] usDeviceID
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1696:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1698:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usDeviceID @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1698:50: sparse:     expected unsigned short [usertype] usDeviceID
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1698:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1700:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usDeviceID @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1700:50: sparse:     expected unsigned short [usertype] usDeviceID
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1700:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1704:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usDeviceID @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1704:50: sparse:     expected unsigned short [usertype] usDeviceID
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1704:50: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1989:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1991:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1993:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1995:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1997:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:1999:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2001:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2003:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2005:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2007:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2010:24: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2022:46: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2023:47: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2038:21: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2047:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_encoders.c:2052:49: sparse: sparse: cast to restricted __le16
--
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:529:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] pixclk_100hz @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:529:34: sparse:     expected unsigned int [usertype] pixclk_100hz
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:529:34: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:624:23: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] h_size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:624:23: sparse:     expected unsigned short [usertype] h_size
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:624:23: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:626:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] h_blanking_time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:626:32: sparse:     expected unsigned short [usertype] h_blanking_time
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:626:32: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:630:23: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] v_size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:630:23: sparse:     expected unsigned short [usertype] v_size
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:630:23: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:632:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] v_blanking_time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:632:32: sparse:     expected unsigned short [usertype] v_blanking_time
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:632:32: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:639:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] h_syncoffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:639:29: sparse:     expected unsigned short [usertype] h_syncoffset
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:639:29: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:642:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] h_syncwidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:642:28: sparse:     expected unsigned short [usertype] h_syncwidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:642:28: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:647:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] v_syncoffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:647:29: sparse:     expected unsigned short [usertype] v_syncoffset
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:647:29: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:650:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] v_syncwidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:650:28: sparse:     expected unsigned short [usertype] v_syncwidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:650:28: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:659:33: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:658:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] modemiscinfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:658:37: sparse:     expected unsigned short [usertype] modemiscinfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:658:37: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:664:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:663:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] modemiscinfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:663:37: sparse:     expected unsigned short [usertype] modemiscinfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:663:37: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:669:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:668:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] modemiscinfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:668:37: sparse:     expected unsigned short [usertype] modemiscinfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:668:37: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:687:39: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected restricted __le16 [usertype] *var @@     got unsigned short * @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:687:39: sparse:     expected restricted __le16 [usertype] *var
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:687:39: sparse:     got unsigned short *
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:693:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:692:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] modemiscinfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:692:37: sparse:     expected unsigned short [usertype] modemiscinfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:692:37: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:962:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] dceclk_10khz @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:962:43: sparse:     expected unsigned int [usertype] dceclk_10khz
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:962:43: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table2.c:971:53: sparse: sparse: cast to restricted __le32
--
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:54:66: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:84:48: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:106:42: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:119:36: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:161:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:202:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:227:53: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulTargetEngineClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:227:53: sparse:     expected unsigned int [usertype] ulTargetEngineClock
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:227:53: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:232:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:232:51: sparse:     expected unsigned int [usertype] ulClock
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:232:51: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:267:29: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:279:27: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:303:33: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:303:33: sparse:     expected unsigned int [usertype] ulClock
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:303:33: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:312:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:314:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:352:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:352:41: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:352:41: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:373:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:373:41: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:373:41: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:384:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:386:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:388:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:403:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:403:32: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:403:32: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:411:40: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:426:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:426:40: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:426:40: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:437:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:440:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:442:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:463:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:463:40: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:463:40: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:471:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:472:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:477:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:478:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:479:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:480:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:481:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:495:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:495:40: sparse:     expected unsigned int [usertype] ulClock:24
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:495:40: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:507:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:510:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:512:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:543:36: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:601:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:603:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:607:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:621:29: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:633:33: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:711:54: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usVoltageLevel @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:711:54: sparse:     expected unsigned short [usertype] usVoltageLevel
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:711:54: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:713:54: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSCLKFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:713:54: sparse:     expected unsigned int [usertype] ulSCLKFreq
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:713:54: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:721:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:758:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSCLKFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:758:49: sparse:     expected unsigned int [usertype] ulSCLKFreq
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:758:49: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:768:20: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:793:26: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:796:44: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:800:44: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:857:17: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:859:50: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:870:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:871:48: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:935:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usEfuseIndex @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:935:41: sparse:     expected unsigned short [usertype] usEfuseIndex
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:935:41: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:944:31: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:978:53: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usVoltageLevel @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:978:53: sparse:     expected unsigned short [usertype] usVoltageLevel
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:978:53: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:979:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSCLKFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:979:49: sparse:     expected unsigned int [usertype] ulSCLKFreq
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:979:49: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:986:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1010:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1012:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1014:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1049:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1050:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1051:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1052:49: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1053:50: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1054:51: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1055:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1056:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1057:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1058:45: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1059:45: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1060:45: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1061:48: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1062:48: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1063:47: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1064:47: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1065:47: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1066:46: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1067:38: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1072:38: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1194:37: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1195:37: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1200:37: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/hwmgr/ppatomctrl.c:1201:37: sparse: sparse: cast to restricted __le32
--
>> drivers/gpu/drm/amd/amdgpu/atombios_dp.c:79:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] lpAuxRequest @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_dp.c:79:30: sparse:     expected unsigned short [usertype] lpAuxRequest
   drivers/gpu/drm/amd/amdgpu/atombios_dp.c:79:30: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_dp.c:80:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] lpDataOut @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_dp.c:80:27: sparse:     expected unsigned short [usertype] lpDataOut
   drivers/gpu/drm/amd/amdgpu/atombios_dp.c:80:27: sparse:     got restricted __le16 [usertype]
--
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1269:36: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1270:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] McArbBurstTime @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1270:36: sparse:     expected unsigned int [usertype] McArbBurstTime
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1270:36: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1271:33: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] McArbRfshRate @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1271:33: sparse:     expected unsigned int [usertype] McArbRfshRate
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1271:33: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1272:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] McArbMisc3 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1272:30: sparse:     expected unsigned int [usertype] McArbMisc3
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1272:30: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1356:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] VclkFrequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1356:17: sparse:     expected unsigned int [usertype] VclkFrequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1356:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1357:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] DclkFrequency @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1357:17: sparse:     expected unsigned int [usertype] DclkFrequency
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1357:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1358:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] MinVoltage @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1358:17: sparse:     expected unsigned int [usertype] MinVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1358:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1394:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootVddc @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1394:9: sparse:     expected unsigned short [usertype] BootVddc
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1394:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1395:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootVddci @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1395:9: sparse:     expected unsigned short [usertype] BootVddci
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1395:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1396:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BootMVdd @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1396:9: sparse:     expected unsigned short [usertype] BootMVdd
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1396:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1453:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] DefaultTdp @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1453:27: sparse:     expected unsigned short [usertype] DefaultTdp
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1453:27: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1454:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TargetTdp @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1454:27: sparse:     expected unsigned short [usertype] TargetTdp
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1454:27: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1460:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitEdge @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1460:37: sparse:     expected unsigned short [usertype] TemperatureLimitEdge
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1460:37: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1462:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitHotspot @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1462:40: sparse:     expected unsigned short [usertype] TemperatureLimitHotspot
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1462:40: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1464:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] FanGainEdge @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1464:28: sparse:     expected unsigned short [usertype] FanGainEdge
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1464:28: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1466:31: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] FanGainHotspot @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1466:31: sparse:     expected unsigned short [usertype] FanGainHotspot
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1466:31: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1475:58: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1475:58: sparse:     expected unsigned short
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1475:58: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1476:59: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1476:59: sparse:     expected unsigned short
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1476:59: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1584:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a0 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1584:49: sparse:     expected signed int [usertype] a0
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1584:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1586:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1586:49: sparse:     expected signed int [usertype] a1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1586:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1588:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1588:49: sparse:     expected signed int [usertype] a2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1588:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1590:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a0 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1590:49: sparse:     expected signed int [usertype] a0
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1590:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1592:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1592:49: sparse:     expected signed int [usertype] a1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1592:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1594:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] a2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1594:49: sparse:     expected signed int [usertype] a2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1594:49: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1596:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] m1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1596:48: sparse:     expected signed int [usertype] m1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1596:48: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1598:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] m2 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1598:48: sparse:     expected signed short [usertype] m2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1598:48: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1600:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] b @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1600:47: sparse:     expected signed int [usertype] b
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1600:47: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1604:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] m1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1604:48: sparse:     expected signed int [usertype] m1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1604:48: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1606:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] m2 @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1606:48: sparse:     expected signed short [usertype] m2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1606:48: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1608:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed int [usertype] b @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1608:47: sparse:     expected signed int [usertype] b
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1608:47: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1612:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] MaxVoltage @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1612:35: sparse:     expected unsigned short [usertype] MaxVoltage
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1612:35: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1613:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1613:46: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1613:46: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1615:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1615:46: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1615:46: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1617:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1617:46: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1617:46: sparse:     got restricted __be32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1619:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] DC_tol_sigma @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1619:46: sparse:     expected unsigned short [usertype] DC_tol_sigma
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1619:46: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1621:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] Platform_mean @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1621:47: sparse:     expected unsigned short [usertype] Platform_mean
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1621:47: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1623:52: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] PSM_Age_CompFactor @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1623:52: sparse:     expected unsigned short [usertype] PSM_Age_CompFactor
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1623:52: sparse:     got restricted __be16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1625:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] Platform_sigma @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1625:48: sparse:     expected unsigned short [usertype] Platform_sigma
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1625:48: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1631:56: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1631:56: sparse:     expected unsigned short
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1631:56: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1753:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [assigned] [usertype] tdc_limit @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1753:25: sparse:     expected unsigned short [assigned] [usertype] tdc_limit
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1753:25: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1807:57: sparse: sparse: incorrect type in assignment (different base types) @@     expected signed short [usertype] FuzzyFan_PwmSetDelta @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1807:57: sparse:     expected signed short [usertype] FuzzyFan_PwmSetDelta
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1807:57: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1837:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [assigned] [usertype] hi_sidd @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1837:25: sparse:     expected unsigned short [assigned] [usertype] hi_sidd
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1837:25: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1839:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [assigned] [usertype] lo_sidd @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1839:25: sparse:     expected unsigned short [assigned] [usertype] lo_sidd
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1839:25: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2111:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BifSclkDfs @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2111:47: sparse:     expected unsigned short [usertype] BifSclkDfs
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2111:47: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2114:60: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] BifSclkDfs @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2114:60: sparse:     expected unsigned short [usertype] BifSclkDfs
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2114:60: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2119:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2119:32: sparse:     expected unsigned int
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2119:32: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2121:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SystemFlags @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2121:9: sparse:     expected unsigned int [usertype] SystemFlags
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2121:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2122:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] VRConfig @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2122:9: sparse:     expected unsigned int [usertype] VRConfig
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2122:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2123:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SmioMask1 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2123:9: sparse:     expected unsigned int [usertype] SmioMask1
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2123:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2124:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SmioMask2 @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2124:9: sparse:     expected unsigned int [usertype] SmioMask2
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2124:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2125:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] SclkStepSize @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2125:9: sparse:     expected unsigned int [usertype] SclkStepSize
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2125:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2126:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] CurrSclkPllRange @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2126:9: sparse:     expected unsigned int [usertype] CurrSclkPllRange
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2126:9: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2127:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitHigh @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2127:9: sparse:     expected unsigned short [usertype] TemperatureLimitHigh
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2127:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2128:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] TemperatureLimitLow @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2128:9: sparse:     expected unsigned short [usertype] TemperatureLimitLow
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2128:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2129:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] VoltageResponseTime @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2129:9: sparse:     expected unsigned short [usertype] VoltageResponseTime
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2129:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2130:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] PhaseResponseTime @@     got restricted __be16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2130:9: sparse:     expected unsigned short [usertype] PhaseResponseTime
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2130:9: sparse:     got restricted __be16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2226:17: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [assigned] [usertype] low_sclk_interrupt_threshold @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2226:17: sparse:     expected unsigned int [assigned] [usertype] low_sclk_interrupt_threshold
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2226:17: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:2277:29: sparse: sparse: symbol 'vegam_smu_funcs' was not declared. Should it be static?
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:897:54: sparse: sparse: cast truncates bits from constant value (2d000a becomes a)
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:899:54: sparse: sparse: cast truncates bits from constant value (2d00 becomes 0)
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1061:56: sparse: sparse: cast truncates bits from constant value (f3c0a becomes a)
   drivers/gpu/drm/amd/amdgpu/../pm/powerplay/smumgr/vegam_smumgr.c:1063:56: sparse: sparse: cast truncates bits from constant value (f3c becomes 3c)
--
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:267:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:267:29: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:267:29: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:297:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:297:29: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:297:29: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:445:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:445:35: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:445:35: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:467:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:467:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:467:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:473:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:473:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:473:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:574:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:574:35: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:574:35: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:605:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:605:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:605:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:611:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:611:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:611:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:706:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usInitInfo @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:706:35: sparse:     expected unsigned short [usertype] usInitInfo
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:706:35: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:731:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:731:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:731:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:737:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:737:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:737:45: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:811:27: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:811:27: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:811:27: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:826:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:825:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:825:43: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:825:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:830:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:829:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:829:43: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:829:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:834:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:833:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:833:43: sparse:     expected unsigned short [usertype] usSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:833:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:885:33: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:884:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:884:43: sparse:     expected unsigned int [usertype] ulSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:884:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:889:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:888:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:888:43: sparse:     expected unsigned int [usertype] ulSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:888:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:893:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:892:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulSymClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:892:43: sparse:     expected unsigned int [usertype] ulSymClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:892:43: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:969:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usRefDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:969:40: sparse:     expected unsigned short [usertype] usRefDiv
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:969:40: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:971:39: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:971:39: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:971:39: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:979:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:979:44: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:979:44: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1042:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1042:40: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1042:40: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1044:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulFbDivDecFrac @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1044:47: sparse:     expected unsigned int [usertype] ulFbDivDecFrac
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1044:47: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1057:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1057:45: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1057:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1131:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1131:40: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1131:40: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1133:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulFbDivDecFrac @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1133:47: sparse:     expected unsigned int [usertype] ulFbDivDecFrac
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1133:47: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1146:60: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulPixelClock:24 @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1146:60: sparse:     expected unsigned int [usertype] ulPixelClock:24
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1146:60: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1223:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulPixelClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1223:34: sparse:     expected unsigned int [usertype] ulPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1223:34: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1312:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumPercentage @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1312:43: sparse:     expected unsigned short [usertype] usSpreadSpectrumPercentage
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1312:43: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1361:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumPercentage @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1361:51: sparse:     expected unsigned short [usertype] usSpreadSpectrumPercentage
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1361:51: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1363:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumStep @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1363:45: sparse:     expected unsigned short [usertype] usSpreadSpectrumStep
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1363:45: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1377:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumAmount @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1377:47: sparse:     expected unsigned short [usertype] usSpreadSpectrumAmount
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1377:47: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1431:51: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumAmountFrac @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1431:51: sparse:     expected unsigned short [usertype] usSpreadSpectrumAmountFrac
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1431:51: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1433:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumStep @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1433:45: sparse:     expected unsigned short [usertype] usSpreadSpectrumStep
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1433:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1446:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumAmount @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1446:47: sparse:     expected unsigned short [usertype] usSpreadSpectrumAmount
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1446:47: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1505:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1505:29: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1505:29: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1519:43: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1549:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1549:36: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1549:36: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1569:43: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1838:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1838:30: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1838:30: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1924:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usDeviceID @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1924:37: sparse:     expected unsigned short [usertype] usDeviceID
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:1924:37: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2171:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2171:25: sparse:     expected unsigned short [usertype] usH_Size
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2171:25: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2173:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Blanking_Time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2173:34: sparse:     expected unsigned short [usertype] usH_Blanking_Time
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2173:34: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2176:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2176:25: sparse:     expected unsigned short [usertype] usV_Size
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2176:25: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2178:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Blanking_Time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2178:34: sparse:     expected unsigned short [usertype] usV_Blanking_Time
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2178:34: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2183:31: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncOffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2183:31: sparse:     expected unsigned short [usertype] usH_SyncOffset
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2183:31: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2185:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2185:30: sparse:     expected unsigned short [usertype] usH_SyncWidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2185:30: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2189:31: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncOffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2189:31: sparse:     expected unsigned short [usertype] usV_SyncOffset
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2189:31: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2191:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2191:30: sparse:     expected unsigned short [usertype] usV_SyncWidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2191:30: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2200:33: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2199:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2199:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2199:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2204:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2203:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2203:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2203:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2208:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2207:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2207:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2207:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2225:39: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected restricted __le16 [usertype] *var @@     got unsigned short * @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2225:39: sparse:     expected restricted __le16 [usertype] *var
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2225:39: sparse:     got unsigned short *
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2231:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2230:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2230:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2230:49: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2097:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Total @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2097:26: sparse:     expected unsigned short [usertype] usH_Total
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2097:26: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2098:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Disp @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2098:25: sparse:     expected unsigned short [usertype] usH_Disp
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2098:25: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2099:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncStart @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2099:30: sparse:     expected unsigned short [usertype] usH_SyncStart
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2099:30: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2100:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2100:30: sparse:     expected unsigned short [usertype] usH_SyncWidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2100:30: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2101:26: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Total @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2101:26: sparse:     expected unsigned short [usertype] usV_Total
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2101:26: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2102:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Disp @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2102:25: sparse:     expected unsigned short [usertype] usV_Disp
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2102:25: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2103:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncStart @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2103:30: sparse:     expected unsigned short [usertype] usV_SyncStart
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2103:30: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2105:30: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2105:30: sparse:     expected unsigned short [usertype] usV_SyncWidth
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2105:30: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2121:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2120:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2120:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2120:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2125:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2124:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2124:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2124:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2129:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2128:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2128:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2128:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2144:38: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncStart @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2144:38: sparse:     expected unsigned short [usertype] usV_SyncStart
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2144:38: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2150:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2149:49: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2149:49: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2149:49: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2392:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2392:40: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2392:40: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2424:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulDispEngClkFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2424:44: sparse:     expected unsigned int [usertype] ulDispEngClkFreq
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2424:44: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2437:44: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2519:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usConnectorId @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2519:44: sparse:     expected unsigned short [usertype] usConnectorId
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2519:44: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2529:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2529:43: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2529:43: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2684:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulDCEClkFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2684:45: sparse:     expected unsigned int [usertype] ulDCEClkFreq
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2684:45: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/dc/bios/command_table.c:2688:53: sparse: sparse: cast to restricted __le32
--
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:55:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanTop @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:55:36: sparse:     expected unsigned short [usertype] usOverscanTop
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:55:36: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:56:39: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanBottom @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:56:39: sparse:     expected unsigned short [usertype] usOverscanBottom
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:56:39: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:57:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanLeft @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:57:37: sparse:     expected unsigned short [usertype] usOverscanLeft
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:57:37: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:58:38: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanRight @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:58:38: sparse:     expected unsigned short [usertype] usOverscanRight
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:58:38: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:65:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanLeft @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:65:45: sparse:     expected unsigned short [usertype] usOverscanLeft
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:65:45: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:66:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanRight @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:66:46: sparse:     expected unsigned short [usertype] usOverscanRight
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:66:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:68:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanTop @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:68:44: sparse:     expected unsigned short [usertype] usOverscanTop
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:68:44: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:69:47: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanBottom @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:69:47: sparse:     expected unsigned short [usertype] usOverscanBottom
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:69:47: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:74:38: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanRight @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:74:38: sparse:     expected unsigned short [usertype] usOverscanRight
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:74:38: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:75:37: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanLeft @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:75:37: sparse:     expected unsigned short [usertype] usOverscanLeft
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:75:37: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:76:39: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanBottom @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:76:39: sparse:     expected unsigned short [usertype] usOverscanBottom
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:76:39: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:77:36: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usOverscanTop @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:77:36: sparse:     expected unsigned short [usertype] usOverscanTop
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:77:36: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:200:23: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:200:23: sparse:     expected unsigned short [usertype] usH_Size
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:200:23: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:201:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_Blanking_Time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:201:32: sparse:     expected unsigned short [usertype] usH_Blanking_Time
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:201:32: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:203:23: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Size @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:203:23: sparse:     expected unsigned short [usertype] usV_Size
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:203:23: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:204:32: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_Blanking_Time @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:204:32: sparse:     expected unsigned short [usertype] usV_Blanking_Time
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:204:32: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:206:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncOffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:206:29: sparse:     expected unsigned short [usertype] usH_SyncOffset
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:206:29: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:208:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usH_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:208:28: sparse:     expected unsigned short [usertype] usH_SyncWidth
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:208:28: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:210:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncOffset @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:210:29: sparse:     expected unsigned short [usertype] usV_SyncOffset
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:210:29: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:212:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usV_SyncWidth @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:212:28: sparse:     expected unsigned short [usertype] usV_SyncWidth
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:212:28: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:228:39: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usAccess @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:228:39: sparse:     expected unsigned short [usertype] usAccess
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:228:39: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:277:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumAmountFrac @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:277:44: sparse:     expected unsigned short [usertype] usSpreadSpectrumAmountFrac
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:277:44: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:292:40: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumAmount @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:292:40: sparse:     expected unsigned short [usertype] usSpreadSpectrumAmount
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:292:40: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:293:38: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usSpreadSpectrumStep @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:293:38: sparse:     expected unsigned short [usertype] usSpreadSpectrumStep
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:293:38: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:390:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:390:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:390:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:399:42: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:402:53: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:402:53: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:402:53: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:413:61: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:413:61: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:413:61: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:432:42: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:492:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:492:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:492:46: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:499:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulDispEngClkFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:499:50: sparse:     expected unsigned int [usertype] ulDispEngClkFreq
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:499:50: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:544:56: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulDCEClkFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:544:56: sparse:     expected unsigned int [usertype] ulDCEClkFreq
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:544:56: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:548:36: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:607:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:607:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:607:46: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:608:42: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usRefDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:608:42: sparse:     expected unsigned short [usertype] usRefDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:608:42: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:609:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:609:41: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:609:41: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:617:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:617:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:617:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:618:42: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usRefDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:618:42: sparse:     expected unsigned short [usertype] usRefDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:618:42: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:619:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:619:41: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:619:41: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:627:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:627:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:627:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:628:42: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usRefDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:628:42: sparse:     expected unsigned short [usertype] usRefDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:628:42: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:629:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:629:41: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:629:41: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:644:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usPixelClock @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:644:46: sparse:     expected unsigned short [usertype] usPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:644:46: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:646:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:646:41: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:646:41: sparse:     got restricted __le16 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:647:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulFbDivDecFrac @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:647:48: sparse:     expected unsigned int [usertype] ulFbDivDecFrac
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:647:48: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:674:50: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulDispEngClkFreq @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:674:50: sparse:     expected unsigned int [usertype] ulDispEngClkFreq
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:674:50: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:676:41: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] usFbDiv @@     got restricted __le16 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:676:41: sparse:     expected unsigned short [usertype] usFbDiv
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:676:41: sparse:     got restricted __le16 [usertype]
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:677:48: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulFbDivDecFrac @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:677:48: sparse:     expected unsigned int [usertype] ulFbDivDecFrac
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:677:48: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:706:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ulPixelClock @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:706:46: sparse:     expected unsigned int [usertype] ulPixelClock
   drivers/gpu/drm/amd/amdgpu/atombios_crtc.c:706:46: sparse:     got restricted __le32 [usertype]

vim +1050 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c

d38ceaf99ed015f Alex Deucher                 2015-04-20  1026  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1027  int amdgpu_atombios_get_clock_dividers(struct amdgpu_device *adev,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1028  				       u8 clock_type,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1029  				       u32 clock,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1030  				       bool strobe_mode,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1031  				       struct atom_clock_dividers *dividers)
d38ceaf99ed015f Alex Deucher                 2015-04-20  1032  {
d38ceaf99ed015f Alex Deucher                 2015-04-20  1033  	union get_clock_dividers args;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1034  	int index = GetIndexIntoMasterTable(COMMAND, ComputeMemoryEnginePLL);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1035  	u8 frev, crev;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1036  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1037  	memset(&args, 0, sizeof(args));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1038  	memset(dividers, 0, sizeof(struct atom_clock_dividers));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1039  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1040  	if (!amdgpu_atom_parse_cmd_header(adev->mode_info.atom_context, index, &frev, &crev))
d38ceaf99ed015f Alex Deucher                 2015-04-20  1041  		return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1042  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1043  	switch (crev) {
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1044  	case 2:
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1045  	case 3:
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1046  	case 5:
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1047  		/* r6xx, r7xx, evergreen, ni, si.
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1048  		 * TODO: add support for asic_type <= CHIP_RV770*/
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1049  		if (clock_type == COMPUTE_ENGINE_PLL_PARAM) {
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26 @1050  			args.v3.ulClockParams = cpu_to_le32((clock_type << 24) | clock);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1051  
92549780e32718d Tim Huang                    2024-08-01  1052  			if (amdgpu_atom_execute_table(adev->mode_info.atom_context,
92549780e32718d Tim Huang                    2024-08-01  1053  			    index, (uint32_t *)&args, sizeof(args)))
92549780e32718d Tim Huang                    2024-08-01  1054  				return -EINVAL;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1055  
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1056  			dividers->post_div = args.v3.ucPostDiv;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1057  			dividers->enable_post_div = (args.v3.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1058  						     ATOM_PLL_CNTL_FLAG_PLL_POST_DIV_EN) ? true : false;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1059  			dividers->enable_dithen = (args.v3.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1060  						   ATOM_PLL_CNTL_FLAG_FRACTION_DISABLE) ? false : true;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1061  			dividers->whole_fb_div = le16_to_cpu(args.v3.ulFbDiv.usFbDiv);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1062  			dividers->frac_fb_div = le16_to_cpu(args.v3.ulFbDiv.usFbDivFrac);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1063  			dividers->ref_div = args.v3.ucRefDiv;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1064  			dividers->vco_mode = (args.v3.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1065  					      ATOM_PLL_CNTL_FLAG_MPLL_VCO_MODE) ? 1 : 0;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1066  		} else {
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1067  			/* for SI we use ComputeMemoryClockParam for memory plls */
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1068  			if (adev->asic_type >= CHIP_TAHITI)
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1069  				return -EINVAL;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1070  			args.v5.ulClockParams = cpu_to_le32((clock_type << 24) | clock);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1071  			if (strobe_mode)
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1072  				args.v5.ucInputFlag = ATOM_PLL_INPUT_FLAG_PLL_STROBE_MODE_EN;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1073  
92549780e32718d Tim Huang                    2024-08-01  1074  			if (amdgpu_atom_execute_table(adev->mode_info.atom_context,
92549780e32718d Tim Huang                    2024-08-01  1075  			    index, (uint32_t *)&args, sizeof(args)))
92549780e32718d Tim Huang                    2024-08-01  1076  				return -EINVAL;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1077  
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1078  			dividers->post_div = args.v5.ucPostDiv;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1079  			dividers->enable_post_div = (args.v5.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1080  						     ATOM_PLL_CNTL_FLAG_PLL_POST_DIV_EN) ? true : false;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1081  			dividers->enable_dithen = (args.v5.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1082  						   ATOM_PLL_CNTL_FLAG_FRACTION_DISABLE) ? false : true;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1083  			dividers->whole_fb_div = le16_to_cpu(args.v5.ulFbDiv.usFbDiv);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1084  			dividers->frac_fb_div = le16_to_cpu(args.v5.ulFbDiv.usFbDivFrac);
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1085  			dividers->ref_div = args.v5.ucRefDiv;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1086  			dividers->vco_mode = (args.v5.ucCntlFlag &
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1087  					      ATOM_PLL_CNTL_FLAG_MPLL_VCO_MODE) ? 1 : 0;
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1088  		}
9139d731fdaa52b Maruthi Srinivas Bayyavarapu 2016-04-26  1089  		break;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1090  	case 4:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1091  		/* fusion */
d38ceaf99ed015f Alex Deucher                 2015-04-20 @1092  		args.v4.ulClock = cpu_to_le32(clock);	/* 10 khz */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1093  
92549780e32718d Tim Huang                    2024-08-01  1094  		if (amdgpu_atom_execute_table(adev->mode_info.atom_context,
92549780e32718d Tim Huang                    2024-08-01  1095  		    index, (uint32_t *)&args, sizeof(args)))
92549780e32718d Tim Huang                    2024-08-01  1096  			return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1097  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1098  		dividers->post_divider = dividers->post_div = args.v4.ucPostDiv;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1099  		dividers->real_clock = le32_to_cpu(args.v4.ulClock);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1100  		break;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1101  	case 6:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1102  		/* CI */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1103  		/* COMPUTE_GPUCLK_INPUT_FLAG_DEFAULT_GPUCLK, COMPUTE_GPUCLK_INPUT_FLAG_SCLK */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1104  		args.v6_in.ulClock.ulComputeClockFlag = clock_type;
d38ceaf99ed015f Alex Deucher                 2015-04-20 @1105  		args.v6_in.ulClock.ulClockFreq = cpu_to_le32(clock);	/* 10 khz */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1106  
92549780e32718d Tim Huang                    2024-08-01  1107  		if (amdgpu_atom_execute_table(adev->mode_info.atom_context,
92549780e32718d Tim Huang                    2024-08-01  1108  		    index, (uint32_t *)&args, sizeof(args)))
92549780e32718d Tim Huang                    2024-08-01  1109  			return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1110  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1111  		dividers->whole_fb_div = le16_to_cpu(args.v6_out.ulFbDiv.usFbDiv);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1112  		dividers->frac_fb_div = le16_to_cpu(args.v6_out.ulFbDiv.usFbDivFrac);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1113  		dividers->ref_div = args.v6_out.ucPllRefDiv;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1114  		dividers->post_div = args.v6_out.ucPllPostDiv;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1115  		dividers->flags = args.v6_out.ucPllCntlFlag;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1116  		dividers->real_clock = le32_to_cpu(args.v6_out.ulClock.ulClock);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1117  		dividers->post_divider = args.v6_out.ulClock.ucPostDiv;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1118  		break;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1119  	default:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1120  		return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1121  	}
d38ceaf99ed015f Alex Deucher                 2015-04-20  1122  	return 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1123  }
d38ceaf99ed015f Alex Deucher                 2015-04-20  1124  
1a408c710d9e273 Evan Quan                    2021-12-02  1125  #ifdef CONFIG_DRM_AMDGPU_SI
d38ceaf99ed015f Alex Deucher                 2015-04-20  1126  int amdgpu_atombios_get_memory_pll_dividers(struct amdgpu_device *adev,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1127  					    u32 clock,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1128  					    bool strobe_mode,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1129  					    struct atom_mpll_param *mpll_param)
d38ceaf99ed015f Alex Deucher                 2015-04-20  1130  {
d38ceaf99ed015f Alex Deucher                 2015-04-20  1131  	COMPUTE_MEMORY_CLOCK_PARAM_PARAMETERS_V2_1 args;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1132  	int index = GetIndexIntoMasterTable(COMMAND, ComputeMemoryClockParam);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1133  	u8 frev, crev;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1134  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1135  	memset(&args, 0, sizeof(args));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1136  	memset(mpll_param, 0, sizeof(struct atom_mpll_param));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1137  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1138  	if (!amdgpu_atom_parse_cmd_header(adev->mode_info.atom_context, index, &frev, &crev))
d38ceaf99ed015f Alex Deucher                 2015-04-20  1139  		return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1140  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1141  	switch (frev) {
d38ceaf99ed015f Alex Deucher                 2015-04-20  1142  	case 2:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1143  		switch (crev) {
d38ceaf99ed015f Alex Deucher                 2015-04-20  1144  		case 1:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1145  			/* SI */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1146  			args.ulClock = cpu_to_le32(clock);	/* 10 khz */
d38ceaf99ed015f Alex Deucher                 2015-04-20  1147  			args.ucInputFlag = 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1148  			if (strobe_mode)
d38ceaf99ed015f Alex Deucher                 2015-04-20  1149  				args.ucInputFlag |= MPLL_INPUT_FLAG_STROBE_MODE_EN;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1150  
92549780e32718d Tim Huang                    2024-08-01  1151  			if (amdgpu_atom_execute_table(adev->mode_info.atom_context,
92549780e32718d Tim Huang                    2024-08-01  1152  			    index, (uint32_t *)&args, sizeof(args)))
92549780e32718d Tim Huang                    2024-08-01  1153  				return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1154  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1155  			mpll_param->clkfrac = le16_to_cpu(args.ulFbDiv.usFbDivFrac);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1156  			mpll_param->clkf = le16_to_cpu(args.ulFbDiv.usFbDiv);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1157  			mpll_param->post_div = args.ucPostDiv;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1158  			mpll_param->dll_speed = args.ucDllSpeed;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1159  			mpll_param->bwcntl = args.ucBWCntl;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1160  			mpll_param->vco_mode =
d38ceaf99ed015f Alex Deucher                 2015-04-20  1161  				(args.ucPllCntlFlag & MPLL_CNTL_FLAG_VCO_MODE_MASK);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1162  			mpll_param->yclk_sel =
d38ceaf99ed015f Alex Deucher                 2015-04-20  1163  				(args.ucPllCntlFlag & MPLL_CNTL_FLAG_BYPASS_DQ_PLL) ? 1 : 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1164  			mpll_param->qdr =
d38ceaf99ed015f Alex Deucher                 2015-04-20  1165  				(args.ucPllCntlFlag & MPLL_CNTL_FLAG_QDR_ENABLE) ? 1 : 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1166  			mpll_param->half_rate =
d38ceaf99ed015f Alex Deucher                 2015-04-20  1167  				(args.ucPllCntlFlag & MPLL_CNTL_FLAG_AD_HALF_RATE) ? 1 : 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1168  			break;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1169  		default:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1170  			return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1171  		}
d38ceaf99ed015f Alex Deucher                 2015-04-20  1172  		break;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1173  	default:
d38ceaf99ed015f Alex Deucher                 2015-04-20  1174  		return -EINVAL;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1175  	}
d38ceaf99ed015f Alex Deucher                 2015-04-20  1176  	return 0;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1177  }
d38ceaf99ed015f Alex Deucher                 2015-04-20  1178  
381ec8161d5fab5 Tim Huang                    2024-08-01  1179  int amdgpu_atombios_set_engine_dram_timings(struct amdgpu_device *adev,
d38ceaf99ed015f Alex Deucher                 2015-04-20  1180  					    u32 eng_clock, u32 mem_clock)
d38ceaf99ed015f Alex Deucher                 2015-04-20  1181  {
d38ceaf99ed015f Alex Deucher                 2015-04-20  1182  	SET_ENGINE_CLOCK_PS_ALLOCATION args;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1183  	int index = GetIndexIntoMasterTable(COMMAND, DynamicMemorySettings);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1184  	u32 tmp;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1185  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1186  	memset(&args, 0, sizeof(args));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1187  
d38ceaf99ed015f Alex Deucher                 2015-04-20  1188  	tmp = eng_clock & SET_CLOCK_FREQ_MASK;
d38ceaf99ed015f Alex Deucher                 2015-04-20  1189  	tmp |= (COMPUTE_ENGINE_PLL_PARAM << 24);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1190  
d38ceaf99ed015f Alex Deucher                 2015-04-20 @1191  	args.ulTargetEngineClock = cpu_to_le32(tmp);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1192  	if (mem_clock)
d38ceaf99ed015f Alex Deucher                 2015-04-20  1193  		args.sReserved.ulClock = cpu_to_le32(mem_clock & SET_CLOCK_FREQ_MASK);
d38ceaf99ed015f Alex Deucher                 2015-04-20  1194  
381ec8161d5fab5 Tim Huang                    2024-08-01  1195  	return amdgpu_atom_execute_table(adev->mode_info.atom_context, index,
381ec8161d5fab5 Tim Huang                    2024-08-01  1196  					 (uint32_t *)&args, sizeof(args));
d38ceaf99ed015f Alex Deucher                 2015-04-20  1197  }
d38ceaf99ed015f Alex Deucher                 2015-04-20  1198  

:::::: The code at line 1050 was first introduced by commit
:::::: 9139d731fdaa52b85543f2713d65ca860e0ce884 drm/amdgpu: add si dpm support in amdgpu_atombios

:::::: TO: Maruthi Srinivas Bayyavarapu <Maruthi.Bayyavarapu@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

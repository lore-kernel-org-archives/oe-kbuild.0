Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464562;
	b=CBBuC0+KppKxTFNzCAZqqZ3HOPZO9bykcSJp0wCWtSBx/dqyXJCZVNIPs6ZnodiIxVtr
	 Bn/gRD9tcPK/jIMIFdscsv4TiDsifRuUClsM/GLFP9Ux0fWpgcZAmSRivECKulWnHBmHs
	 wbHuKV61EEa4GThwFV4z125NK3VUVqPi01h1E9fTak+vCeeS23zWAV2OaYv/aWCgAUHuy
	 DaIEB7HdI9jF/v2ltQuhq1WpnAvcjkAedkzedHjIww6KfaQfOv+ug8vZVPx/IFzfxb9zV
	 JzQxqgpPpIYuRXaY5icw2HvDCJFye+Agu1KH6ogHaWMiWtgAZS4GwUn8nygSjMG5RVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=f+/5DwhbKvY9692/0SzvUECVUiIYkwPF7jLlfDb2EKU=;
	b=REsx+y54JiU7cV0A5CaMFBd7W7PyoSzPJzwIi5GOTzLi1ZCYJPSFy43hHaepAw9+2A1+
	 4ct29kVI3bHUv15Z4fkzOCTSxhpZM7Rd2Yqi0zAQu0//QkYaJclcA0cDgR691VEdTQeV4
	 XaDY9Zu5rlAE0jZpg+yaz8sSrnNcEcIL8UchaeXxt2wLbo5uJ0GGmQ6TQ5dHMTC05m72d
	 cz52kbUolJHIAGw3zwVxTwSlIh0RDs+lUn/YPnaQOxsL7xFs/oh6UVTRIRvHmZWukXGM5
	 M9Y4Pw9Rbl/41Gxuy2UOWHZfH0t1Iyl1/oHFeub5+5RqPM6leJDMp06FdOW1ro/XL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRPe204H;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A263A606A32F
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A263A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRPe204H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=f+/5DwhbKvY9692/0SzvUECVUiIYkwPF7jLlfDb2EKU=;
  b=FRPe204HSDOOKbClSbpcYV+TtDsUps9+fwh9+CAhTCDPxH1/Rica5tVJ
   N3V7cb549G9aMp2JyMU+ifRLxxj0p8BKWcstQY7t5BDUm05dLZRtm+Obn
   JIpkVtSg+gDJdyYVEQHWX9CmzDcYO2svcoLxcHrrMjA2aK3/4oq9BTyvr
   9LxPXWgHNYOO/ixpoP+qqniZ+03C1W3DD5V0GE05klhLAK0dlD+nm0PwN
   /uekYpcLFZ4mn2/nLaiOo9D73GCKBTE9h4bZ0XK3MxoWtFnR5xP8yUMQX
   40HXDTQgdWe+npunPIn65RLIJ91ICB4k+3VLSWhukcW+wcH582MtYloAg
   Q==;
X-CSE-ConnectionGUID: 5xOQyMWSR0iM5VTw72CYLQ==
X-CSE-MsgGUID: 6xofLZriToqHWwFj0mMExw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442055"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442055"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: p9zgf8oFSGCP67/TPPeIGg==
X-CSE-MsgGUID: 1LgQazOSSP+adi8l5I1PNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292202"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1o-410J;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:24 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <20261205044836.jXBGV1wt-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
References: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
TO: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Daniel Lezcano <daniel.lezcano@kernel.org>
TO: Zhang Rui <rui.zhang@intel.com>
TO: Lukasz Luba <lukasz.luba@arm.com>
TO: Manivannan Sadhasivam <mani@kernel.org>
TO: Lorenzo Pieralisi <lpieralisi@kernel.org>
TO: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
TO: Rob Herring <robh@kernel.org>
TO: Bjorn Helgaas <helgaas@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Bjorn Andersson <andersson@kernel.org>
TO: Konrad Dybcio <konradybcio@kernel.org>
TO: Abel Vesa <abelvesa@kernel.org>
CC: linux-pm@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-arm-msm@vger.kernel.org
CC: linux-pci@vger.kernel.org
CC: devicetree@vger.kernel.org

Hi Manivannan,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4]

url:    https://github.com/intel-lab-lkp/linux/commits/Manivannan-Sadhasivam-via-B4-Relay/thermal-of-Add-thermal_zone_get_zone_by_node-API/20261125-111741
base:   6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
patch link:    https://lore.kernel.org/r/20261125-glymur-thermal-fix-v1-4-b93a9feae156%40oss.qualcomm.com
patch subject: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal inputs
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205044836.jXBGV1wt-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205044836.jXBGV1wt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205044836.jXBGV1wt-lkp@intel.com/

All errors (new ones prefixed by >>):

   also defined at arch/arm64/boot/dts/qcom/glymur-crd.dtsi:791.8-798.3
>> ERROR: Input tree has errors, aborting (use -f to force output)
--
   also defined at arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts:841.8-848.3
>> ERROR: Input tree has errors, aborting (use -f to force output)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

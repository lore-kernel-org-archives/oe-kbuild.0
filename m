Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965622;
	b=r9h4Doj9GxydzkgYXD1C8FmE6TUR8VJR5excnMqTeq5YnXTI8B7DcXccmPlF3kh1G+Z2
	 KrHT3Ok76gHF3VKKD7dhs7mLPfxgNPdKMCMBC4IfXbF841KtYiRhoA2bjoClXhOQqrrNq
	 9Lz4wWsvJ/h4xDcMDdQ6e6yFfJyCHHe6oOs2VsjCgwuOswoj/eU/lv/DJH0Wr7U1VGXIh
	 OgwQ0/gdBXELP40T+EYBwYJSilRJA/81ytgn3vwpwEPhW6EMNUSeqF2G7G3XFd+ZelLGZ
	 1ZKhMRyPiqJNygY8gvfaiYVkdaZAdXl6PP3Cyv0YL9T3S8pqwpapghYAC6EMHQW//ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=+gZ3euvhVE/VopIBGqnBPBD1pi3UpvNjeT9/9eEjha8=;
	b=1uCFSamoMWc9pWti98rKGuk3Eq3fgnCH+YpKjCa4berN5SZkpWJJWxSOhl1RxVAMaqHz
	 suANqUiTFXJX4V4ZTHFCSMXUespdZt1AcPTpUA4zmqUqjNMp19TK4DMsnGf8QvHwdAdgl
	 LgN0wXd84TetE7SZQwPpoizR3Mo/4yuZN2r1XkY+hNhT9f92a1WPkl7DUNylJ9o9FSDT4
	 FwsYs9NabmlNFoeKiC6HXgHC/KYOVB79sYExcR5z4JTIOMrV+rJ+EPrVaC5qVUEXQEbKB
	 /zZxJLYlPfTGKFo7ZrzZ/i9LHPfzFhjbMUcmurzV3vK5qSnCa2lBrJlibQDmtJljfhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCRWHEDC;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A5C606A325
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 15:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A5C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCRWHEDC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795965623; x=1827501623;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Wjew4rRKSQT3uCeLyL1W0Y0Q5yV3Xm9kNenDr2wGVRs=;
  b=SCRWHEDCQLy1Fl0IvMpuotMluFkMCOMnPfq/mzC+JaS0aSs/e3TsVDg+
   ER+QvbzFZfQh0TC9HsfjWcgYI+zlajBARcci/dITvFGUpHGzv2RECMbCg
   o9dXIFo/JJpgvR+rOzf9M/UpE38zHml0zBMVcGcmxK8yixE/lM/nffM4J
   bQ0Dcg83vH1TcJrNTueupo9Lbt4mscE63AgBJEQTJO2Po4wTh5rC5DLYV
   IAGKDv4kpdWaJ0P/nYns1HHSzPMnpj91258C2cRvpeEXpzz+53+DlCcQs
   RXCc3P8dYsuYYTNWeP3eSMczR8G1EXQSvDMvN7lHy1faRrQGQYmf33Hb5
   Q==;
X-CSE-ConnectionGUID: yXvoTy/iT7Cd+/e8gvbQqA==
X-CSE-MsgGUID: pr5XHzOKTECDUZATjyfAVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4691689"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4691689"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 07:20:21 -0800
X-CSE-ConnectionGUID: +IZEq1TRRWKac51mntOsXg==
X-CSE-MsgGUID: LzSE1XWsQIeGRlnVBgTong==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12783370"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 07:20:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXghN-0000000015W-1uC3;
	Sun, 29 Nov 2026 15:20:17 +0000
Date: Sun, 29 Nov 2026 16:19:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: xlnx,audio-formatter: add the
 AXI4-Stream clocks
Message-ID: <20261129161352.rLP5xbnH-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>
TO: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
TO: Mark Brown <broonie@kernel.org>
TO: Liam Girdwood <lgirdwood@gmail.com>
TO: Vincenzo Frascino <vincenzo.frascino@arm.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Jaroslav Kysela <perex@perex.cz>
TO: Takashi Iwai <tiwai@suse.com>
TO: Michal Simek <monstr@monstr.eu>
CC: linux-sound@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: naveen.gaddipati@amd.com
CC: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>

Hi Dhanunjanrao,

kernel test robot noticed the following build warnings:

[auto build test WARNING on broonie-sound/for-next]
[also build test WARNING on robh/for-next linus/master v7.4-rc4 next-20261127]
[cannot apply to xilinx-xlnx/master]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Dhanunjanrao-Katta/ASoC-dt-bindings-xlnx-audio-formatter-add-the-AXI4-Stream-clocks/20261125-171836
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-next
patch link:    https://lore.kernel.org/r/20261125114839.3642735-2-katta.dhanunjanrao%40amd.com
patch subject: [PATCH 1/4] ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arc-allnoconfig (https://download.01.org/0day-ci/archive/20261129/20261129161352.rLP5xbnH-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129161352.rLP5xbnH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129161352.rLP5xbnH-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml: properties:clock-names: Additional properties are not allowed ('uniqueItems' was unexpected)
   	from schema $id: http://devicetree.org/meta-schemas/string-array.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

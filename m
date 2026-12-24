Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140731;
	b=vZt789BPFxXu5IuZUZsHgS4s0Q6dgRPc4xomrvtiDF7iq7G2OTEfm0P/uM6hgLlgjXmf
	 vmXH+KYo+5MgAcYBfP+QHRI6AHsTBGVKJXstFDBjy70MUW41zcWExadq1YsOe6JOGt6yh
	 S4bGiUfrpaJmGGRR+JXkpouuuy7QYrcGTtIcooZ2Bb+LL0XAQ8jNY4cWg2iDS87zuWnlb
	 r/erKpkOlaY2wMM1428LW3gretecqVtzikpYpN15IEBN/jfYIKjiXv0Ko0mk2fO7tl++N
	 pNt7AYuTYfBeenkivSYOVRmm2WljvO/hzF72Ddh2I5V0IQsBa7Ei4wnFhDtzjmr9xLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=yDWpJt6Twy+HNnrQVC9eqC3TfINEPJaSXG0ZPuWf2+w=;
	b=4/fMMY5NiLfij9PF9pAKL+2aONAV4nrQc99CrNCNitl7vb/M7zA+Myil5kWvZH30KmY4
	 +rRg3zgg6szogzvJKg6ldaZ9ZUPJQYdzUT6aSDXjGzP8ICCv/+TC+vWlsgtV6zDm2Bs3G
	 /Ce9NpzfXDOPG61ZMeEZ+q2GLdmuUPKew8dwE7d7K4nVoQGOCeqgc5D1OSPlt/y34hZom
	 diXz3a2HpE4UFBaQMFjHqjl9wlqNkewoJEhEoTi7hlA58LhIvJqB67WbJ+JFWTXy3Qs/R
	 nV8Ub7t84bouN5lofbQ5C9bymUf6+wkOAaP9QWTn8ET3U61fIM1ngfVaZiwXLKafjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8IXOTsW;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0BD606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 19:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8IXOTsW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798140730; x=1829676730;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=yDWpJt6Twy+HNnrQVC9eqC3TfINEPJaSXG0ZPuWf2+w=;
  b=M8IXOTsWXv4q99SVpmy3j2BoZRtpXxn2mHqQ+LAylPiK2Z8qCjHIIeuE
   QduxDF+eNibpR4960EXaW2/iYnQLwUxlqlrCQn1Vf5EMlH86CwULmqba/
   /hsKHV93PvlutoFpLzK0OVe2JFCnC7zMgJCM+BYfID7iaCk9JKJv162rA
   ngPAroZsE55pT6vpw2Hg9YN8/FL5dYMlPD0BbEBc2+DxsFrIQoZMQBv+9
   e/2yov7rSZSUb5wKLEmrZkL7A1O1CsNZN3ajSPF2h9gZwEkQfK3oQtUSg
   l8bJUGsS4JpLK66fAoKFRUgwhlKsUhhNzJb7zYp+Ar67I8Fabh+F0wIHW
   Q==;
X-CSE-ConnectionGUID: KUEcgx4qS/G6PPDIUpWawQ==
X-CSE-MsgGUID: D+LUn1O7Q5GoQVWyv+pJGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7110421"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7110421"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 11:32:10 -0800
X-CSE-ConnectionGUID: hFgjui5oRM+yFLAyaOc+Gg==
X-CSE-MsgGUID: Ua85NKb8SyO+ac+7yf/0ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19613211"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 11:32:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgoXm-000000001wt-0Ftw;
	Thu, 24 Dec 2026 19:32:06 +0000
Date: Thu, 24 Dec 2026 20:31:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm: merge
 yt9224 into yt921x schema
Message-ID: <20261224202129.rolUVvYs-lkp@intel.com>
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
In-Reply-To: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
TO: Kyle Switch <kyle.switch@motor-comm.com>
TO: andrew@lunn.ch
TO: olteanv@gmail.com
TO: davem@davemloft.net
TO: edumazet@google.com
TO: kuba@kernel.org
TO: pabeni@redhat.com
TO: mmyangfl@gmail.com
TO: horms@kernel.org
TO: linux@armlinux.org.uk
TO: netdev@vger.kernel.org
TO: linux-kernel@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: krzk+dt@kernel.org
CC: conor+dt@kernel.org
CC: david.laight.linux@gmail.com
CC: ming.xu@motor-comm.com
CC: xiaolin.xu@motor-comm.com
CC: jianmin.wang@motor-comm.com
CC: wei.zhang@gl-inet.com
CC: sijia.huang@gl-inet.com
CC: robh@kernel.org
CC: willemb@google.com
CC: mail@tioan.org

Hi Kyle,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyle-Switch/net-dsa-motorcomm-initialize-dsa_switch-based-on-chipid/20261222-151247
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261222071251.3430711-4-kyle.switch%40motor-comm.com
patch subject: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm: merge yt9224 into yt921x schema
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224202129.rolUVvYs-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224202129.rolUVvYs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224202129.rolUVvYs-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml:288:7: [error] no new line character at the end of file (new-line-at-end-of-file)

vim +288 Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml

a9dff2b5f72b5ec David Yang  2025-10-17   68  
a9dff2b5f72b5ec David Yang  2025-10-17   69  examples:
a9dff2b5f72b5ec David Yang  2025-10-17   70    - |
a9dff2b5f72b5ec David Yang  2025-10-17   71      #include <dt-bindings/gpio/gpio.h>
5f28f63c5d1984f David Yang  2026-08-31   72      #include <dt-bindings/leds/common.h>
a9dff2b5f72b5ec David Yang  2025-10-17   73  
a9dff2b5f72b5ec David Yang  2025-10-17   74      mdio {
a9dff2b5f72b5ec David Yang  2025-10-17   75          #address-cells = <1>;
a9dff2b5f72b5ec David Yang  2025-10-17   76          #size-cells = <0>;
a9dff2b5f72b5ec David Yang  2025-10-17   77  
a9dff2b5f72b5ec David Yang  2025-10-17   78          switch@1d {
a9dff2b5f72b5ec David Yang  2025-10-17   79              compatible = "motorcomm,yt9215";
a9dff2b5f72b5ec David Yang  2025-10-17   80              /* default 0x1d, alternate 0x0 */
a9dff2b5f72b5ec David Yang  2025-10-17   81              reg = <0x1d>;
a9dff2b5f72b5ec David Yang  2025-10-17   82              reset-gpios = <&tlmm 39 GPIO_ACTIVE_LOW>;
a9dff2b5f72b5ec David Yang  2025-10-17   83  
a9dff2b5f72b5ec David Yang  2025-10-17   84              mdio {
a9dff2b5f72b5ec David Yang  2025-10-17   85                  #address-cells = <1>;
a9dff2b5f72b5ec David Yang  2025-10-17   86                  #size-cells = <0>;
a9dff2b5f72b5ec David Yang  2025-10-17   87  
a9dff2b5f72b5ec David Yang  2025-10-17   88                  sw_phy0: phy@0 {
a9dff2b5f72b5ec David Yang  2025-10-17   89                      reg = <0x0>;
a9dff2b5f72b5ec David Yang  2025-10-17   90                  };
a9dff2b5f72b5ec David Yang  2025-10-17   91  
a9dff2b5f72b5ec David Yang  2025-10-17   92                  sw_phy1: phy@1 {
a9dff2b5f72b5ec David Yang  2025-10-17   93                      reg = <0x1>;
a9dff2b5f72b5ec David Yang  2025-10-17   94                  };
a9dff2b5f72b5ec David Yang  2025-10-17   95  
a9dff2b5f72b5ec David Yang  2025-10-17   96                  sw_phy2: phy@2 {
a9dff2b5f72b5ec David Yang  2025-10-17   97                      reg = <0x2>;
a9dff2b5f72b5ec David Yang  2025-10-17   98                  };
a9dff2b5f72b5ec David Yang  2025-10-17   99  
a9dff2b5f72b5ec David Yang  2025-10-17  100                  sw_phy3: phy@3 {
a9dff2b5f72b5ec David Yang  2025-10-17  101                      reg = <0x3>;
a9dff2b5f72b5ec David Yang  2025-10-17  102                  };
a9dff2b5f72b5ec David Yang  2025-10-17  103  
a9dff2b5f72b5ec David Yang  2025-10-17  104                  sw_phy4: phy@4 {
a9dff2b5f72b5ec David Yang  2025-10-17  105                      reg = <0x4>;
a9dff2b5f72b5ec David Yang  2025-10-17  106                  };
a9dff2b5f72b5ec David Yang  2025-10-17  107              };
a9dff2b5f72b5ec David Yang  2025-10-17  108  
a9dff2b5f72b5ec David Yang  2025-10-17  109              mdio-external {
a9dff2b5f72b5ec David Yang  2025-10-17  110                  #address-cells = <1>;
a9dff2b5f72b5ec David Yang  2025-10-17  111                  #size-cells = <0>;
a9dff2b5f72b5ec David Yang  2025-10-17  112  
a9dff2b5f72b5ec David Yang  2025-10-17  113                  phy1: phy@b {
a9dff2b5f72b5ec David Yang  2025-10-17  114                      reg = <0xb>;
a9dff2b5f72b5ec David Yang  2025-10-17  115                  };
a9dff2b5f72b5ec David Yang  2025-10-17  116              };
a9dff2b5f72b5ec David Yang  2025-10-17  117  
a9dff2b5f72b5ec David Yang  2025-10-17  118              ethernet-ports {
a9dff2b5f72b5ec David Yang  2025-10-17  119                  #address-cells = <1>;
a9dff2b5f72b5ec David Yang  2025-10-17  120                  #size-cells = <0>;
a9dff2b5f72b5ec David Yang  2025-10-17  121  
a9dff2b5f72b5ec David Yang  2025-10-17  122                  ethernet-port@0 {
a9dff2b5f72b5ec David Yang  2025-10-17  123                      reg = <0>;
a9dff2b5f72b5ec David Yang  2025-10-17  124                      label = "lan1";
a9dff2b5f72b5ec David Yang  2025-10-17  125                      phy-mode = "internal";
a9dff2b5f72b5ec David Yang  2025-10-17  126                      phy-handle = <&sw_phy0>;
5f28f63c5d1984f David Yang  2026-08-31  127  
5f28f63c5d1984f David Yang  2026-08-31  128                      leds {
5f28f63c5d1984f David Yang  2026-08-31  129                          #address-cells = <1>;
5f28f63c5d1984f David Yang  2026-08-31  130                          #size-cells = <0>;
5f28f63c5d1984f David Yang  2026-08-31  131  
5f28f63c5d1984f David Yang  2026-08-31  132                          led@0 {
5f28f63c5d1984f David Yang  2026-08-31  133                              reg = <0>;
5f28f63c5d1984f David Yang  2026-08-31  134                              color = <LED_COLOR_ID_WHITE>;
5f28f63c5d1984f David Yang  2026-08-31  135                              function = LED_FUNCTION_LAN;
5f28f63c5d1984f David Yang  2026-08-31  136                              default-state = "keep";
5f28f63c5d1984f David Yang  2026-08-31  137                          };
5f28f63c5d1984f David Yang  2026-08-31  138  
5f28f63c5d1984f David Yang  2026-08-31  139                          led@1 {
5f28f63c5d1984f David Yang  2026-08-31  140                              reg = <1>;
5f28f63c5d1984f David Yang  2026-08-31  141                              color = <LED_COLOR_ID_AMBER>;
5f28f63c5d1984f David Yang  2026-08-31  142                              function = LED_FUNCTION_LAN;
5f28f63c5d1984f David Yang  2026-08-31  143                              default-state = "keep";
5f28f63c5d1984f David Yang  2026-08-31  144                          };
5f28f63c5d1984f David Yang  2026-08-31  145                      };
a9dff2b5f72b5ec David Yang  2025-10-17  146                  };
a9dff2b5f72b5ec David Yang  2025-10-17  147  
a9dff2b5f72b5ec David Yang  2025-10-17  148                  ethernet-port@1 {
a9dff2b5f72b5ec David Yang  2025-10-17  149                      reg = <1>;
a9dff2b5f72b5ec David Yang  2025-10-17  150                      label = "lan2";
a9dff2b5f72b5ec David Yang  2025-10-17  151                      phy-mode = "internal";
a9dff2b5f72b5ec David Yang  2025-10-17  152                      phy-handle = <&sw_phy1>;
a9dff2b5f72b5ec David Yang  2025-10-17  153                  };
a9dff2b5f72b5ec David Yang  2025-10-17  154  
a9dff2b5f72b5ec David Yang  2025-10-17  155                  ethernet-port@2 {
a9dff2b5f72b5ec David Yang  2025-10-17  156                      reg = <2>;
a9dff2b5f72b5ec David Yang  2025-10-17  157                      label = "lan3";
a9dff2b5f72b5ec David Yang  2025-10-17  158                      phy-mode = "internal";
a9dff2b5f72b5ec David Yang  2025-10-17  159                      phy-handle = <&sw_phy2>;
a9dff2b5f72b5ec David Yang  2025-10-17  160                  };
a9dff2b5f72b5ec David Yang  2025-10-17  161  
a9dff2b5f72b5ec David Yang  2025-10-17  162                  ethernet-port@3 {
a9dff2b5f72b5ec David Yang  2025-10-17  163                      reg = <3>;
a9dff2b5f72b5ec David Yang  2025-10-17  164                      label = "lan4";
a9dff2b5f72b5ec David Yang  2025-10-17  165                      phy-mode = "internal";
a9dff2b5f72b5ec David Yang  2025-10-17  166                      phy-handle = <&sw_phy3>;
a9dff2b5f72b5ec David Yang  2025-10-17  167                  };
a9dff2b5f72b5ec David Yang  2025-10-17  168  
a9dff2b5f72b5ec David Yang  2025-10-17  169                  ethernet-port@4 {
a9dff2b5f72b5ec David Yang  2025-10-17  170                      reg = <4>;
a9dff2b5f72b5ec David Yang  2025-10-17  171                      label = "lan5";
a9dff2b5f72b5ec David Yang  2025-10-17  172                      phy-mode = "internal";
a9dff2b5f72b5ec David Yang  2025-10-17  173                      phy-handle = <&sw_phy4>;
a9dff2b5f72b5ec David Yang  2025-10-17  174                  };
a9dff2b5f72b5ec David Yang  2025-10-17  175  
a9dff2b5f72b5ec David Yang  2025-10-17  176                  /* CPU port */
a9dff2b5f72b5ec David Yang  2025-10-17  177                  ethernet-port@8 {
a9dff2b5f72b5ec David Yang  2025-10-17  178                      reg = <8>;
a9dff2b5f72b5ec David Yang  2025-10-17  179                      phy-mode = "2500base-x";
a9dff2b5f72b5ec David Yang  2025-10-17  180                      ethernet = <&eth0>;
a9dff2b5f72b5ec David Yang  2025-10-17  181  
a9dff2b5f72b5ec David Yang  2025-10-17  182                      fixed-link {
a9dff2b5f72b5ec David Yang  2025-10-17  183                          speed = <2500>;
a9dff2b5f72b5ec David Yang  2025-10-17  184                          full-duplex;
a9dff2b5f72b5ec David Yang  2025-10-17  185                      };
a9dff2b5f72b5ec David Yang  2025-10-17  186                  };
a9dff2b5f72b5ec David Yang  2025-10-17  187  
a9dff2b5f72b5ec David Yang  2025-10-17  188                  /* if external phy is connected to a MAC */
a9dff2b5f72b5ec David Yang  2025-10-17  189                  ethernet-port@9 {
a9dff2b5f72b5ec David Yang  2025-10-17  190                      reg = <9>;
a9dff2b5f72b5ec David Yang  2025-10-17  191                      label = "wan";
a9dff2b5f72b5ec David Yang  2025-10-17  192                      phy-mode = "rgmii-id";
a9dff2b5f72b5ec David Yang  2025-10-17  193                      phy-handle = <&phy1>;
a9dff2b5f72b5ec David Yang  2025-10-17  194                  };
a9dff2b5f72b5ec David Yang  2025-10-17  195              };
a9dff2b5f72b5ec David Yang  2025-10-17  196          };
a9dff2b5f72b5ec David Yang  2025-10-17  197      };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  198  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  199    - |
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  200      mdio {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  201          #address-cells = <1>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  202          #size-cells = <0>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  203  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  204          switch@1d {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  205              compatible = "motorcomm,yt9224";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  206              /* default 0x1d, alternate 0x0 */
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  207              reg = <0x1d>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  208  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  209              mdio {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  210                  #address-cells = <1>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  211                  #size-cells = <0>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  212  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  213                  sw_phy4: phy@4 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  214                      reg = <0x4>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  215                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  216  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  217                  sw_phy5: phy@5 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  218                      reg = <0x5>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  219                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  220  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  221                  sw_phy6: phy@6 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  222                      reg = <0x6>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  223                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  224  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  225                  sw_phy7: phy@7 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  226                      reg = <0x7>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  227                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  228              };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  229  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  230              ethernet-ports {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  231                  #address-cells = <1>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  232                  #size-cells = <0>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  233  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  234                  /* SerDes port 0 */
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  235                  ethernet-port@0 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  236                      reg = <0>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  237                      label = "wan";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  238                      phy-mode = "2500base-x";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  239  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  240                      fixed-link {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  241                          speed = <2500>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  242                          full-duplex;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  243                      };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  244                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  245  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  246                  /* Internal PHY ports 4-7 */
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  247                  ethernet-port@4 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  248                      reg = <4>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  249                      label = "lan1";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  250                      phy-mode = "internal";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  251                      phy-handle = <&sw_phy4>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  252                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  253  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  254                  ethernet-port@5 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  255                      reg = <5>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  256                      label = "lan2";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  257                      phy-mode = "internal";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  258                      phy-handle = <&sw_phy5>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  259                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  260  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  261                  ethernet-port@6 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  262                      reg = <6>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  263                      label = "lan3";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  264                      phy-mode = "internal";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  265                      phy-handle = <&sw_phy6>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  266                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  267  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  268                  ethernet-port@7 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  269                      reg = <7>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  270                      label = "lan4";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  271                      phy-mode = "internal";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  272                      phy-handle = <&sw_phy7>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  273                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  274  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  275                  /* SerDes port 8, CPU port */
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  276                  ethernet-port@8 {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  277                      reg = <8>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  278                      phy-mode = "usxgmii";
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  279                      ethernet = <&eth0>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  280  
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  281                      fixed-link {
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  282                          speed = <5000>;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  283                          full-duplex;
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  284                      };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  285                  };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  286              };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22  287          };
f2c8bf8db4f4f84 Kyle Switch 2026-12-22 @288      };

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

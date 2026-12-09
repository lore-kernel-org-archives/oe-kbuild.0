Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776995;
	b=rqXdn5IIL9L+YUHfhqJm4U0lWDk6jHPZ3QTN6mYQKFzBx40S6BxXpZufLR+B0UK6w8HQ
	 4rfjMuzd789tYi+Urc81n20OCXjxAuoxZBefASC9ria7LGPmwBdNfXmh6T3Nmg1s95fnH
	 P44CTXCJkct05HDPDaVLq5HEztF8858gJT9XS6vaeL7+jLg9IOISjVrcIKEQJ6A9F24Ma
	 YhDGj/Zf0MC0+Q3XsgsXSlfq5GN4glIOkK3EbX3b7mO2PiYHMJO/V1s0I0hPHiYZmPT9B
	 4kWgnO4wFr5NnbaUsx/OHGlRU4oDQlBoTJYuqz2pi51tiVYoz/WiCiYI/0+57ISzoGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zH+oRoWeE37gvzUff4mZvgtm9MGsmLn+1SQTH/QDH9k=;
	b=uvNLuaQJNjYfPxJ2xyNvdPC9bUYpzSQtPQL/OCmpZXnmE4hvD1pHiMdNaoOztDFToaRo
	 aI4MNdkacBMFgazSYGGts7mMuSBxSiFeWapyiw1BvqRnz6O4gFj8esidvHlB7D7tjgBg2
	 ZlVA5JXaA9b88bp4ChhtNEQ24cv07Mp8jvLKRzi1TAZRWPTw+KHvKcROrjNT7vch3b0ag
	 g8RoV58743RO+P+fNoKynQGfSLrL2t8eYKAXHqxix5uhfcJr+K2Ana4Mwlom8QZ3NebeO
	 /4enuKiy0gL5GE4zuE7JmDi7kRizYjas54Ode9f85RsDdtu/rr8CZuYfMEYQYRK989A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qrea06+L;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A79D606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 00:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A79D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qrea06+L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796776997; x=1828312997;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=zH+oRoWeE37gvzUff4mZvgtm9MGsmLn+1SQTH/QDH9k=;
  b=Qrea06+LHh8vG4CLyQtReDvVdLQOBaq4lkcjOHspYp71S/2XihLnGDJe
   aqqQWaPTdfpRuBu3PHtKS3n2ixJIwOgneWwddNke0mw/GOzStkzZvBDiB
   jgz2J7Z6m3r89ytTg+9s9ejJ9WUh2aDr0ikycg+Nt4kwgLfXVqqgKFDY5
   MeqUe6ewgGo+sao+XAbhs/0i7xgzEbaBRi/RuGFlxmtjPp23ukH86fgbM
   Lh+XbID8JbcjpMryCEL39eiE4ZCGR9ZRBIsGLEXsAzDX1mOqnwSL8yRvd
   K6RZMuEvT6K54K2iS7YpvGpFutWdsfU/CxTjeTyY0NdlDTf5iqXg6VV5p
   A==;
X-CSE-ConnectionGUID: RJgaljvHRaaPV2ZfR3wNXw==
X-CSE-MsgGUID: FqUgLcaIQ/etSVdHiIIsZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5589760"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5589760"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:43:16 -0800
X-CSE-ConnectionGUID: vSEqQvj/TFael8liiM8Ilw==
X-CSE-MsgGUID: Lu1qIJbSTWK8BmgqvhQgCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16867163"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 08 Dec 2026 16:43:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb5m2-000000000tb-3fHe;
	Wed, 09 Dec 2026 00:43:10 +0000
Date: Wed, 09 Dec 2026 01:42:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 kernel/time/aux_clock_test.c:113:(.text+0xf4): dangerous relocation:
 unsupported relocation
Message-ID: <20261209013542.QGLSMnw6-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh (Schneider Electric)" <thomas.weissschuh@linutro=
nix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/auxclock-nanosleep
head:   589895d109b49cfdbab51f7b43557859bb5ba0d0
commit: 933dd3b92d5ba040a0a1efbea9ce72ce8bb0453b [15/39] timekeeping: Add a=
 test for auxiliary to monotonic clock conversions
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: arm-randconfig-2001-20261208 (https://download.01.org/0day-ci/archi=
ve/20261209/20261209013542.QGLSMnw6-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209013542.QGLSMnw6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209013542.QGLSMnw6-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: kernel/time/aux_clock_test.o: in function `setup_a=
ux_mono_conv':
   kernel/time/aux_clock_test.c:113:(.text+0xf4): undefined reference to `t=
k_aux_capture_mono_conv'
   arm-linux-gnueabi-ld: (tk_aux_capture_mono_conv): Unknown destination ty=
pe (ARM/Thumb) in kernel/time/aux_clock_test.o
>> kernel/time/aux_clock_test.c:113:(.text+0xf4): dangerous relocation: uns=
upported relocation
   arm-linux-gnueabi-ld: kernel/time/aux_clock_test.o: in function `mono_co=
nv':
   kernel/time/aux_clock_test.c:159:(.text+0x24e): undefined reference to `=
ktime_mono_to_aux'
   arm-linux-gnueabi-ld: (ktime_mono_to_aux): Unknown destination type (ARM=
/Thumb) in kernel/time/aux_clock_test.o
   kernel/time/aux_clock_test.c:159:(.text+0x24e): dangerous relocation: un=
supported relocation
>> arm-linux-gnueabi-ld: kernel/time/aux_clock_test.c:165:(.text+0x2ba): un=
defined reference to `ktime_aux_to_mono'
   arm-linux-gnueabi-ld: (ktime_aux_to_mono): Unknown destination type (ARM=
/Thumb) in kernel/time/aux_clock_test.o
   kernel/time/aux_clock_test.c:165:(.text+0x2ba): dangerous relocation: un=
supported relocation


vim +113 kernel/time/aux_clock_test.c

933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  104)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  105) =
static void setup_aux_mono_conv(struct tk_aux_mono_conv *conv, s8 speed_dif=
ference_percentage,
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  106) =
				ktime_t mono_base, ktime_t aux_base)
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  107) {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  108) =
	u32 mono_mult, aux_mult, shift;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  109)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  110) =
	clocks_calc_mult_shift(&mono_mult, &shift, 1, 1, 200);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  111) =
	aux_mult =3D div_u64((u64)mono_mult * (100 + speed_difference_percentage),=
 100);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  112)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07 @113) =
	tk_aux_capture_mono_conv(conv, mono_base, mono_mult, aux_base, aux_mult);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  114) }
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  115)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  116) =
#define AUX_MONO_CONV_EXPECT_CLOSE(_test, _actual, _expected)			\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  117) =
({										\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  118) =
	ktime_t actual, expected, lower_bound, upper_bound, error;		\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  119) =
										\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  120) =
	actual =3D (_actual);							\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  121) =
	expected =3D (_expected);							\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  122) =
	error =3D tk_aux_mono_conv_error(expected);				\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  123) =
	lower_bound =3D expected - error - 1;					\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  124) =
	upper_bound =3D expected + error;						\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  125) =
										\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  126) =
	KUNIT_EXPECT_TRUE_MSG((_test),						\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  127) =
			      actual >=3D lower_bound && actual <=3D upper_bound,	\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  128) =
			      "where\n"						\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  129) =
				"\tlower_bound =3D %lld\n"			\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  130) =
				"\tactual      =3D %lld\n"			\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  131) =
				"\tupper_bound =3D %lld",				\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  132) =
				lower_bound, actual, upper_bound);		\
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  133) =
})
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  134)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  135) =
static void mono_conv(struct kunit *test)
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  136) {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  137) =
	const struct mono_conv_test_case *params =3D test->param_value;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  138) =
	struct tk_aux_mono_conv conv =3D {};
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  139)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  140) =
	setup_aux_mono_conv(&conv, params->speed_difference_percentage,
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  141) =
			    params->mono_base, params->aux_base);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  142)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  143) =
	for (size_t i =3D 0; i < ARRAY_SIZE(params->timestamps); i++) {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  144) =
		ktime_t mono, aux, expected_mono, expected_aux, converted_mono, converted=
_aux;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  145)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  146) =
		mono =3D params->timestamps[i].mono;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  147) =
		aux =3D params->timestamps[i].aux;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  148) =
		kunit_info(test, "timestamp mono=3D%lld aux=3D%lld\n", mono, aux);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  149)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  150) =
		/* Sanity check against explicit divisions. */
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  151) =
		expected_aux =3D mono - conv.mono_base;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  152) =
		expected_aux *=3D 100 + params->speed_difference_percentage;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  153) =
		expected_aux =3D div_s64(expected_aux, 100);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  154) =
		expected_aux +=3D conv.aux_base;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  155)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  156) =
		KUNIT_ASSERT_EQ(test, aux, expected_aux);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  157)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  158) =
		if (abs(mono - conv.mono_base) <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS) {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  159) =
			converted_aux =3D ktime_mono_to_aux(&conv, mono);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  160) =
			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_aux, aux);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  161) =
		} else {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  162) =
			/* Larger values are illegal to pass. */
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  163) =
		}
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  164)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07 @165) =
		converted_mono =3D ktime_aux_to_mono(&conv, aux);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  166) =
		if (abs(aux - conv.aux_base) <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS) {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  167) =
			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, mono);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  168) =
		} else {
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  169) =
			/* Large values are clamped. */
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  170) =
			expected_mono =3D TK_AUX_MONO_CONV_MAX_DELTA_NS;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  171) =
			expected_mono *=3D 100;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  172) =
			expected_mono =3D div_s64(expected_mono,
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  173) =
						100 + params->speed_difference_percentage);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  174) =
			expected_mono +=3D conv.mono_base;
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  175)=
=20
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  176) =
			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, expected_mono);
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  177) =
		}
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  178) =
	}
933dd3b92d5ba0 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  179)=
=20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772073;
	b=49scChaUypwHqidb1FbJBCcnqvfg0JAEAw9AqG8iDOP8BwB/woy2re5u9EE7NNTNKwNp
	 iUM2ch6n4ern9E6MUhWS5o0szUT2uxITkbspEuhFWhNLRL1ieoR5TDyOW7dhMapRxH1Ll
	 LAgbMzrJO6LSl64Am3LuOWj7v8pTJsaFiXBhlT9UGQnMTiDK/8wIUPOVItjz6twtyCL4L
	 5ajHob+MN8FAUWKTk/NSeK42MRuIeqKLKEhJG743G03iT0DNqpl1upsH7PEqBxZT6CIpk
	 Zshdb3UZRRgaL9FSxQIDHImsEiSgoBYYdcpzZtC9MboEBMQyTUCDS+NboGaoODYzWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C29Jes4WIYQjxdMgWgF1qHpelYxg5Md20Xd8Va8h7QE=;
	b=zdtwbNH+E1ekWaeKfpT9br1C6ZQAdJjxW8+FwoezcOyreVg2nq7ycyzaWz3RCwLDsJHW
	 s6rgPlTR+lJejpiq6B08mwi3xLzZZJS/6yLNDeTI2LsPl9Mt9w+aBqAnbJVAqzU8p0mzX
	 wvLayq7s4N4kCkswixo1eRNTHTHoUIXEBeYy4H3hkb0iQhWVdigiG1IMg9umAV4ME5jfW
	 8xiToLMy/2NG2xDqr2GHQbgT+vsRk26rqX3ObHiwdJNZK/dxOsFl+JNwuYyDv2zabzgNu
	 RcPDm4u/CQsXLaCLrCLuFBsdcxtW2wZQX5R5t+TmyOo6e+E0KH6lkTBcYxCEkTPZxqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huAa4hpz;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757B4606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 23:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huAa4hpz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772075; x=1828308075;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=jNOzQ+VFtMlCGTj/qvIKt2vss8dBsOiJugcr1ta6GPE=;
  b=huAa4hpzVQje6qbTF55RDEYdAye/Ww4AVyvJ+Rqh9MNAhIFQyBUXBDfi
   DjK+o2yHaRcSBGE5sH7msqAbKoFES6Xc9RPCEKf1h0hOB23AWl6ZU3Nua
   bRFMODneMeM4uHpVECV6OVt+Ng531nrvuuunSC1t5VvhqU9Da+b/YlDg0
   87/60jFGHYnYe6858yIYm6Nnr6lYFpkHFmk+WvaQ1YZs9/KxJ3gp8FAoF
   9QZHmliTWrJE2FWPsrgxVX9IrT+GdgT67t7QwR2Le5INYQvjH5rGuH1sr
   tlDwJkcga7c7ki0Y6BGAWh91k/95JLU1nC5MCIwJNbunaYSEJO8hkrjOy
   w==;
X-CSE-ConnectionGUID: gSbrQPRRSl6/gNB/ImztYA==
X-CSE-MsgGUID: pXeGq6GESCac66nMXerh2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="486471"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="486471"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:21:12 -0800
X-CSE-ConnectionGUID: Cdlg+bnAQ8uxlQ3fcwkUWA==
X-CSE-MsgGUID: Xsc/gGelSbWXuLQUkEOcSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17085784"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 15:21:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb4Ud-000000000qP-1Ltc;
	Tue, 08 Dec 2026 23:21:07 +0000
Date: Wed, 09 Dec 2026 00:20:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 kernel/time/aux_clock_test.c:113:undefined reference to
 `tk_aux_capture_mono_conv'
Message-ID: <20261209001442.Pc5I3Wtv-lkp@intel.com>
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
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: nios2-randconfig-2200-20261208 (https://download.01.org/0day-ci/arc=
hive/20261209/20261209001442.Pc5I3Wtv-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209001442.Pc5I3Wtv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209001442.Pc5I3Wtv-lkp@intel.com/

All errors (new ones prefixed by >>):

   nios2-linux-ld: kernel/time/aux_clock_test.o: in function `mono_conv':
>> kernel/time/aux_clock_test.c:113:(.text+0x250): undefined reference to `=
tk_aux_capture_mono_conv'
>> kernel/time/aux_clock_test.c:113:(.text+0x250): relocation truncated to =
fit: R_NIOS2_CALL26 against `tk_aux_capture_mono_conv'
>> nios2-linux-ld: kernel/time/aux_clock_test.c:159:(.text+0x3f0): undefine=
d reference to `ktime_mono_to_aux'
>> kernel/time/aux_clock_test.c:159:(.text+0x3f0): relocation truncated to =
fit: R_NIOS2_CALL26 against `ktime_mono_to_aux'
>> nios2-linux-ld: kernel/time/aux_clock_test.c:165:(.text+0x5a0): undefine=
d reference to `ktime_aux_to_mono'
>> kernel/time/aux_clock_test.c:165:(.text+0x5a0): relocation truncated to =
fit: R_NIOS2_CALL26 against `ktime_aux_to_mono'


vim +113 kernel/time/aux_clock_test.c

933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  104)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  105)=
 static void setup_aux_mono_conv(struct tk_aux_mono_conv *conv, s8 speed_di=
fference_percentage,
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  106)=
 				ktime_t mono_base, ktime_t aux_base)
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  107)=
 {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  108)=
 	u32 mono_mult, aux_mult, shift;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  109)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  110)=
 	clocks_calc_mult_shift(&mono_mult, &shift, 1, 1, 200);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  111)=
 	aux_mult =3D div_u64((u64)mono_mult * (100 + speed_difference_percentage)=
, 100);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  112)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07 @113)=
 	tk_aux_capture_mono_conv(conv, mono_base, mono_mult, aux_base, aux_mult);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  114)=
 }
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  115)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  116)=
 #define AUX_MONO_CONV_EXPECT_CLOSE(_test, _actual, _expected)			\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  117)=
 ({										\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  118)=
 	ktime_t actual, expected, lower_bound, upper_bound, error;		\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  119)=
 										\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  120)=
 	actual =3D (_actual);							\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  121)=
 	expected =3D (_expected);							\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  122)=
 	error =3D tk_aux_mono_conv_error(expected);				\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  123)=
 	lower_bound =3D expected - error - 1;					\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  124)=
 	upper_bound =3D expected + error;						\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  125)=
 										\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  126)=
 	KUNIT_EXPECT_TRUE_MSG((_test),						\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  127)=
 			      actual >=3D lower_bound && actual <=3D upper_bound,	\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  128)=
 			      "where\n"						\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  129)=
 				"\tlower_bound =3D %lld\n"			\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  130)=
 				"\tactual      =3D %lld\n"			\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  131)=
 				"\tupper_bound =3D %lld",				\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  132)=
 				lower_bound, actual, upper_bound);		\
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  133)=
 })
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  134)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  135)=
 static void mono_conv(struct kunit *test)
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  136)=
 {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  137)=
 	const struct mono_conv_test_case *params =3D test->param_value;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  138)=
 	struct tk_aux_mono_conv conv =3D {};
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  139)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  140)=
 	setup_aux_mono_conv(&conv, params->speed_difference_percentage,
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  141)=
 			    params->mono_base, params->aux_base);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  142)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  143)=
 	for (size_t i =3D 0; i < ARRAY_SIZE(params->timestamps); i++) {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  144)=
 		ktime_t mono, aux, expected_mono, expected_aux, converted_mono, converte=
d_aux;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  145)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  146)=
 		mono =3D params->timestamps[i].mono;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  147)=
 		aux =3D params->timestamps[i].aux;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  148)=
 		kunit_info(test, "timestamp mono=3D%lld aux=3D%lld\n", mono, aux);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  149)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  150)=
 		/* Sanity check against explicit divisions. */
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  151)=
 		expected_aux =3D mono - conv.mono_base;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  152)=
 		expected_aux *=3D 100 + params->speed_difference_percentage;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  153)=
 		expected_aux =3D div_s64(expected_aux, 100);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  154)=
 		expected_aux +=3D conv.aux_base;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  155)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  156)=
 		KUNIT_ASSERT_EQ(test, aux, expected_aux);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  157)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  158)=
 		if (abs(mono - conv.mono_base) <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS) {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07 @159)=
 			converted_aux =3D ktime_mono_to_aux(&conv, mono);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  160)=
 			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_aux, aux);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  161)=
 		} else {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  162)=
 			/* Larger values are illegal to pass. */
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  163)=
 		}
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  164)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07 @165)=
 		converted_mono =3D ktime_aux_to_mono(&conv, aux);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  166)=
 		if (abs(aux - conv.aux_base) <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS) {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  167)=
 			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, mono);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  168)=
 		} else {
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  169)=
 			/* Large values are clamped. */
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  170)=
 			expected_mono =3D TK_AUX_MONO_CONV_MAX_DELTA_NS;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  171)=
 			expected_mono *=3D 100;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  172)=
 			expected_mono =3D div_s64(expected_mono,
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  173)=
 						100 + params->speed_difference_percentage);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  174)=
 			expected_mono +=3D conv.mono_base;
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  175)=
=20
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  176)=
 			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, expected_mono);
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  177)=
 		}
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  178)=
 	}
933dd3b92d5ba04 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-08-07  179)=
=20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475249;
	b=dSrntI8NoFRLf3ZeXa8szRjPgxGkxxPsiGOXKRkbHojdsTswiP5lyzGQ/CvFtty3wAmW
	 dIS9kSh94AqpGzkNM3f1jYnj3zlj6TlVAuVjLJvcFDpDCP1aEH8FyXo3+eteZgJqNqvop
	 zqosD8qoBYRq8L8LmKdU7YEGOHJ7Lm9EuB2cXbR6s7LnQbDHDbpD/pnAAGkUVhhHeX0xB
	 axuidYXYa6VF3qSXPvaj7H4Pal0UWa5kaTqjCznaIqwXkp8fE/51g90GNeAM2Shl07/Kw
	 sEzyM4nh/kOcQ4cxotItaXNMlmL5uyIQtBqDV/+D7SY9MkkwTfc2pD5jBlhvTGUFw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475249;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SpRcpDHAwEZ1S+Cuy4va3xVN5kJWxKFpa4QCPM4BapI=;
	b=MQRn+yP+HPIzuiYEScpluPGG8lWJ3ugqbkZfvKr3h91skro29tZH6dUxgZwGoNYJkeJz
	 eciut+g5JOjYNz8F07+ppXz/LHYNJOhiRqnElq+vg5C/1Ks9R5OPXW9784vzeZpkb6KHN
	 iZq6ak2/dBtILVIGIfEkQmiuBc2LS45Hz/6Ci0jUNTRgf8az9MgYCHThDfpbIo78PcENG
	 wonsBKG5gQU3o/YAQfac5EBMOCbSgXPFDcEVtHN5hG/YX0qh97Q3qTI34QqhOect61Say
	 dTHfbXSYBfliFERJ7Z194ThPIct0NcgVzsAB0mWGLw7VmdPdsX3/04EzNTA8R4yhY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HRzPb2+/";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F09606A335
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 16:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F09606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HRzPb2+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798475249; x=1830011249;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=SpRcpDHAwEZ1S+Cuy4va3xVN5kJWxKFpa4QCPM4BapI=;
  b=HRzPb2+/BLzgZTp1WdRYB7rpI/0rOyggmmcw6LgYt8f9eZVKC6ielavb
   zlJn1+aBRf51Y9xYFXjr60MwaRdj4jjYyUODDh86R94EvLg/oDx2kp6YO
   l+Yr0EqCqF3/WmC73Y0Qh8armBxw4FeTG7ByrutDKaniYWYlCQM8RCSef
   zRTvY4X+8p7jgFH2vM/52xo6gdx0m/yIhCpw0E9nX/CY03P8ovEh+dupS
   YU9FleDKMGloTWZ2GoPC8IWouw4ncSty8qSxVN5Tfr6KiZsLql6rXsqFN
   fbOhCcBzK6bd5NTN56daOuBvrE4lVRLNZSjoh9gtOpYtPj7++ffBElcA7
   A==;
X-CSE-ConnectionGUID: 1dyVr6C5Siy8D7eyvx/47A==
X-CSE-MsgGUID: 4nSRR++0RZGmECLa/7Djng==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7415470"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7415470"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 08:27:28 -0800
X-CSE-ConnectionGUID: nonUaWVaQWC1ZJVQNmJUvw==
X-CSE-MsgGUID: YgtbNw6OTdaFcXgCGoMifA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20036746"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 28 Dec 2026 08:27:27 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiDZD-000000003m7-47CT;
	Mon, 28 Dec 2026 16:27:23 +0000
Date: Mon, 28 Dec 2026 17:26:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
 kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock is
 held but lacks __must_hold(&tk_core.lock) or
 __must_hold_shared(&tk_core.lock)
Message-ID: <20261228172228.VdzzTpMf-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh" <thomas.weissschuh@linutronix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/timekeeping-tz-update
head:   988002a84c0d63512b59f5e4c7fdac60c8fe8eee
commit: 0554825219191f0690ef3cbe8bac7f6d20326c1e [3/8] time: Synchronize th=
e settimeofday() timezone update
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/ar=
chive/20261228/20261228172228.VdzzTpMf-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228172228.VdzzTpMf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lo=
ck is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_c=
ore.lock)
>> kernel/time/timekeeping.c:1943:1-20: timekeeping_warp_clock() asserts &t=
k_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_sha=
red(&tk_core.lock)
   kernel/time/timekeeping.c:763:1-20: tk_update_leap_state_all() asserts &=
tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&=
tkd->lock)
   kernel/time/timekeeping.c:842:1-20: timekeeping_restore_shadow() asserts=
 &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared=
(&tkd->lock)
   kernel/time/timekeeping.c:850:1-20: timekeeping_update_from_shadow() ass=
erts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_sh=
ared(&tkd->lock)

vim +1796 kernel/time/timekeeping.c

0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1791 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1792  static void update=
_sys_tz(const struct timezone *tz, bool warp)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1793  {
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1794  	static int firstt=
ime =3D 1;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1795 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22 @1796  	lockdep_assert_he=
ld(&tk_core.lock);
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1797 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1798  	sys_tz =3D *tz;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1799  	update_vsyscall_t=
z();
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1800  	if (firsttime) {
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1801  		firsttime =3D 0;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1802  		if (warp)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1803  			timekeeping_war=
p_clock();
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1804  	}
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1805  }
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1806 =20
8524070b7982d7 John Stultz        2007-05-08  1807  /**
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1808   * timekeeping_set=
timeofday64 - Sets the time of day.
21f7eca555ad14 pang.xunlei        2014-11-18  1809   * @ts:     pointer to =
the timespec64 variable containing the new time
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1810   * @tz:     pointe=
r to the new timezone
8524070b7982d7 John Stultz        2007-05-08  1811   *
8524070b7982d7 John Stultz        2007-05-08  1812   * Sets the time of day=
 to the new time and update NTP and notify hrtimers
8524070b7982d7 John Stultz        2007-05-08  1813   */
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1814  int timekeeping_se=
ttimeofday64(const struct timespec64 *ts, const struct timezone *tz)
8524070b7982d7 John Stultz        2007-05-08  1815  {
21f7eca555ad14 pang.xunlei        2014-11-18  1816  	struct timespec64 ts_d=
elta, xt;
8524070b7982d7 John Stultz        2007-05-08  1817 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1818  	if (!ts && !tz)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1819  		return 0;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1820 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1821  	if (ts && !timesp=
ec64_valid_settod(ts))
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1822  		return -EINVAL;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1823 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1824  	/* Verify we're w=
ithin the +-15 hrs range */
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1825  	if (tz && (tz->tz=
_minuteswest > 15*60 || tz->tz_minuteswest < -15*60))
8524070b7982d7 John Stultz        2007-05-08  1826  			return -EINVAL;
8524070b7982d7 John Stultz        2007-05-08  1827 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1828  	scoped_guard (raw_spin=
lock_irqsave, &tk_core.lock) {
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1829  		struct timekeeper *tk=
s =3D &tk_core.shadow_timekeeper;
8524070b7982d7 John Stultz        2007-05-08  1830 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1831  		if (tz)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1832  			update_sys_tz(t=
z, /* warp=3D */!ts);
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1833 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1834  		if (!ts)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1835  			break;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1836 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1837  		timekeeping_forward_n=
ow(tks);
8524070b7982d7 John Stultz        2007-05-08  1838 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1839  		xt =3D tk_xtime(tks);
4e8c11b6b3f0b6 Yu Liao            2021-12-13  1840  		ts_delta =3D timespec=
64_sub(*ts, xt);
1e75fa8be9fb61 John Stultz        2012-07-13  1841 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1842  		if (timespec64_compar=
e(&tks->wall_to_monotonic, &ts_delta) > 0) {
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1843  			timekeeping_restore_=
shadow(&tk_core);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1844  			return -EINVAL;
e1d7ba8735551e Wang YanQing       2015-06-23  1845  		}
e1d7ba8735551e Wang YanQing       2015-06-23  1846 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1847  		tk_set_wall_to_mono(t=
ks, timespec64_sub(tks->wall_to_monotonic, ts_delta));
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1848  		tk_set_xtime(tks, ts);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1849  		timekeeping_update_fr=
om_shadow(&tk_core, TK_UPDATE_ALL);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1850  	}
8524070b7982d7 John Stultz        2007-05-08  1851 =20
17a1b8826b451c Thomas Gleixner    2021-07-13  1852  	/* Signal hrtimers abo=
ut time change */
17a1b8826b451c Thomas Gleixner    2021-07-13  1853  	clock_was_set(CLOCK_SE=
T_WALL);
8524070b7982d7 John Stultz        2007-05-08  1854 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1855  	if (ts) {
2d87a0674bd60d Ondrej Mosn=C3=A1=C4=8Dek    2019-04-10  1856  		audit_tk_in=
joffset(ts_delta);
b8ac29b40183a6 Jason A. Donenfeld 2022-07-17  1857  		add_device_randomness=
(ts, sizeof(*ts));
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1858  	}
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1859 =20
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1860  	return 0;
8524070b7982d7 John Stultz        2007-05-08  1861  }
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1862 =20
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1863  int do_settimeofda=
y64(const struct timespec64 *ts)
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1864  {
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1865  	return timekeepin=
g_settimeofday64(ts, NULL);
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1866  }
21f7eca555ad14 pang.xunlei        2014-11-18  1867  EXPORT_SYMBOL(do_settim=
eofday64);
8524070b7982d7 John Stultz        2007-05-08  1868 =20
c528f7c6c208f1 John Stultz        2011-02-01  1869  /**
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1870   * __timekeeping_inject=
_offset - Adds or subtracts from the current time.
e8db3a55798d70 Thomas Gleixner    2025-06-25  1871   * @tkd:	Pointer to the=
 timekeeper to modify
6e5a91901c2dff Alex Shi           2020-11-13  1872   * @ts:		Pointer to the=
 timespec variable containing the offset
c528f7c6c208f1 John Stultz        2011-02-01  1873   *
c528f7c6c208f1 John Stultz        2011-02-01  1874   * Adds or subtracts an=
 offset value from the current time.
c528f7c6c208f1 John Stultz        2011-02-01  1875   */
e8db3a55798d70 Thomas Gleixner    2025-06-25  1876  static int __timekeepin=
g_inject_offset(struct tk_data *tkd, const struct timespec64 *ts)
c528f7c6c208f1 John Stultz        2011-02-01  1877  {
e8db3a55798d70 Thomas Gleixner    2025-06-25  1878  	struct timekeeper *tks=
 =3D &tkd->shadow_timekeeper;
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1879  	struct timespec64 tmp;
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1880 =20
1572fa03784831 Arnd Bergmann      2017-10-19  1881  	if (ts->tv_nsec < 0 ||=
 ts->tv_nsec >=3D NSEC_PER_SEC)
c528f7c6c208f1 John Stultz        2011-02-01  1882  		return -EINVAL;
c528f7c6c208f1 John Stultz        2011-02-01  1883 =20
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1884  	timekeeping_forward_no=
w(tks);
c528f7c6c208f1 John Stultz        2011-02-01  1885 =20
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1886  	if (timekeeper_is_core=
_tk(tks)) {
4e8b14526ca7fb John Stultz        2012-08-08  1887  		/* Make sure the prop=
osed value is valid */
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1888  		tmp =3D timespec64_ad=
d(tk_xtime(tks), *ts);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1889  		if (timespec64_compar=
e(&tks->wall_to_monotonic, ts) > 0 ||
7a8e61f8478639 Thomas Gleixner    2019-03-23  1890  		    !timespec64_valid=
_settod(&tmp)) {
e8db3a55798d70 Thomas Gleixner    2025-06-25  1891  			timekeeping_restore_=
shadow(tkd);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1892  			return -EINVAL;
4e8b14526ca7fb John Stultz        2012-08-08  1893  		}
1e75fa8be9fb61 John Stultz        2012-07-13  1894 =20
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1895  		tk_xtime_add(tks, ts);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1896  		tk_set_wall_to_mono(t=
ks, timespec64_sub(tks->wall_to_monotonic, *ts));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1897  	} else {
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1898  		struct tk_read_base *=
tkr_mono =3D &tks->tkr_mono;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1899  		ktime_t now, offs;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1900 =20
c1b96ba87e3caa Avi Weiss          2026-11-03  1901  		tk_update_ktime_data(=
tks);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1902  		/* Get the current ti=
me */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1903  		now =3D ktime_add_ns(=
tkr_mono->base, timekeeping_get_ns(tkr_mono));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1904  		/* Add the relative o=
ffset change */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1905  		offs =3D ktime_add(tk=
s->offs_aux, timespec64_to_ktime(*ts));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1906 =20
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1907  		/* Prevent that the r=
esulting time becomes negative */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1908  		if (ktime_add(now, of=
fs) < 0) {
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1909  			timekeeping_restore_=
shadow(tkd);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1910  			return -EINVAL;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1911  		}
762af5a2aa0ad1 Thomas Wei=C3=9Fschuh   2025-08-25  1912  		tk_update_aux_of=
fs(tks, offs);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1913  	}
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1914 =20
e8db3a55798d70 Thomas Gleixner    2025-06-25  1915  	timekeeping_update_fro=
m_shadow(tkd, TK_UPDATE_ALL);
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1916  	return 0;
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1917  }
c528f7c6c208f1 John Stultz        2011-02-01  1918 =20
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1919  /*
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1920   * Indicates if there i=
s an offset between the system clock and the hardware
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1921   * clock/persistent clo=
ck/rtc.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1922   */
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1923  int persistent_clock_is=
_local;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1924 =20
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1925  /*
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1926   * Adjust the time obta=
ined from the CMOS to be UTC time instead of
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1927   * local time.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1928   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1929   * This is ugly, but pr=
eferable to the alternatives.  Otherwise we
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1930   * would either need to=
 write a program to do it in /etc/rc (and risk
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1931   * confusion if the pro=
gram gets run more than once; it would also be
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1932   * hard to make the pro=
gram warp the clock precisely n hours)  or
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1933   * compile in the timez=
one information into the kernel.  Bad, bad....
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1934   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1935   *						- TYT, 1992-01-=
01
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1936   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1937   * The best thing to do=
 is to keep the CMOS clock in universal time (UTC)
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1938   * as real UNIX machine=
s always do it. This avoids all headaches about
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1939   * daylight saving time=
s and warping kernel clocks.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1940   */
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1941  static void timeke=
eping_warp_clock(void)
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1942  {
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22 @1943  	lockdep_assert_he=
ld(&tk_core.lock);
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1944 =20
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1945  	if (sys_tz.tz_minutesw=
est !=3D 0) {
1572fa03784831 Arnd Bergmann      2017-10-19  1946  		struct timespec64 adj=
ust;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1947 =20
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1948  		persistent_clock_is_l=
ocal =3D 1;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1949  		adjust.tv_sec =3D sys=
_tz.tz_minuteswest * 60;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1950  		adjust.tv_nsec =3D 0;
0554825219191f Thomas Wei=C3=9Fschuh   2026-12-22  1951  		__timekeeping_in=
ject_offset(&tk_core, &adjust);
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1952  	}
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1953  }
c528f7c6c208f1 John Stultz        2011-02-01  1954 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

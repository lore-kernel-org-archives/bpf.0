Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642028;
	b=rqNMldTPphoM2C9+QaINlM+cikZnNK2NbFodnVqLf/nU1sFMmBI3ZYbUtTGQLa0Lsd6g
	 1B84YhDQJaiXTqXS+psUjxI/W+1iC3t4e6vTrV2jHY+bChJajcJ4kq/dQayenRkeJ9IUK
	 9RPcWj8c/+dLs1D83wiRIDgibHHv2Jpqgtts93Ntu+R1njgscrO96HV9nFUk/DZ3HSh11
	 Fe2tg5EVbCV8nIlVgg1oMreEtqjUjGJCxDE7YQ1HvmVddKKN5aKCjANYpydngYSVlZF/N
	 2Y8L9lfiPD7YbhyDGgQWKFJPAsD1yE0qTVLiHX7kYXJ+h4QpsGJcXh7MqKMnD/Slx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642028;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=KKVh0+MP/3Ynx3FpNW1khV37SHxKPa3UUWjB+xWcQb4=;
	b=StLb9WCOf7yp1PhhQ8bkOYLDRk1ssXY1TljP2T+raWcGkZoh8ActtJIZpCfq/tggKfAy
	 VE2NUz0LDTGfFJqT4O61R35kALrWNkmoUV3zqGvypMJn1h48yhISSAK22KwCbSrz366V1
	 pMVSKvTtPGYGEtfBEoiHwtQegb49d6pfnizBOBC63Y2KDhHmIBs6/apS31v2TFpDWpw5q
	 cARon/42mGdVoS1kgzhnJQw9d9k1DVC3PwXCXr+8h/ouQSDGonNxpYscgTxcT4YtxZnHZ
	 +6jw2cwjsmweDVe26LMw1RPQJYhGAzA9EJoyiZmTXwqTpAv2rztuSp/DgRBweaBQQWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PlTkZFin;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79BD606A322;
	Mon,  7 Dec 2026 11:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PlTkZFin
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KKVh0+MP/3Ynx3FpNW1khV37SHxKPa3UUWjB+xWcQb4=;
	b=PlTkZFin4wrGjqFFDC2343tUPrZrXnoF/r9rUaspk+Ed0Fzt3vo150rPLqqRWpyvXPIQpUG/z
	MViQptHh146bA0XdLtCvR3Enw7N+W7H3QNuI5b6V8BxKb6PFD2pIG+v/NTuueqLJgvbflhq7FGP
	qPy5BaEuyI/TJARFvcwEsC8=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jjfbH0Hlbz12LDK;
	Mon,  7 Dec 2026 19:12:59 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 29A3B40561;
	Mon,  7 Dec 2026 19:13:40 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:38 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 0/8] lockdown: fix the securityfs interface and add tests
Date: Mon, 7 Dec 2026 19:44:25 +0800
Message-ID: <20261207114433.2340643-1-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100010.china.huawei.com (7.152.184.41)

The lockdown LSM provides /sys/kernel/security/lockdown, but the file is
neither documented nor covered by a selftest.  While reviewing the
interface, we also found a Kconfig bug and a few accumulated cleanups.

The series is organized as follows:

  - patches 1-2 are small cleanups in lockdown_write(): stop scanning
    after the matching level, and drop an update to a length variable
    that is not used afterwards.
  - patch 3 makes the LSM select SECURITYFS.  Without it, a kernel built
    with CONFIG_SECURITYFS=n logs "failed LSM lockdown core initcall
with
    errno -19" and does not create the file that the
    LOCK_DOWN_KERNEL_FORCE_NONE help text points users at.
  - patch 4 removes LSM_AUDIT_DATA_LOCKDOWN and its formatting code,
    which became dead when the SELinux lockdown implementation was
    removed by commit f5d0e5e9d72d.
  - patch 5 drops an unused include and moves lockdown_reasons[] next to
    its only user.
  - patch 6 replaces sprintf() with scnprintf() and sizes the status
    buffer for the string it holds, whose length is the same whichever
    level is active: all level labels with their trailing spaces, the
    brackets around the active one, and the terminating NUL.  It reads
    the current level once before composing the string, so that a
    concurrent write cannot make more than one level match and overflow
    the buffer.
  - patch 7 documents the ABI and adds the new file to the LOCKDOWN
    SECURITY MODULE entry in MAINTAINERS.
  - patch 8 adds a kselftest for the interface: it validates the exact
    status format, rejects unknown levels and the current or a lower
    level, and checks an upgrade to the next level.  The irreversible
    upgrade test is opt-in; the other tests run by default.

Patches 3 and 6 are the only functional changes; the rest are cleanups,
documentation, or test coverage.

Changes since v4:

  - Patch 3 carries the Fixes tag for commit 000d388ed3bb ("security:
    Add a static lockdown policy LSM").
  - Patch 6 snapshots kernel_locked_down once with READ_ONCE() before
    the
    loop, so that a concurrent write between two iterations cannot
    bracket two levels and truncate the exactly sized status buffer.
    The Tested-by tag from v4 is dropped because the code changed.
  - Patch 7 moves the "when the lockdown LSM is active" qualifier to the
    front of the sentence, so that it covers the "lockdown=" boot
    parameter as well as the build-time options.
  - Patch 8 was reworked following the v4 review: the read format check
    moved into the fixture setup, using an enum and a table of the exact
    status strings, and the standalone read_format test was dropped; the
    unprivileged open() test was dropped because it checks the file mode
    and capabilities rather than the file operations; and read_file() no
    longer assigns an errno when the buffer is too small or the file is
    empty, matching the previous read_sysfs_lsms() behavior.  Following
    Sashiko's review, the root and writability checks moved into the
    fixture setup, only the irreversible upgrade test is gated behind
    LOCKDOWN_TEST_UPGRADE=1 (comparing the variable against "1"), and a
    status read failure skips instead of failing the test.  In the
    common selftest code, only read_sysfs_lsms() is converted to the new
    read_file() helper; read_proc_attr() is left alone.

Testing:

  - The selftests build with "make LDFLAGS=--static".
  - Booted on arm64 under QEMU with the lsm selftest config fragment:
    lockdown_test passes 4/4 with LOCKDOWN_TEST_UPGRADE=1, passes 2 and
    skips 2 by default (the upgrade test and no_downgrade at the none
    level), and skips 4/4 as an unprivileged user.  The other LSM tests
    still pass: lsm_list_modules_test 5/5, lsm_get_self_attr_test 6/6
    and lsm_set_self_attr_test 4/4.
  - checkpatch.pl --strict reports no errors.  The remaining P8 warning
    and check are the extern-prototype style check and the new-file
    MAINTAINERS prompt.

The upgrade test irreversibly raises the lockdown level, so it only runs
when LOCKDOWN_TEST_UPGRADE=1 is set; the other tests run by default.
Use
"make -C tools/testing/selftests/lsm run_lockdown_test" to run all of
them, preferably on a disposable test system.  The shared selftests/lsm
config fragment enables CONFIG_SECURITY_LOCKDOWN_LSM and its EARLY
variant, so the lockdown LSM is ordered in even when another selftest
fragment pins CONFIG_LSM, and the test has something to exercise.  Note
that the LSM selects MODULE_SIG when modules are enabled, so merging the
fragment also turns on module signing.

Cai Xinchen (7):
  lockdown: Add break in lockdown_write
  lockdown: select SECURITYFS
  lsm: remove unused lockdown audit data
  lockdown: drop an unused include and move lockdown_reasons
  lockdown: bound the status string with scnprintf
  Documentation/ABI: document the lockdown securityfs file
  selftests/lsm: add lockdown securityfs test

Kalevi Kolttonen (1):
  lockdown: remove useless decrement operation

 Documentation/ABI/testing/securityfs-lockdown |  47 ++++
 MAINTAINERS                                   |   1 +
 include/linux/lsm_audit.h                     |   2 -
 include/linux/security.h                      |   2 -
 security/lockdown/Kconfig                     |   1 +
 security/lockdown/lockdown.c                  |  76 ++++++-
 security/lsm_audit.c                          |   4 -
 security/security.c                           |  40 ----
 tools/testing/selftests/lsm/Makefile          |   8 +-
 tools/testing/selftests/lsm/common.c          |  45 +++-
 tools/testing/selftests/lsm/common.h          |   2 +
 tools/testing/selftests/lsm/config            |   2 +
 tools/testing/selftests/lsm/lockdown_test.c   | 202 ++++++++++++++++++
 13 files changed, 365 insertions(+), 67 deletions(-)
 create mode 100644 Documentation/ABI/testing/securityfs-lockdown
 create mode 100644 tools/testing/selftests/lsm/lockdown_test.c

-- 
2.18.0.huawei.25


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025491;
	b=hXwJ/P+4cxAC4rbI/0JD/RUhXXn2J27pf/RHe/ehLofd2eN7rlt7LFW9tSxE1H0FUNMf
	 Al50NiqLyfJ3VbdFQhWgLdEMYQGXIYwjOjqZjnHZTDUy8Q5MGeABd2g6hkHS7KMeCuJD+
	 SdK4z1roc/5vCMIeWqH3rc64jZHJFje4BhlWSnMCnh6rnwGHJC6U+F6GhJYi4Vmtc9/13
	 GFi1GKCDkXSN5U0Q9zfzeZMPPmVGuYKNB1rWqFSb4dqVficB9Zq0kdqyRwyU/DdoUuLcz
	 K5z6CLcL8+Fuqd+orETHZuelyM3P7EsLDmC2hW4uL/Lo0Iyqt37fKNIwWM4OtGnqq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025491;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=mfYn0Kw/rSqL4n7MSc5Nl6cMP/kRGd0EAVmN0sbZaVg=;
	b=Z6s545at2SOhPWu82ivPDEfWRhrx1HDTwlDYnxAR21MEj1pqIbDXr6T59Q1fEWFq3s74
	 JdwZocRzRH2XPwLb4evwWFlipIlIydvL0QB0+BaukkyNgggFKsxop4y/g7KBoD4fzPFoy
	 Ip8v7czH/zmXrSM8qNuIRU3rm9v9O1nJePBOUApmp8o8QM+0LqZm03tG2MGpWyFK8nJw8
	 AfxAvkMfScW6BD6coFAoX/85/aWK1YfUOy6iyT9ZtGLBNWE8HP5LzLQc62h+ikJaz7/6P
	 ttMwv098Hd1j/CCTgOwLywOABVTxp7zj90S8/4o8QK/+uW24OgR3cr2wR5OxFE3u6wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hJUQc0r+;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C4E606A68E;
	Mon, 30 Nov 2026 07:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C4E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hJUQc0r+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mfYn0Kw/rSqL4n7MSc5Nl6cMP/kRGd0EAVmN0sbZaVg=;
	b=hJUQc0r+tDc6GWgMUZARHmDm++JEdxG35f24oH106xn7H8NjRaBFcyY3ew6UZQ8CMUUIDtmO5
	18knO36ACcmRjOCVaAMAMOyDK6+ZyfLhz3YXCF78zj2g97p2dk7OGc/XJI1CYAcAkBQqd0rPUva
	bMDAEfLRr2Jl1O3Li8BPpGI=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jdGb85S4fzmVBZ;
	Mon, 30 Nov 2026 15:57:40 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 8C21B40572;
	Mon, 30 Nov 2026 15:58:07 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:58:06 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <caixinchen1@huawei.com>,
	<maguicai@kylinos.cn>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v4 8/8] selftests/lsm: add lockdown securityfs test
Date: Mon, 30 Nov 2026 16:29:14 +0800
Message-ID: <20261130082914.129495-9-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261130082914.129495-1-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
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

Add a kselftest for the lockdown securityfs interface.  It checks the
exact read format documented in
Documentation/ABI/testing/securityfs-lockdown, rejects unknown levels,
verifies that an already locked down kernel neither accepts the current
level nor a lower one, checks that the level can be upgraded, and that
an unprivileged writer fails at open() time with EACCES.  The tests
that write skip themselves when lockdown is not enabled, when not run
as root, or when the file cannot be opened for writing; the read-only
tests only skip themselves when lockdown is not enabled, and the test
that expects EACCES skips itself when run as root or when the task
holds CAP_DAC_OVERRIDE.

The upgrade test irreversibly raises the lockdown level, so the test is
built but not run by default; run "make -C tools/testing/selftests/lsm
run_lockdown_test" to execute it, preferably on a disposable test
system.  It runs before the tests
that expect an already locked down kernel, so they do not run at the
none level.

Enable CONFIG_SECURITY_LOCKDOWN_LSM and its EARLY variant in the
selftest config fragment, so that the lockdown LSM is ordered in even
when another fragment pins CONFIG_LSM without it, and the test has
something to exercise.

Use the shared file read helper from common.c instead of duplicating
it, and share the read checks between the tests through a fixture
setup.  The root and writability checks run in the tests that write,
so that the read-only tests also work when run unprivileged.

Suggested-by: Guicai Ma <maguicai@kylinos.cn>
Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 tools/testing/selftests/lsm/Makefile        |   8 +
 tools/testing/selftests/lsm/common.c        |  47 +++-
 tools/testing/selftests/lsm/common.h        |   2 +
 tools/testing/selftests/lsm/config          |   2 +
 tools/testing/selftests/lsm/lockdown_test.c | 272 ++++++++++++++++++++
 5 files changed, 322 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/lsm/lockdown_test.c

diff --git a/tools/testing/selftests/lsm/Makefile b/tools/testing/selftests/lsm/Makefile
index 3f80c0bc093d..a569366a5661 100644
--- a/tools/testing/selftests/lsm/Makefile
+++ b/tools/testing/selftests/lsm/Makefile
@@ -8,10 +8,18 @@ LOCAL_HDRS += common.h
 TEST_GEN_PROGS := lsm_get_self_attr_test lsm_list_modules_test \
 		  lsm_set_self_attr_test
 
+# lockdown_test changes the machine's lockdown level, so do not run it
+# by default.
+TEST_GEN_PROGS_EXTENDED := lockdown_test
+
 include ../lib.mk
 
 $(OUTPUT)/lsm_get_self_attr_test: lsm_get_self_attr_test.c common.c
 $(OUTPUT)/lsm_set_self_attr_test: lsm_set_self_attr_test.c common.c
 $(OUTPUT)/lsm_list_modules_test: lsm_list_modules_test.c common.c
+$(OUTPUT)/lockdown_test: lockdown_test.c common.c
+
+run_lockdown_test: all
+	$(call RUN_TESTS, $(OUTPUT)/lockdown_test)
 
 EXTRA_CLEAN = $(OUTPUT)/common.o
diff --git a/tools/testing/selftests/lsm/common.c b/tools/testing/selftests/lsm/common.c
index 927dce4f04cb..aa01203a65f9 100644
--- a/tools/testing/selftests/lsm/common.c
+++ b/tools/testing/selftests/lsm/common.c
@@ -7,6 +7,7 @@
 
 #define _GNU_SOURCE
 #include <linux/lsm.h>
+#include <errno.h>
 #include <fcntl.h>
 #include <string.h>
 #include <stdio.h>
@@ -50,23 +51,51 @@ int read_proc_attr(const char *attr, char *value, size_t size)
 	return 0;
 }
 
-int read_sysfs_lsms(char *lsms, size_t size)
+int read_file(const char *path, char *buf, size_t size)
 {
-	FILE *fp;
-	size_t red;
+	ssize_t len;
+	int fd;
+
+	if (!size) {
+		errno = EINVAL;
+		return -1;
+	}
+
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
 
-	fp = fopen("/sys/kernel/security/lsm", "r");
-	if (fp == NULL)
+	len = read(fd, buf, size);
+	if (len < 0) {
+		int err = errno;
+
+		close(fd);
+		errno = err;
 		return -1;
-	red = fread(lsms, 1, size, fp);
-	fclose(fp);
+	}
+
+	close(fd);
 
-	if (red <= 0 || red == size)
+	/*
+	 * An empty file is not a valid status string, and a completely
+	 * filled buffer means the string did not fit: no room is left
+	 * for the terminating NUL.  Fail in both cases, like the
+	 * previous read_sysfs_lsms() implementation did.
+	 */
+	if (!len || len == (ssize_t)size) {
+		errno = EOVERFLOW;
 		return -1;
-	lsms[red] = '\0';
+	}
+
+	buf[len] = '\0';
 	return 0;
 }
 
+int read_sysfs_lsms(char *lsms, size_t size)
+{
+	return read_file("/sys/kernel/security/lsm", lsms, size);
+}
+
 int attr_lsm_count(void)
 {
 	char *names = calloc(sysconf(_SC_PAGESIZE), 1);
diff --git a/tools/testing/selftests/lsm/common.h b/tools/testing/selftests/lsm/common.h
index 06d12110d241..2f824de2d1ad 100644
--- a/tools/testing/selftests/lsm/common.h
+++ b/tools/testing/selftests/lsm/common.h
@@ -31,3 +31,5 @@ static inline int lsm_list_modules(__u64 *ids, __u32 *size, __u32 flags)
 extern int read_proc_attr(const char *attr, char *value, size_t size);
 extern int read_sysfs_lsms(char *lsms, size_t size);
 int attr_lsm_count(void);
+
+extern int read_file(const char *path, char *buf, size_t size);
diff --git a/tools/testing/selftests/lsm/config b/tools/testing/selftests/lsm/config
index 1c0c4c020f9c..b895f64f301f 100644
--- a/tools/testing/selftests/lsm/config
+++ b/tools/testing/selftests/lsm/config
@@ -1,3 +1,5 @@
 CONFIG_SYSFS=y
 CONFIG_SECURITY=y
 CONFIG_SECURITYFS=y
+CONFIG_SECURITY_LOCKDOWN_LSM=y
+CONFIG_SECURITY_LOCKDOWN_LSM_EARLY=y
diff --git a/tools/testing/selftests/lsm/lockdown_test.c b/tools/testing/selftests/lsm/lockdown_test.c
new file mode 100644
index 000000000000..d9f8696a687b
--- /dev/null
+++ b/tools/testing/selftests/lsm/lockdown_test.c
@@ -0,0 +1,272 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Linux Security Module infrastructure tests
+ * Tests for the lockdown securityfs interface
+ */
+
+#define _GNU_SOURCE
+#include <linux/capability.h>
+#include <linux/lsm.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include "kselftest_harness.h"
+#include "common.h"
+
+#define LOCKDOWN_PATH "/sys/kernel/security/lockdown"
+
+static int write_status(const char *value)
+{
+	ssize_t len;
+	int fd, err;
+
+	fd = open(LOCKDOWN_PATH, O_WRONLY);
+	if (fd < 0)
+		return -1;
+
+	len = write(fd, value, strlen(value));
+	err = errno;
+	close(fd);
+	if (len < 0) {
+		errno = err;
+		return -1;
+	}
+
+	return 0;
+}
+
+static int status_writable(void)
+{
+	int fd;
+
+	fd = open(LOCKDOWN_PATH, O_WRONLY);
+	if (fd < 0)
+		return -1;
+
+	close(fd);
+	return 0;
+}
+
+static int has_cap_dac_override(void)
+{
+	struct __user_cap_header_struct hdr = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+	};
+	struct __user_cap_data_struct data[2];
+
+	if (syscall(SYS_capget, &hdr, data))
+		return -1;
+
+	return !!(data[0].effective & (1U << CAP_DAC_OVERRIDE));
+}
+
+static int get_active_level(const char *buf, char *level, size_t size)
+{
+	const char *start, *end;
+	size_t len;
+
+	start = strchr(buf, '[');
+	if (!start)
+		return -1;
+	end = strchr(start, ']');
+	if (!end)
+		return -1;
+
+	len = end - start - 1;
+	if (len == 0 || len >= size)
+		return -1;
+
+	memcpy(level, start + 1, len);
+	level[len] = '\0';
+	return 0;
+}
+
+static int read_lockdown_status(char *buf, size_t size)
+{
+	if (!read_file(LOCKDOWN_PATH, buf, size))
+		return 0;
+
+	return errno == ENOENT ? 1 : -1;
+}
+
+FIXTURE(lockdown)
+{
+	char status[128];
+	char level[32];
+};
+
+FIXTURE_SETUP(lockdown)
+{
+	int ret;
+
+	ret = read_lockdown_status(self->status, sizeof(self->status));
+	if (ret) {
+		if (ret > 0)
+			SKIP(return, "%s is not present", LOCKDOWN_PATH);
+		TH_LOG("cannot read %s: %s", LOCKDOWN_PATH, strerror(errno));
+		ASSERT_EQ(0, ret);
+	}
+
+	ASSERT_EQ(0, get_active_level(self->status, self->level,
+				      sizeof(self->level)));
+}
+
+FIXTURE_TEARDOWN(lockdown)
+{
+}
+
+/*
+ * The format is documented in Documentation/ABI/testing/securityfs-lockdown:
+ * every level in ascending order, the active one bracketed, separated by
+ * single spaces, terminated by a newline.
+ */
+TEST_F(lockdown, read_format)
+{
+	const char *expected = NULL;
+
+	if (!strcmp(self->level, "none")) {
+		expected = "[none] integrity confidentiality\n";
+	} else if (!strcmp(self->level, "integrity")) {
+		expected = "none [integrity] confidentiality\n";
+	} else if (!strcmp(self->level, "confidentiality")) {
+		expected = "none integrity [confidentiality]\n";
+	} else {
+		TH_LOG("unknown active lockdown level: %s", self->level);
+		ASSERT_TRUE(false);
+	}
+
+	ASSERT_STREQ(expected, self->status);
+}
+
+/*
+ * The status file is created with mode 0644: anyone may read it, but
+ * an unprivileged writer fails at open() time with EACCES.  A task
+ * holding CAP_DAC_OVERRIDE can open it regardless of the mode, so the
+ * capability, not the uid, decides what counts as unprivileged here.
+ */
+TEST_F(lockdown, unprivileged_open_eacces)
+{
+	int fd;
+
+	if (geteuid() == 0)
+		SKIP(return, "requires a non-root user");
+
+	fd = open(LOCKDOWN_PATH, O_WRONLY);
+	if (fd >= 0) {
+		int cap;
+
+		close(fd);
+		cap = has_cap_dac_override();
+		if (cap < 0)
+			SKIP(return, "cannot determine capabilities: %s",
+			     strerror(errno));
+		if (cap)
+			SKIP(return, "task holds CAP_DAC_OVERRIDE");
+		TH_LOG("unprivileged open of %s unexpectedly succeeded",
+		       LOCKDOWN_PATH);
+		ASSERT_TRUE(false);
+	}
+	ASSERT_LT(fd, 0);
+	if (errno == EROFS)
+		SKIP(return, "%s is on a read-only filesystem", LOCKDOWN_PATH);
+
+	ASSERT_EQ(EACCES, errno);
+}
+
+TEST_F(lockdown, invalid_write)
+{
+	char after[128];
+
+	if (geteuid() != 0)
+		SKIP(return, "requires root");
+	if (status_writable())
+		SKIP(return, "cannot open %s for writing: %s",
+		     LOCKDOWN_PATH, strerror(errno));
+
+	errno = 0;
+	ASSERT_EQ(-1, write_status("invalid-level"));
+	ASSERT_EQ(EINVAL, errno);
+
+	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
+	ASSERT_STREQ(self->status, after);
+}
+
+/*
+ * This test raises the lockdown level and cannot undo it, so it runs
+ * before the tests that expect an already locked down kernel.
+ */
+TEST_F(lockdown, upgrade)
+{
+	const char *next;
+	char after[128], level[32];
+
+	if (geteuid() != 0)
+		SKIP(return, "requires root");
+	if (status_writable())
+		SKIP(return, "cannot open %s for writing: %s",
+		     LOCKDOWN_PATH, strerror(errno));
+
+	if (!strcmp(self->level, "none"))
+		next = "integrity";
+	else if (!strcmp(self->level, "integrity"))
+		next = "confidentiality";
+	else
+		SKIP(return, "kernel is already at the highest level");
+
+	errno = 0;
+	ASSERT_EQ(0, write_status(next));
+
+	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
+	ASSERT_EQ(0, get_active_level(after, level, sizeof(level)));
+	ASSERT_STREQ(next, level);
+}
+
+TEST_F(lockdown, same_level_rejected)
+{
+	char after[128];
+
+	if (geteuid() != 0)
+		SKIP(return, "requires root");
+	if (status_writable())
+		SKIP(return, "cannot open %s for writing: %s",
+		     LOCKDOWN_PATH, strerror(errno));
+
+	errno = 0;
+	ASSERT_EQ(-1, write_status(self->level));
+	ASSERT_EQ(EPERM, errno);
+
+	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
+	ASSERT_STREQ(self->status, after);
+}
+
+TEST_F(lockdown, no_downgrade)
+{
+	const char *lower;
+	char after[128];
+
+	if (geteuid() != 0)
+		SKIP(return, "requires root");
+	if (status_writable())
+		SKIP(return, "cannot open %s for writing: %s",
+		     LOCKDOWN_PATH, strerror(errno));
+
+	if (!strcmp(self->level, "confidentiality"))
+		lower = "integrity";
+	else if (!strcmp(self->level, "integrity"))
+		lower = "none";
+	else
+		SKIP(return, "kernel is not locked down, nothing to downgrade");
+
+	errno = 0;
+	ASSERT_EQ(-1, write_status(lower));
+	ASSERT_EQ(EPERM, errno);
+
+	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
+	ASSERT_STREQ(self->status, after);
+}
+
+TEST_HARNESS_MAIN
-- 
2.18.0.huawei.25


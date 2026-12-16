Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392193;
	b=cLKrN0/PfIJRGo8DIz4VHoGKc48DkNSUvEf8TfTVwdDpm9IvfKZ6K1YdP+2mIImTo5xj
	 +iVlH6Uwm9rzooLf3e/erKXI/to3V9lNKzCICX1Tj2sznfHlWOu11oGwVL4aeZwL7f4kr
	 gi898z6MyFUBt+9Lvb8eAMWV9RkF+KTymonNhnnw1VCGtMQu/J7V5T/GnGcxbOI0wAWIW
	 UvR+F2UcVWGhCpuS5tzvJ3QdJOpnFn9AdXl5b/ehGxQ0PcSQuiDaHXNbnZY5/y96vtdNg
	 b5kpVUGZWWmB47fXqASUvHbY9E8m+lFPK7jDKJeZL0WZ9dk33i9sdAIWCyWRXEG8vuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392193;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=n/cT75nMrNuoyWT2KyEbWMzsfUSZRzFeaRqs7NeDDxg=;
	b=b/JuSejorttTrikopxIWQ68LY5Uo7DhYPEXBRQRDVRvZQfwT1hBWFUTFq+sMKi6NfheF
	 FHQrHZbCR8ewG4rcfpVBPx1A81uRJbwspoFq5j7US40wIzQ8BpZWjZz/oKlCmXSPihxU2
	 +F7dGDoEvsQpgZjILCVKKl8MxwerUg8rAX+/ArdPUANisqblca6bczJhQdwvppfpUt8IP
	 aZUSjIfVnBukCBTrU6mBySoRaucKBYeQo9rbUi2lfmzwEzdbGqWd6CMxcMdwDSnouXMzG
	 2Z4mbXL1VnXIBcBujUnh//mFcWZrFNdBaz6GskKW40NR+dkh+iZlua3ZLcJuQ6NL+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=taI+nvor;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4082C606A324;
	Wed, 16 Dec 2026 03:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4082C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=taI+nvor
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=n/cT75nMrNuoyWT2KyEbWMzsfUSZRzFeaRqs7NeDDxg=;
	b=taI+nvorijkMNRuS4oicZ5y6eqEbGMMeRT2Eh110kpPW1vbH29e4Ku7EabcmauYsNvlAv/g0b
	jcWOBj3Lw8lmnwdS4zJCY7Plf16dfZzVPN2hPoaKg9TzVmfZ+mAi4nSLhB10C6KIwkEU/qrX31q
	nOX8fFhAFbSDUezfXs7PM8E=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jq00P6wrTz1cyPF;
	Wed, 16 Dec 2026 11:34:45 +0800 (CST)
Received: from kwepemk300018.china.huawei.com (unknown [7.202.194.246])
	by mail.maildlp.com (Postfix) with ESMTPS id 9192E40561;
	Wed, 16 Dec 2026 11:36:24 +0800 (CST)
Received: from [10.82.5.125] (10.82.5.125) by kwepemk300018.china.huawei.com
 (7.202.194.246) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 11:36:23 +0800
Message-ID: <c6a14184-2e3a-4e83-81aa-04f97ae376f2@huawei.com>
Date: Wed, 16 Dec 2026 11:36:22 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 8/8] selftests/lsm: add lockdown securityfs test
To: Cai Xinchen <caixinchen1@huawei.com>,
	<nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-9-caixinchen1@huawei.com>
From: Xiu Jianfeng <xiujianfeng@huawei.com>
In-Reply-To: <20261207114433.2340643-9-caixinchen1@huawei.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk300018.china.huawei.com (7.202.194.246)

On 12/7/2026 7:44 PM, Cai Xinchen wrote:
> Add a kselftest for the lockdown securityfs interface.  The fixture
> checks the exact status format documented in
> Documentation/ABI/testing/securityfs-lockdown and derives the active
> level from it.  The tests reject unknown levels, verify that an already
> locked down kernel neither accepts the current level nor a lower one,
> and check that the level can be upgraded.  The fixture skips when
> lockdown is not enabled or the status cannot be read, when not run as
> root, or when the file cannot be opened for writing.
> 
> The upgrade test irreversibly raises the lockdown level, so it only runs
> when LOCKDOWN_TEST_UPGRADE=1 is set; the other tests run by default.
> Run "make -C tools/testing/selftests/lsm run_lockdown_test" to run all
> of them, preferably on a disposable test system.  The upgrade test runs
> before the tests that expect an already locked down kernel, so they do
> not run at the none level.
> 
> Enable CONFIG_SECURITY_LOCKDOWN_LSM and its EARLY variant in the
> selftest config fragment, so that the lockdown LSM is ordered in even
> when another fragment pins CONFIG_LSM without it, and the test has
> something to exercise.  Note that the LSM selects MODULE_SIG when
> modules are enabled, and MODULE_SIG_ALL then defaults to signing all
> modules, so merging the fragment adds the module signing build
> dependencies.
> 
> Use the shared file read helper from common.c instead of duplicating
> it, and share the read, root and writability checks between the tests
> through a fixture setup.

The whole commit message looks a bit too verbose to me, Would you be
okay with trimming it down?

> 
> Reported-by: Guicai Ma <maguicai@kylinos.cn>
> Closes: https://lore.kernel.org/r/20261127021029.2562038-1-maguicai@kylinos.cn/

Please don't use Reported-by/Closes for issues that came up during
review of an earlier version of this series. As I understand it, those
two tags are meant for reports of bugs in existing upstream code.

> Suggested-by: Guicai Ma <maguicai@kylinos.cn>
> Suggested-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>   tools/testing/selftests/lsm/Makefile        |   8 +-
>   tools/testing/selftests/lsm/common.c        |  45 ++++-
>   tools/testing/selftests/lsm/common.h        |   2 +
>   tools/testing/selftests/lsm/config          |   2 +
>   tools/testing/selftests/lsm/lockdown_test.c | 202 ++++++++++++++++++++
>   5 files changed, 249 insertions(+), 10 deletions(-)
>   create mode 100644 tools/testing/selftests/lsm/lockdown_test.c
> 
> diff --git a/tools/testing/selftests/lsm/Makefile b/tools/testing/selftests/lsm/Makefile
> index 3f80c0bc093d..e8b3e2966e5f 100644
> --- a/tools/testing/selftests/lsm/Makefile
> +++ b/tools/testing/selftests/lsm/Makefile
> @@ -6,12 +6,18 @@ CFLAGS += -Wall -O2 $(KHDR_INCLUDES)
>   LOCAL_HDRS += common.h
>   
>   TEST_GEN_PROGS := lsm_get_self_attr_test lsm_list_modules_test \
> -		  lsm_set_self_attr_test
> +		  lsm_set_self_attr_test lockdown_test
>   
>   include ../lib.mk
>   
>   $(OUTPUT)/lsm_get_self_attr_test: lsm_get_self_attr_test.c common.c
>   $(OUTPUT)/lsm_set_self_attr_test: lsm_set_self_attr_test.c common.c
>   $(OUTPUT)/lsm_list_modules_test: lsm_list_modules_test.c common.c
> +$(OUTPUT)/lockdown_test: lockdown_test.c common.c
> +
> +# The upgrade test changes the machine's lockdown level, so only run it
> +# when explicitly requested.
> +run_lockdown_test: all
> +	export LOCKDOWN_TEST_UPGRADE=1; $(call RUN_TESTS, $(OUTPUT)/lockdown_test)
>   
>   EXTRA_CLEAN = $(OUTPUT)/common.o
> diff --git a/tools/testing/selftests/lsm/common.c b/tools/testing/selftests/lsm/common.c
> index 927dce4f04cb..a94df4afd188 100644
> --- a/tools/testing/selftests/lsm/common.c
> +++ b/tools/testing/selftests/lsm/common.c
> @@ -7,6 +7,7 @@
>   
>   #define _GNU_SOURCE
>   #include <linux/lsm.h>
> +#include <errno.h>
>   #include <fcntl.h>
>   #include <string.h>
>   #include <stdio.h>
> @@ -50,23 +51,49 @@ int read_proc_attr(const char *attr, char *value, size_t size)
>   	return 0;
>   }
>   
> -int read_sysfs_lsms(char *lsms, size_t size)
> +int read_file(const char *path, char *buf, size_t size)
>   {
> -	FILE *fp;
> -	size_t red;
> +	ssize_t len;
> +	int fd;
> +
> +	if (!size) {
> +		errno = EINVAL;
> +		return -1;
> +	}
> +
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		return -1;
>   
> -	fp = fopen("/sys/kernel/security/lsm", "r");
> -	if (fp == NULL)
> +	len = read(fd, buf, size);
> +	if (len < 0) {
> +		int err = errno;

Since this test requires the kernel to have CONFIG_SECURITY_LOCKDOWN_LSM
and CONFIG_SECURITY_LOCKDOWN_LSM_EARLY enabled, and your earlier patch
also selects SECURITYFS, /sys/kernel/security/lockdown is guaranteed to
exist. So the test doesn't need to handle the ENOENT case, and this
function no longer needs to handle errno either. Does that make sense?

> +
> +		close(fd);
> +		errno = err;
>   		return -1;
> -	red = fread(lsms, 1, size, fp);
> -	fclose(fp);
> +	}
> +
> +	close(fd);
>   
> -	if (red <= 0 || red == size)
> +	/*
> +	 * An empty file is not a valid status string, and a completely
> +	 * filled buffer means the string did not fit: no room is left
> +	 * for the terminating NUL.  Fail in both cases, like the
> +	 * previous read_sysfs_lsms() implementation did.
> +	 */

This comment mostly restates the code, and the historical note about the
previous implementation doesn't add value for readers, could you
drop the entire comment?

> +	if (!len || len == (ssize_t)size)
>   		return -1;
> -	lsms[red] = '\0';
> +
> +	buf[len] = '\0';
>   	return 0;
>   }
>   
> +int read_sysfs_lsms(char *lsms, size_t size)
> +{
> +	return read_file("/sys/kernel/security/lsm", lsms, size);
> +}
> +
>   int attr_lsm_count(void)
>   {
>   	char *names = calloc(sysconf(_SC_PAGESIZE), 1);
> diff --git a/tools/testing/selftests/lsm/common.h b/tools/testing/selftests/lsm/common.h
> index 06d12110d241..2f824de2d1ad 100644
> --- a/tools/testing/selftests/lsm/common.h
> +++ b/tools/testing/selftests/lsm/common.h
> @@ -31,3 +31,5 @@ static inline int lsm_list_modules(__u64 *ids, __u32 *size, __u32 flags)
>   extern int read_proc_attr(const char *attr, char *value, size_t size);
>   extern int read_sysfs_lsms(char *lsms, size_t size);
>   int attr_lsm_count(void);
> +
> +extern int read_file(const char *path, char *buf, size_t size);
> diff --git a/tools/testing/selftests/lsm/config b/tools/testing/selftests/lsm/config
> index 1c0c4c020f9c..b895f64f301f 100644
> --- a/tools/testing/selftests/lsm/config
> +++ b/tools/testing/selftests/lsm/config
> @@ -1,3 +1,5 @@
>   CONFIG_SYSFS=y
>   CONFIG_SECURITY=y
>   CONFIG_SECURITYFS=y
> +CONFIG_SECURITY_LOCKDOWN_LSM=y
> +CONFIG_SECURITY_LOCKDOWN_LSM_EARLY=y
> diff --git a/tools/testing/selftests/lsm/lockdown_test.c b/tools/testing/selftests/lsm/lockdown_test.c
> new file mode 100644
> index 000000000000..885c5fa5091b
> --- /dev/null
> +++ b/tools/testing/selftests/lsm/lockdown_test.c
> @@ -0,0 +1,202 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Linux Security Module infrastructure tests
> + * Tests for the lockdown securityfs interface
> + */
> +
> +#define _GNU_SOURCE
> +#include <linux/lsm.h>
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <sys/syscall.h>
> +#include <sys/types.h>
> +#include "kselftest_harness.h"
> +#include "common.h"
> +
> +#define LOCKDOWN_PATH "/sys/kernel/security/lockdown"
> +
> +enum lockdown_level {
> +	LOCKDOWN_NONE,
> +	LOCKDOWN_INTEGRITY,
> +	LOCKDOWN_CONFIDENTIALITY,
> +};
> +
> +/* The level labels, in ascending order, as written to the status file. */
> +static const char *const lockdown_level_names[] = {
> +	[LOCKDOWN_NONE] = "none",
> +	[LOCKDOWN_INTEGRITY] = "integrity",
> +	[LOCKDOWN_CONFIDENTIALITY] = "confidentiality",
> +};
> +
> +/*
> + * The exact status string for each active level, as documented in
> + * Documentation/ABI/testing/securityfs-lockdown.
> + */
> +static const char *const lockdown_active_states[] = {
> +	[LOCKDOWN_NONE] = "[none] integrity confidentiality\n",
> +	[LOCKDOWN_INTEGRITY] = "none [integrity] confidentiality\n",
> +	[LOCKDOWN_CONFIDENTIALITY] = "none integrity [confidentiality]\n",
> +};
> +
> +static int write_status(const char *value)
> +{
> +	ssize_t len;
> +	int fd, err;
> +
> +	fd = open(LOCKDOWN_PATH, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +
> +	len = write(fd, value, strlen(value));
> +	err = errno;> +	close(fd);
> +	if (len < 0) {
> +		errno = err;
> +		return -1;
> +	}
> +
> +	return 0;
> +}
> +
> +static int status_writable(void)
> +{
> +	int fd;
> +
> +	fd = open(LOCKDOWN_PATH, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +
> +	close(fd);
> +	return 0;
> +}
> +
> +static int get_active_level(const char *status)
> +{
> +	int level;
> +
> +	for (level = LOCKDOWN_NONE; level <= LOCKDOWN_CONFIDENTIALITY; level++) {
> +		if (!strcmp(status, lockdown_active_states[level]))
> +			return level;
> +	}
> +
> +	return -1;
> +}
> +
> +static int read_lockdown_status(char *buf, size_t size)
> +{
> +	errno = 0;
> +	if (!read_file(LOCKDOWN_PATH, buf, size))
> +		return 0;
> +
> +	return errno == ENOENT ? 1 : -1;
> +}
> +
> +FIXTURE(lockdown)
> +{
> +	char status[128];
> +	int level;
> +};
> +
> +FIXTURE_SETUP(lockdown)
> +{
> +	int ret;
> +
> +	ret = read_lockdown_status(self->status, sizeof(self->status));
> +	if (ret) {
> +		if (ret > 0)
> +			SKIP(return, "%s is not present", LOCKDOWN_PATH);
> +		if (errno)
> +			SKIP(return, "cannot read %s: %s", LOCKDOWN_PATH, strerror(errno));
> +		SKIP(return, "cannot read %s", LOCKDOWN_PATH);
> +	}
> +
> +	/*
> +	 * This also checks the exact status format: get_active_level()
> +	 * only recognizes the strings documented in the ABI file.
> +	 */
> +	self->level = get_active_level(self->status);
> +	if (self->level < 0) {
> +		TH_LOG("unexpected %s content: %s", LOCKDOWN_PATH, self->status);
> +		ASSERT_GE(self->level, 0);
> +	}
> +
> +	if (geteuid() != 0)
> +		SKIP(return, "requires root");
> +	if (status_writable())
> +		SKIP(return, "cannot open %s for writing: %s",
> +		     LOCKDOWN_PATH, strerror(errno));
> +}
> +
> +FIXTURE_TEARDOWN(lockdown)
> +{
> +}
> +
> +TEST_F(lockdown, invalid_write)
> +{
> +	char after[128];
> +
> +	errno = 0;
> +	ASSERT_EQ(-1, write_status("invalid-level"));
> +	ASSERT_EQ(EINVAL, errno);
> +
> +	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
> +	ASSERT_STREQ(self->status, after);
> +}
> +
> +/*
> + * This test raises the lockdown level and cannot undo it, so it only
> + * runs when LOCKDOWN_TEST_UPGRADE=1 is set, and it runs before the
> + * tests that expect an already locked down kernel.
> + */
> +TEST_F(lockdown, upgrade)
> +{
> +	const char *upgrade;
> +	int next;
> +	char after[128];
> +
> +	upgrade = getenv("LOCKDOWN_TEST_UPGRADE");
> +	if (!upgrade || strcmp(upgrade, "1"))
> +		SKIP(return, "set LOCKDOWN_TEST_UPGRADE=1 to run the destructive test");
> +	if (self->level == LOCKDOWN_CONFIDENTIALITY)
> +		SKIP(return, "lockdown is already at the highest level");
> +
> +	next = self->level + 1;
> +	errno = 0;
> +	ASSERT_EQ(0, write_status(lockdown_level_names[next]));
> +
> +	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
> +	ASSERT_EQ(next, get_active_level(after));
> +}
> +
> +TEST_F(lockdown, same_level_rejected)
> +{
> +	char after[128];
> +
> +	errno = 0;
> +	ASSERT_EQ(-1, write_status(lockdown_level_names[self->level]));
> +	ASSERT_EQ(EPERM, errno);
> +
> +	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
> +	ASSERT_STREQ(self->status, after);
> +}
> +
> +TEST_F(lockdown, no_downgrade)
> +{
> +	char after[128];
> +
> +	if (self->level == LOCKDOWN_NONE)
> +		SKIP(return, "lockdown is not locked down, nothing to downgrade");
> +
> +	errno = 0;
> +	ASSERT_EQ(-1, write_status(lockdown_level_names[self->level - 1]));
> +	ASSERT_EQ(EPERM, errno);
> +
> +	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
> +	ASSERT_STREQ(self->status, after);
> +}
> +
> +TEST_HARNESS_MAIN


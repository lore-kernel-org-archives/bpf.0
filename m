Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060052;
	b=OOCBNlX5yL0Rn1PaPUAnWi9O2XRPTOc2VRxZcl8rmwWLUDsqMC5jxHGO8hDszXH3GIfj
	 YhTA/6Osx1AgSnjzKTZU+8r7tfV9aYmnl2a42uxCGwFM3R4fxdLXGtSwJNIC3KG+/LLcs
	 xXk7iKIKjTtWXLXGF4ZLfvq5E02RrknRR43vHbWkq0cGV7pPPypbK6UgyU0Arbc9bss8c
	 J6DjCk2j3cjhQfd/ZcsLIXY2LAiGmVT5MpTeyDj8R4AtZrtE8CqB4dS+sR31F901vVVr5
	 MBiaCYPBWBMdG3QicgrD88ExQb970Nd5IqkwmgXCh7ISJ7Uyf07IIOg529TIsS2YOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
	b=uGQOh8rHcvcyj4oRdOlELHhFCQTI1b34kht6TPtXKOWgmwJzmm746jn2S+TX2P8QeWuv
	 71FkE/MplZZQ2D9rySZP+fGYHV2II962WPVFpnm8tNoDMVhRtsx5X9QrLkkV0W7UA9mF8
	 8vQX5B5HEuJEpmziGSXMJE3bgTsFz9NEzcWuUO7gM4PH2Aj7mSELJhC5xXEblsVUHZNZN
	 JcMFoXyGEdRkWTzn8DKoFlXlaRKzamphUuku5gArEfMy3lCzL1NgI5BkCqdS60tPmeDVo
	 1HIOc1nhZKwedRum7Pm9xZgbLehKdxsCcmODktDntD0BqlFvwLMqiCHVu+IH2AY8qHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mO4psmX/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A580606A336
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A580606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO4psmX/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so14380785e9.2
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060050; x=1798664850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=mO4psmX/g/gEUShDXTp/fvJbzncN7kM4JflRejtVzr/i8sam4eVaOzfYvUZg+gfUj1
         GNexv40IO+TeJhW+PxXCzMXBbeILb5Uc6MGX1NdMC44ledaVng00/F8zbf1APnKPoPrB
         gRX3qEh+cRT2xJyERqifJkyq9jGwa3L8aVgkAiVINgjGpOKqEL5FVkeqkVSzgb0rUsCx
         gdDGM6Vg3+0K3xT//eAT8k3TPCdyjVNr5h5cxHF/eM3WMoT410YVChkk2BWCBFjrjnXO
         lNpbZ6Xe4/zFjxjK1La+5pb5aigh0A7kjl+tKQfim8LW5wGDYyTOsUwbEP+n10HzTDIY
         Auow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060050; x=1798664850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=HgxZJb+5gLaQT53vAJoMfh4zQ8PK0icxJdBsnYDFsCHJ6K3ZcOsvpXQI5ZtFnQHsF7
         gbzrmMfzC3LVn3Wq0Qvr9R4Sky/6xtZ0VHMGC9NqhZrHsXTObK7zPbgkMP27pBlxb1JZ
         j1OPp6SSHl7nuibUe0iMDBPgfrIzivEbd3v6bkauxNfZlXhFyGPOJo0htGdtZ/Rt/FMA
         TkHWnwEO3ZI378JqsU7O1p4c7VSrGryXBX770GyxWTkuTwcuOE5xWbRLsjdjED8aZOBz
         1n9WDg70a04WnA7ZrYys7UegRAynIFcudvktoLKoKuUvHE+qpzhGRq/ZhT6SqtTLlUq1
         Fi2w==
X-Gm-Message-State: AB4q+uHLWI1MN5QrkBwNxGShXe6l93b6XAtLFqD5x+6MZdGMYXSN3vYJ
	54TDZwt+s2jHVHci18vG1xG0RM9I8Pd6Ak7VyHcbP7gFQ9WXT2lTvpADGEhKGQwn4vM=
X-Gm-Gg: AZFdTZfRtz2s43M/JhoksSyUkpHqivsmbe7BOAV6rAAjov2EYtP6mJeQ3WyXGyWLpOS
	HXpC79GdahQzmIkYrTk3V9qy0Ntwsc/MEra2O8m4tmDOmqGhTG35rREAjzGHDJxv/APESJ0VZuI
	qxFSZiF4LyfJpgG/Drw22lhXEtnq9k1lvv1gw7XQym0hFl2RzKE98SpUuafC7WWeOg1959uCxeh
	F5QFXPzwNrj5PkFdxgA+RLPqatsyPjO/cSsJox+pqtzEna3GL8xZDnGUzWbEy1mzuREEhA/tnZs
	ocXlzBzKgmPn0Fe8e0Q8BNF07gzGn3peK7QjqQGDwVajitqxxIDbt4TYyIr+Js+NFr35IJkG51R
	AP0WtTs8Y1a9l0kkmccxrHN/f1JsnjBp7tsKCgMXcFCtFfx270Wx8qIDOutzsPtE8ZgDixOQRFu
	ES0G+vbedX2QzkJvgRC0KZlsJJ8aILo2HePK1C5RnTK784YZAjHhQePEnl3nAvrpSSiQuLTD6xS
	wUhDy2oSbrgcMdELnABe+Twdcs2K3IWhKht1TazhNGMsKpEULG4Kh2lrdYkOox4xJn4Jo+EzngF
	L9FRerJGZi0hJP3rxOhgPhE5wsQtKu7/MzZWPHTm8tS72HmLW3e8CDu4DcyflP84eCERJc4jYPU
	yZuc7KBMsyPuH+QLuC09jua/gY/uJO71MhDSOY8iz5umivi/D5N28KF7z
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr132011595e9.6.1798060050504;
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test fexit together with fail_function
Date: Wed, 23 Dec 2026 23:06:52 +0200
Message-ID: <20261223210652.17483-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fail_function is a kprobe with a post_handler, so it is an IPMODIFY
ftrace_ops even when it injects nothing. With a fexit program on the same
function the trampoline has to reach regs->ip itself
(BPF_TRAMP_F_ORIG_STACK). Test the two addresses it can find there,
neither of which has an ENDBR:

 - resume: nothing is injected, so the function continues right after its
   __fentry__ call;
 - redirect: an error is injected, so the call goes to just_return_func.

Without the previous patch, on an IBT kernel (IBT-capable CPU,
CONFIG_X86_KERNEL_IBT=y) each subtest takes a #CP: by default the kernel
BUGs, with ibt=warn the test passes but the kernel warns. Elsewhere it
still exercises the ORIG_STACK return sequence.

The injected value is not checked: it does not survive the trampoline,
before or after the previous patch, which is a separate issue. What the
caller gets instead is arbitrary, so use a system call, whose return
value only goes back to user space. The error is injected through
fail-nth, which affects only the calling task. Any fault type can consume
it, so it is written right before the system call, through a descriptor
opened in advance, and reset right after. The injection logs a
FAULT_INJECTION stack dump, which is expected.

Arming fail_function fails with EAGAIN while something else holds the
trampoline lock, so retry that a limited number of times.

The test is serial because fail_function is global and other tests attach
to nanosleep. It is limited to x86, the only architecture it was run on.
Going by the code, the redirect subtest would not pass on arm64,
loongarch, riscv or s390.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..7db8c298a9c0
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+static int arm_fail_function(void)
+{
+	int fd, i, ret;
+
+	fd = open(FAIL_FUNC_INJECT, O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open inject"))
+		return -1;
+	/* EAGAIN: the trampoline lock is busy */
+	for (i = 0; i < 100; i++) {
+		ret = write(fd, SYS_NANOSLEEP_KPROBE_NAME,
+			    strlen(SYS_NANOSLEEP_KPROBE_NAME));
+		if (ret >= 0 || errno != EAGAIN)
+			break;
+	}
+	ASSERT_GT(ret, 0, "arm fail_function");
+	close(fd);
+	return ret > 0 ? 0 : -1;
+}
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+	int fd, err;
+
+	fd = open("/proc/thread-self/fail-nth", O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open fail-nth"))
+		return;
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto out;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (arm_fail_function())
+		goto out;
+
+	/* Any fault type can consume fail-nth: no other syscalls while armed */
+	errno = 0;
+	if (!inject || write(fd, "1", 1) == 1)
+		syscall(__NR_nanosleep, NULL, NULL);
+	err = errno;
+	ASSERT_EQ(write(fd, "0", 1), 1, "reset fail-nth");
+
+	/* EFAULT, unless the call is redirected */
+	if (inject)
+		ASSERT_NEQ(err, EFAULT, "redirected");
+	else
+		ASSERT_EQ(err, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+	close(fd);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		printf("%s:SKIP:cannot write %s\n", __func__, FAIL_FUNC_INJECT);
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("resume"))
+		test_fail_function(false);
+	if (test__start_subtest("redirect"))
+		test_fail_function(true);
+}
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960681;
	b=xpZzLs2Hc8XTf061zXAg4ri+gaqK0wa7UDcfUndrTAST+9cK9rFhLpw3Z0g/587ICjN9
	 37ejEs9yWIvW/coOr6+DTNnZD2LUnW931roqGQNBZozAEuRfLMNs01V0Hmw4E47j4vycy
	 fL/gMgln+nqDHia5YX8IYrKoi9uYzkJxuwT4eCcTftgrV/FnRaAgaH8Pu/1Bgin6a5GOc
	 G9DR49xkcuaa2Zs2sNHMGyCCEhlxrL+EcEGZfKbwXcvMWhzBAx8lY1zttxsk+Y9hFi2PC
	 I5e8N50IfYjQCu5pBKjnswCyNigOYfIkQanL5Xaxxfrab01HMcC1rmZvi74nLGc9IYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
	b=a6w7IO2ZNtbBR1WuLVSvsWdHVZlho6Zc/zUDR8PSOoedTDIOgOmr/oQ0Id/Z5L1Ux7KG
	 bed/alDj0DJZHKHxD6Lvdy/jXKS3SMKxzz3IvCz6U7LBz/Z75bxc7O87/lRPChI7F8pS4
	 Vnk2bHzA38P4QlgNub9URGxfINA/gGgAa4mnp77FQZ65XxIWHFCXn1RfK5uJHZGTyQE3E
	 o7x0x0TRo7m7lzA6GjLUi3F86c25xIxUEGX2sClgQJb6YDB8KWnbnJCCH1lFnU7HSXa0z
	 QBCqMainl0a61i8o41Y0gcedZ2R9jdKy6UY/gXFOwJRvoJTvOr0QJJ1Y+hx1WaDTa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F19606A33B
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F19606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so8048095e9.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960679; x=1798565479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=UAYJ8CpdRU1Vs5lyOvzO+R/gniD39STf6T9uP2+xKi3pArRVeLhTRCNONu2XQ+59Gr
         BW2T0yCvKE5Cw/6TCgILKDWe0sEX31KQ61Q1GtVL16i+ATv3BvxDMat3sSTWZnh2BiBY
         gehn4PXzlzWc4A0ODbP2YQX7Li9w+t7ia3m+s6yIxL64oaC0wC0u5BaXkmTQXaAXZzOm
         iFgsLwZjVR3dZ0eQ/FCexIu/RWGZz3q7AQET5ZKdoJo6a86FgwmFUCnJiq3WRLCvfLOP
         ZNu74jpfsHJGhHLvbOPm/bRdk39rs286bCmsmxC4uihKiOh6YVMKI4jtQcj4fBInrh6K
         DXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960679; x=1798565479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=xKG/sl7CeHHIIsCOHlLQwtH0Sar2WZjY8nout4Pi2SPLVsWNEMxbBvHmH0ely8Q6D5
         +0pfwImmQ81PiZZA+r8H+nvG58ZxaeIljLBiRiAJV4WjC1i3UR3Od932QWd+FPh2/WsE
         A/RjtIt62w3MLAZ0rLhodcydI+g734eSjQAq8KhPCIdLeATNygcECxfy7iWHc5blrMrt
         hYu6V8voPlySiLyc4AtF3JrlAOJ+ZHZkF9Qh59GDjpO2jTQUC2I7AVSFEGGWqo8jmHBH
         6K/el+IZF5AxguIAK4hopb89a+2Hyasv8xnDNMbIvtXX3OMJvE70qYI+9C56Im+P829A
         DUoQ==
X-Gm-Message-State: AB4q+uFs3JHG7In96P1xMbazQB8GzB8RhmRMFkJiSSP46vpqCHSA0Bde
	SyYoJ+M9fNo+nXlOK7GN3+PjPfAHGo9vnXn3dTXGBLVEJraM1iUWrMh3tWWO566qNnI=
X-Gm-Gg: AZFdTZdT+xY/Zo5WzoUptk3QlLCwqe3qMWom7ctdemzCAjkOGkKMi4GU7YJK1hKhKUW
	IQ6AIwp4OlUG5KIvrpACggr4cNhylWkCLJ5UI+cJHrr7p6FL+7xyFlTMon3km/99o+QaDrqN43g
	tLc3s7X+K0RPLviaJ1sYdIHXnWNkqXpzYzYVwiQ9CKcpxi25AGgMvqV95vW8jAIVtC7ozByDm8b
	cXVwtc1IX7GIvd9zM2JuP5ouYerl3O4py8Qe16/EZMtgOX2mvjQWPIqXaHjwFngY1eCau1VSx2U
	/pm1sE1zykk6VLYoheWZMtK3tKRcYjBGrj6/jPJT6lCP/UvizMp5uY3eziwVp6GnEvC0J17F+Xg
	90pREQgS1lUmMaQUmoVc/jywjbJDSmITwoIuPln9NbEFwTYjEDA0iSZ+xisYsqAPcpl/1hYGro1
	SkVOfDp1qt9SMRSypdQ9QHI/xtZQGrK2TdlN5kseAX6cwcLCTO+hkXrpCW1pKuYCIIZ/oJRCecS
	RnF3tSb9D9rGu1B5lE0SikcjKHNT7CgRH5kwsfDMmD7dsf6X1zwn6G2iP5KP6xZOxQYgZby8cd0
	Hi5mtXWGSePG4DcVSB5X0rheys4nRgL2Xl6Dime+q/lI70RGJWDpApcrRijCRFhDpxrRIXsiX+w
	2nxzMRe5bQwy0Qql7iXXs24Qy3IJtu4sllbOb6TMTNklSG7ilK0PSpz+ZEg==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr52940205e9.16.1797960678720;
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
Date: Tue, 22 Dec 2026 19:30:18 +0200
Message-ID: <20261222173018.679096-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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
fail-nth, which affects only the calling task. The test is serial because
fail_function is global and other tests attach to nanosleep. It is
limited to x86, the only architecture it was run on.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..84601cf4b51a
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (write_sysctl(FAIL_FUNC_INJECT, SYS_NANOSLEEP_KPROBE_NAME))
+		goto out;
+	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
+		goto disarm;
+
+	/* EFAULT, unless the call is redirected */
+	errno = 0;
+	syscall(__NR_nanosleep, NULL, NULL);
+	if (inject)
+		ASSERT_NEQ(errno, EFAULT, "redirected");
+	else
+		ASSERT_EQ(errno, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+disarm:
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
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


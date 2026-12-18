Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615702;
	b=1c2JD+zBlPxTbPTBIZ3Qn1z7FRZU1kRCfIci+SE8xegh6hVxrW5JMmcZ8HV9AwZNh7fL
	 1+jJVIPwha9vMtaf1UYFTDs9/rBekNwrntpo7j0hYoRrJYP2ZC19Odv1Dckx7iM5MTySs
	 J1IfrvOQw6Axy0f0nHX7HwVvYVxp65QAcipZIG7jEHA2GWQHZO+Rvt+AI8Tg5aWaQy2JS
	 3CCBa9I8E/TFYPghFMgOBf5pEYPePhDCIsYahIEz5tkgoGdFexWTE173l8StSlKNNWHQH
	 SwC61r6QIfiqaQQ7Jk2VdcChM0wVs0W4/zjCpzykjFqy2WAgX22tfzhjKdMJjDWrEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=E3vg5aGPBwj1nUB8An9OmkdgZBKubSTcZMc4tt/pIGQ=;
	b=ke4TENDAKTgMRDgmUjBIBjRfJpvey3mXrhOz/JKl+83FpyhCepu0AeEoV1egb5GwBH0j
	 13zuiHByRyoxZQ6s8oQg0oIVgc0+22mnLTssiNSvXR/He/+zcOXe3/W6Eaok+XWHZgeXh
	 7wgGwlO/+KWOnB/mFCWOahJ2UucBD1XzBmOIrFelu4GE6q/XnNwH3FNIiUQ0TDgTzjNqQ
	 zfDKyURmSUMeCqMtcKOslmxXapYsH+62L7CgF3KKhwcym/ka7fuk64b3qJkCxSNehqsk7
	 g3NlKE4YjS+4ErgYVLlkkPKJcN/OygvfpfixaoLwpoJRE0boAWwhmPb3PioMVsmJbvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OphrfgCz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8A7606A32D;
	Fri, 18 Dec 2026 17:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OphrfgCz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7CCE1F000D9;
	Fri, 18 Dec 2026 17:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615702;
	bh=E3vg5aGPBwj1nUB8An9OmkdgZBKubSTcZMc4tt/pIGQ=;
	h=Date:From:To:Cc:Subject;
	b=OphrfgCzo/DzH9N0FsDSW7jePkXunQ+HUfhSynORRrBY+tHHYcWF3oVW0JBn0xDVO
	 Tn49za22smJw7fqtkt7oxKCU3PxcjFJKxsmHRsJ64Lx6Ex57m6zTaGWqcT3D0ce3ev
	 YBNEFts1I/4O8DB/NLt8Um7fXXdKRyDIbrariRLpU8caBJx6yHxNnPQmWFkcfgV1XL
	 kGCQhWYxKAYQwTAzK8cDNXUxW3EeFUssGIeKpA04QaKyKcX5tocj3O+oHeEN44CUY1
	 dPsHElZB58ljmUAmk/2ZYOyppNj8phfySCFUKGeeN7xve2kX7+Cva9Q9g4qMfvq+oD
	 eDkigl5cyctfA==
Date: Fri, 18 Dec 2026 09:41:42 -0800
From: Kees Cook <kees@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Shuah Khan <shuah@kernel.org>, Russell King <linux@armlinux.org.uk>,
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: [PATCH] selftests/seccomp: Test a traced syscall(-1) on arm32
Message-ID: <20261217224244.1431528-1-kees@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

negative_ENOSYS skips 32-bit ARM, also under a tracer or a seccomp filter,
so nothing notices that a traced syscall(-1) returns its first argument
there, and not -ENOSYS.

Run that part on ARM too. What remains skipped still raises SIGILL: any
negative syscall that is not traced, and negative ones other than -1. Give
the latter a test of its own, and have both say why they get skipped.

Tested on 32-bit ARM in QEMU, where both variants of the traced test fail
now, and pass if syscall_trace_enter() sets -ENOSYS first.

Written with an LLM's help.

Signed-off-by: Kees Cook <kees@kernel.org>
---
Both variants of TRACE_syscall.negative_ENOSYS fail on arm32 until
Wei-chung Hsu's fix[1] is in, so this should follow it landing.

[1] https://lore.kernel.org/all/20261209223459.3959288-1-weihsu@google.com/

 tools/testing/selftests/seccomp/seccomp_bpf.c | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 66bb53bad93bc..32f17197f0222 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -2234,27 +2234,38 @@ FIXTURE_TEARDOWN(TRACE_syscall)
 	teardown_trace_fixture(_metadata, self->tracer);
 }
 
+static void expect_ENOSYS(struct __test_metadata *_metadata, long nr)
+{
+	errno = 0;
+	EXPECT_EQ(-1, syscall(nr));
+	EXPECT_EQ(errno, ENOSYS);
+}
+
 TEST(negative_ENOSYS)
 {
 #if defined(__arm__)
-	SKIP(return, "arm32 does not support calling syscall -1");
+	SKIP(return, "arm32 raises SIGILL for untraced negative syscalls");
 #endif
 	/*
 	 * There should be no difference between an "internal" skip
 	 * and userspace asking for syscall "-1".
 	 */
-	errno = 0;
-	EXPECT_EQ(-1, syscall(-1));
-	EXPECT_EQ(errno, ENOSYS);
+	expect_ENOSYS(_metadata, -1);
 	/* And no difference for "still not valid but not -1". */
-	errno = 0;
-	EXPECT_EQ(-1, syscall(-101));
-	EXPECT_EQ(errno, ENOSYS);
+	expect_ENOSYS(_metadata, -101);
 }
 
 TEST_F(TRACE_syscall, negative_ENOSYS)
 {
-	negative_ENOSYS(_metadata);
+	expect_ENOSYS(_metadata, -1);
+}
+
+TEST_F(TRACE_syscall, other_negative_ENOSYS)
+{
+#if defined(__arm__)
+	SKIP(return, "arm32 raises SIGILL for negative syscalls other than -1");
+#endif
+	expect_ENOSYS(_metadata, -101);
 }
 
 TEST_F(TRACE_syscall, syscall_allowed)

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

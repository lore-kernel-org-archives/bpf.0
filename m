Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171580;
	b=34m0Ka0n3ttZ4sdJpe4AC4/b9VPy7P0XbX+hg8oW1gawwCCv6iX1GEGgaZ1R6Yg3ccMt
	 CPXprswfbCcmcl4j7qtm5Fw3AmhEDZnNoAelHkpIMWnTfB9seUYCBJH4UNUckHaWZOG6D
	 2Ej6aq3QwYhIQax28QGWbBk13DCjJm7qiIpfKtGu6zSXKxv1+qonEVWdInqm1KO4NUcQY
	 ViaWMgGzUd6bV2Msv6zCGLoEe3pliBLvz/5L6Nled1MIAQwoVepHmsGeTnV6yAaunhdda
	 1jevBOf7S/U45TGn+uxCN+RDi5R2hpcNl2OkOV7iyEXvJWMzpvjc8r2QYpdbooZIn9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
	b=yjM0e32MWUlcIwOT/IMkmXfKMUZl05d/Qx6F/6y9vYvyi5payluIdOEx60supGmcmU0a
	 yJpkLzcIDNxh+bTkVdeBlX8ei/IP2ivVybfWPlzXutIq1ETOvzLQuNJ3+UTtXvBXSoRK0
	 OEsNJm608lfg9MeF4vhR2nz1A+2sDSh/NLcKMFwjnyZ8Kd/ThLmMIYPe4VOVi4yg7Ou3I
	 RW0P6YCgdyr1sQXZIqjoCy5vMk/hznFqxmO1oAV7RJYVv9Jr/llgWvgsbivD1oKdDPYyj
	 Hv4ZmduDNqm2ro1KvVJScvLdVikI27V5Y/XZQtVhc8N7NmfNAAT4JNW2F8yRBFoMRtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6auKzMb;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9991F606A325
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9991F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6auKzMb
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so3711390a91.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171579; x=1796776379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=L6auKzMbMm5s1t5Urc46updJpxaes/yRdXbKsC5dkUhWnb7Pe5vw+fsz4HLsRAz58Z
         YqnCqJLCbscmmSoYM7atvMDxMhRambJqV37ijElQWSdQ2DeT9o9jwlOlIe1PCVf2Fmty
         hkh5vefNclUr8zijxpMYP75yKog4hv7Kay+QpHhJaNAz6CzrISo4Er2jSZjjPlXv4vVZ
         q2ZD4xWNMUo5Y4Wp0iQaX2XaSveaFBUqpy6G+dMii3iCZoi876TGyehmR1h/y23pgG7n
         PMykyOhq7ucXj8FcZ51BhXZfrH2Y4S5KJsS44IcFLR8d8y5q/w4Ag5wElj9K4kCUkGGO
         xGZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171579; x=1796776379;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=LcxsBO2AR1204AGyAF/wVhzSN//7QXQeO6Ho7VrH7BrYhrScix/X+snkss16bNOqR8
         1BEpnkKtH7BVgIv5CMi4CJShJBLth+rrRIfmgy8i9iSUZECNLP0IAQ3B2642Cbj4+izR
         Ftza2BIBw4vBLJm1yAeHvHzLECSHG6WM/DE3QCwsVWUK5iS+WxyZjOC8iBKwIBYWAoax
         9jXckrOwNzgbgFPLCqPuikfqWUteOPSGM/qA2269FfG7XqznSJo1ranwqBShqk19HfXw
         mvXYxfW+c145A7+PSAbog3CLhpMdRrCB1SFrzYCjnm1EErgn8KYKMvjLEVuc8LL9CrRY
         hmJA==
X-Forwarded-Encrypted: i=1; AL+hErEuqI7s1/0SHcDH3TxzgAkfN7KaTdMQp5/b9g5pPFx70eKqTTI8ONIHLGpgULJTTaFm5H8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/WpQbBfRRt6yJj4d82/aLkRxE+YJyg25URSpRBQ0Gq80kTuby
	lE+ICSSvibKgzDiY2vi4Y7r5MLPuv7KYakjPXgoNeQzdjkFCTo231n/3+ZFgL1A4ubSpSFFvdjQ
	Qog==
X-Received: from pgjx20.prod.google.com ([2002:a63:fe54:0:b0:cd3:da0f:7741])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2701:b0:3aa:fdad:7d6e
 with SMTP id 98e67ed59e1d1-3b41c8d9224mr37679769a91.10.1796171578580; Tue, 01
 Dec 2026 16:32:58 -0800 (PST)
Date: Wed,  2 Dec 2026 11:32:34 +1100
In-Reply-To: <20261202003234.2630157-1-tweek@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003234.2630157-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202003234.2630157-3-tweek@google.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test missing strong typeless ksym
 in light skeleton
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add a test_ksyms_strong_typeless light skeleton and a
ksyms_btf/strong_typeless_lskel subtest referencing a nonexistent strong
typeless ksym. Light skeleton generation succeeds at build time even
though the symbol does not exist on the build host, and loading the
generated skeleton fails with -ENOENT on the target kernel.

Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 tools/testing/selftests/bpf/Makefile.skel     |  3 ++-
 .../selftests/bpf/prog_tests/ksyms_btf.c      | 19 +++++++++++++++++++
 .../bpf/progs/test_ksyms_strong_typeless.c    | 16 ++++++++++++++++
 3 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typ=
eless.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/self=
tests/bpf/Makefile.skel
index 334342928d01..1c639b089c99 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -35,7 +35,8 @@ LSKELS :=3D fexit_sleep.c trace_printk.c trace_vprintk.c =
map_ptr_kern.c 	\
 	core_kern.c core_kern_overflow.c test_ringbuf.c			\
 	test_ringbuf_n.c test_ringbuf_map_key.c test_ringbuf_write.c    \
 	test_ringbuf_overwrite.c callx_rodata.c many_progs.c		\
-	struct_ops_vmlinux.c struct_ops_mod.c
+	struct_ops_vmlinux.c struct_ops_mod.c				\
+	test_ksyms_strong_typeless.c
=20
 LSKELS_SIGNED :=3D fentry_test.c fexit_test.c atomics.c
=20
diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c b/tools/tes=
ting/selftests/bpf/prog_tests/ksyms_btf.c
index 1d7a2f1e0731..1bc3089f10fc 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
@@ -9,6 +9,7 @@
 #include "test_ksyms_weak.skel.h"
 #include "test_ksyms_weak.lskel.h"
 #include "test_ksyms_btf_write_check.skel.h"
+#include "test_ksyms_strong_typeless.lskel.h"
=20
 static int duration;
=20
@@ -138,6 +139,21 @@ static void test_weak_syms_lskel(void)
 	test_ksyms_weak_lskel__destroy(skel);
 }
=20
+static void test_strong_typeless_lskel(void)
+{
+	struct test_ksyms_strong_typeless_lskel *skel;
+	int err;
+
+	skel =3D test_ksyms_strong_typeless_lskel__open();
+	if (!ASSERT_OK_PTR(skel, "test_ksyms_strong_typeless_lskel__open"))
+		return;
+
+	err =3D test_ksyms_strong_typeless_lskel__load(skel);
+	ASSERT_EQ(err, -ENOENT, "strong_missing_ksym_load");
+
+	test_ksyms_strong_typeless_lskel__destroy(skel);
+}
+
 static void test_write_check(bool test_handler1)
 {
 	struct test_ksyms_btf_write_check *skel;
@@ -183,6 +199,9 @@ void test_ksyms_btf(void)
 	if (test__start_subtest("weak_ksyms_lskel"))
 		test_weak_syms_lskel();
=20
+	if (test__start_subtest("strong_typeless_lskel"))
+		test_strong_typeless_lskel();
+
 	if (test__start_subtest("write_check1"))
 		test_write_check(true);
=20
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c=
 b/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c
new file mode 100644
index 000000000000..e7f20cd34f0d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Google */
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+/* Strong typeless ksym that does not exist in the kernel. */
+extern const void bpf_nonexistent_strong_ksym __ksym;
+
+SEC("raw_tp/sys_enter")
+int handler(const void *ctx)
+{
+	return (int)(__u64)&bpf_nonexistent_strong_ksym;
+}
+
+char _license[] SEC("license") =3D "GPL";
--=20
2.56.1.987.g2ec0ab4260-goog


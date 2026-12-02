Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246525;
	b=CDl5/Fymuoy6LyZ/1tWVFhGql55rFajzEf6JvbFzG2GcD0d5f6+xUCMmb9dsTt0KxURz
	 OoTC0xgjn55AQiwrzthh894LIPTS7+uyOGe/wiiy/dWPBAJT7ZLVECFyX/tdlpFKhJouw
	 0FRFecBnM7NITqBzKjBG5n1oD+ktbdeioziFXDo67GgZcNK5hFl9fQWJZhyX3J1xCsDO1
	 FwmSO0sQVlhYiNJra06MqPTMM54o8i5fEYEFg52uFwmtugqfrFk6hd5/GUdFneCGVzdvS
	 5fh8VlGJlxW0lugVY41h1qCbGCw4l7aTAtH3aUauqfPBvOfiAYAptDy7f7unrSDIGvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
	b=GOWYHBvHZdyKflDq6h9bz+ciSsV1npLRVw1V8SjsAayNSp3VZEWGhOInDQpVtkjpey4Y
	 67uGzuAOcmfsfHeLfDcxLj0CZiq6OcQzARo6CFkd58eetLdOPq6T5JZrcHltu0ZvD2i83
	 KeOTdS5NDveD5Cmnay4L7Noh7OmdYmUgQ6CndUGyfwf+/kpDpDJLCMevMijLdgBKF6djD
	 FqGjgt+CyfqXLWavMBZ4jrjbx3CqKGaau6vxQ4AaJ/WDGx2DGwC37clCPHLYwuAk33DTq
	 P8Kw3+GPzlLhcKbGVaEkIbSSGREDLZplJ1cUldedk+Hlx0kHhlYjsAwZot0SgTkaE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOLKyDZA;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE92606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE92606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOLKyDZA
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a064f294cbso10770087b3a.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796246524; x=1796851324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=MOLKyDZAgrQo0O9yRgHvvpcBhgSG7lXx4MbNTUOhLCk7fvDWqRwdsXbntiJocrwG1d
         /gCtTGQm29hahVy+FD7+VuekgzfegQBKPvSi4aRD66rk+J4pz0sHPbqgbHHXJxrH43gP
         3LKgtt0y7rusLvP5B+J+mZzlHr3ZyEFOpHzYHBCz0TFK+AFzbVMCCPKyypoLfD+7MwSj
         a7T3VPOYSsnP+N7eNCmOIPcfpK1/+YlE2/erVEVsGtuz2IC2v1Dzmdd1pax8GOjR5jH2
         LPwUpyv4m863tRDQ7crsXMnbq4t6bFzzyD3gW5idKt5Lhf8jhjTpFlRlbtE6yslMmZUp
         aLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246524; x=1796851324;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=ovlOr8WQ/+9+8akrueX/gyr4NbLw2kdEN3uiD1tWikDW0EA8Uu5zXsU6cJcbyllvLy
         mccbwvaWaJF7i4UmXnKc+qtVKixa1Zv4c31GdnF59KwYd3AUPiu3764RlOCSuGIWkF8H
         AtLj8X/60Gly85u3VxqkeVt2HxqG/W0R5QYRQ4qDV+AoFWart1z2rg306EeZccdjIqTW
         QcR3SfN5I8V80+GEOl7+wtiy9y7RkmvF96tCbnQBJbIGq7A0SSEN1hD5HkD3gz50qpAt
         t+oSQjy9zp5CT/AtumDocYviCX2BNAnwMEa9wt3f2Bj69Q4rr6H63wo1HhU+W8Uwm0cz
         RwOg==
X-Forwarded-Encrypted: i=1; AL+hErHGXe/lYOIcgfk0OkdA1VlY6k0HVI0x0lqh4IIfYckfmL0Dx2Sdj+Ik6raoo9/uFbaYKPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z94risGB9CUeuv2qvQeXOEXfiqfG6e/+4eiSxES2svj24vOZpa7
	MkZ/zknKCqRKSznRElb7CdWqamR0Fhk5X8Nmh323LsvUbXzpCJrEpcggyQGzQKjcaWsyAPlSou7
	WDA==
X-Received: from pfnr23.prod.google.com ([2002:aa7:8457:0:b0:8c4:f2ec:cf28])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:2996:b0:89a:19ae:10e7
 with SMTP id d2e1a72fcca58-8c87cf29209mr37646002b3a.42.1796246523910; Wed, 02
 Dec 2026 13:22:03 -0800 (PST)
Date: Thu,  3 Dec 2026 08:21:51 +1100
In-Reply-To: <20261202212151.1288936-1-tweek@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202212151.1288936-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202212151.1288936-3-tweek@google.com>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Test missing strong typeless
 ksym in light skeleton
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


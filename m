Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227975;
	b=O6MZQSuO/9in2Vpa8WIrhmA9s/c7+SmyCUJp5eHdu4e+hG6ZfzUpGmuYyOeipuJCadAk
	 PvtAq6B96AL13bu8RvykLICXHGq0w6HSr9knG97BMdF9+8x6O2W8vDTQdqEvVsdKsr44/
	 fya01/gr7LzI7zrEGqEJeNOC8E1Cwuwt8qCLYrT9yoezlE2eHqD9S1ZZzb5amnz/mUJVl
	 N2JBQcimf1aAFxVYdZfvA0lQtLGgrSqoskocqGv9ch54uzXD7YDvNf4Qj6oh0iPwDapNu
	 9J6K2ipcycqHeler8+0CeLsRQLJKZkVzE3f5WidVtDCuLv38XlVSPRxXCIHygYlv1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DlOP0cJIYh5waiiBOMQeNWPzRpJseSzgipVbocsjuNc=;
	b=TuXLAGnLXx3hDqkEfGY41IkphfFA4iLsjelsIBVpOsnRrJz1RlUm2LfBkd4cw6XR8/IX
	 y1IDU9oCX/FWDhXCqwH0qGa8DFwDrILFIL8MUojU22X5P2lEhc8wJcE9tFShPGNe2TDVQ
	 xv83m6av5ScBXGPjURzjbh2fJ/zDS6wppTQq2WtgFvnxZG8iKtSWD1ji4vbDQEj9NOsKv
	 CaCIj/LGHsNoSPSkceMb8CYFus+JzpFeEZXQaxQMurV2MIZe1LDcBvicPufhMHckr5K1y
	 +ODoB4wA+e32UqvFW24zjJ+POp9xW79aS/uRSKeyPv97Gk5ZoVlRUdlh2V92XmYZilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS9JfkMQ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5472606A32C
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 19:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5472606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS9JfkMQ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1675333a91.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 11:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227974; x=1798832774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlOP0cJIYh5waiiBOMQeNWPzRpJseSzgipVbocsjuNc=;
        b=aS9JfkMQ053h3nuaXaAIfK+JeQVJKSrtKO99WKR02E3HtUvFJFTjiz1NeLZFd748pX
         nyVH44sHAp8Zc/tRufzhdR6ESqBU33LXvEnP7mvz4fIt4ssQ/2HkRgYPEZuqYQadcSID
         05SPNMblwSTXY5CWPll69fk/v0evAlieFHQrEH65CQp8wqOYg35fQ9rUmJJaGHq6wRRL
         WWwid314Iu/W3Nvc2wRhlZER66LVD3E3swKjA3LeTMSuihUIj9iI7Hp3jWqV8n+cYcBB
         MEqq9fGVo522br6aeM0YJ0qktQPwjwR67uv5UDi/YTqMx05D1vkhnR9UvemZrzY542tI
         yETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227974; x=1798832774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlOP0cJIYh5waiiBOMQeNWPzRpJseSzgipVbocsjuNc=;
        b=C3GiO+PPVDTdzkK4iBWSL+zBGOdwRLP+ucrJEGY+vffUkKAXnDsLfbGftG+v7VSPef
         UMKyR0mbSlE0gnzqXQyB4DVwXfGPs55x3ZCi4T2rwmWa+0tyd05J/Q1pxfVNnQ7qcdyu
         SQL1LCeJ/43IJuLae1/S4ziNk+D98de2K28ZkqnNJABZa/qkSMJ+AXvYYuDQQSgE89bL
         AHm8zL8KMQr6eT+EyYOBFmOG+6VFuHk5WRy041wmS+c/Jz9DRO/31A8yMevcL6Y3teFH
         LN3o9qBl0kC0HHXaksWxNjEDqxdkEDnJ4i402jj6JzxenFhHZcWI2FdBqvg5KyOsxv57
         V/jA==
X-Gm-Message-State: AB4q+uF680L67ZYA7HU3RcEqISvdC3GrSNZSfE4RFEGkjhn6v7h6EiNP
	pU6lMVHUcZKuao+CjPeqWrIZjp+tcGtsUxhPuzV2eiNSCL5DWoQZ+BRJ8QRf6Y/H
X-Gm-Gg: AZFdTZdLJGpfWy3uYau06x4pIr0hC2MVZTgCdL5i0yBw7Bxlu7D5cyZ3+wFoS0XiKFs
	zflojzm/hnvOa4dG9jvfgBdH4R2a9HJq6QFqM7HRP/v6TDtvucL0039HvyyEZR/SkdSDmxqFcmI
	zleweuGftirriwC1mlLE0yoOjR3lLW5lnfatLDCuhvuZPZmMmURJNd+vH0A38ZS5lckehDszugQ
	sGjRsku78iHG0LApWxfNh3ycbrC72pU5pD5OJYVA1V6qytBrhkj+d0CW9rx87DhFCFIdWYzbm9U
	sYKbCEAyHfaqcK2ASiZrx29dKjtD6YJj5tThitpxWTM3rJQ4aMk5IfZEZdifvNnNqGo2pXnBHHF
	Kh0WcwiumIEIWmRFOR9VDh94y/aaLWMI0K5Noy2hzzFEbRjj92/2HHplVjSIoXhDthE1ngNanO+
	c7BwfRuFkW9T4uD1kZ2W6MNn9eaoaf1LQdxrEP5ZGomaPyyOI8eS5Rpf8XLXRvcJnCEdOV/qnxO
	VXv6HnKzz/vAKKeS0rQVgE8aq4lu7Ar1UISbzTy0FhVgOI4WURAuHx6pbvEL/AErlj+y++uGtkW
	oE5Qd8mHLx8wgmWpBKoPq6jvPgAc+6pvquyIvWAVmmOv0SYM2M52qbjqRtA4uGEjUQR6VlM4qXH
	r94lidOykUymvUuYWOGewg4lvdOyEWA05DTkDLm6mNgFgKEkxXV3HD9Ao/A==
X-Received: by 2002:a17:90b:51:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3bbbb6b566dmr11713416a91.31.1798227974073;
        Fri, 25 Dec 2026 11:46:14 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm29101618a91.14.2026.12.25.11.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:46:13 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	martin.lau@linux.dev,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	a.s.protopopov@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test jump tables in linked objects
Date: Fri, 25 Dec 2026 11:44:32 -0800
Message-ID: <20261225194432.406225-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225194432.406225-1-priya13swarn@gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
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

Link two files, each with a switch in a program and one in a subprogram
in .text, and run the programs for every case of the switches. With
clang 22 and later and -mcpu=v4 each switch becomes a jump table; without
the previous patch the linked object fails to load with "invalid jump
table value". When the compiler cannot emit indirect jumps the test is
skipped.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 tools/testing/selftests/bpf/Makefile.skel     |   4 +-
 .../selftests/bpf/prog_tests/linked_gotox.c   |  64 ++++++++
 .../selftests/bpf/progs/linked_gotox1.c       | 153 ++++++++++++++++++
 .../selftests/bpf/progs/linked_gotox2.c       | 138 ++++++++++++++++
 4 files changed, 358 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/linked_gotox.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox1.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox2.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 84f12e9a008..8c9ef71c1e0 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -29,7 +29,8 @@ LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
 		test_usdt.skel.h tracing_multi.skel.h			\
 		tracing_multi_module.skel.h				\
 		tracing_multi_intersect.skel.h				\
-		tracing_multi_session.skel.h
+		tracing_multi_session.skel.h				\
+		linked_gotox.skel.h
 
 LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
 	core_kern.c core_kern_overflow.c test_ringbuf.c			\
@@ -51,6 +52,7 @@ linked_funcs.skel.h-deps := linked_funcs1.bpf.o linked_funcs2.bpf.o
 linked_vars.skel.h-deps := linked_vars1.bpf.o linked_vars2.bpf.o
 linked_maps.skel.h-deps := linked_maps1.bpf.o linked_maps2.bpf.o
 linked_arena.skel.h-deps := linked_arena1.bpf.o linked_arena2.bpf.o
+linked_gotox.skel.h-deps := linked_gotox1.bpf.o linked_gotox2.bpf.o
 # In the subskeleton case, we want the test_subskeleton_lib.subskel.h file
 # but that's created as a side-effect of the skel.h generation.
 test_subskeleton.skel.h-deps := test_subskeleton_lib2.bpf.o test_subskeleton_lib.bpf.o test_subskeleton.bpf.o
diff --git a/tools/testing/selftests/bpf/prog_tests/linked_gotox.c b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
new file mode 100644
index 00000000000..09f84602011
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
@@ -0,0 +1,64 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <test_progs.h>
+#include "linked_gotox.skel.h"
+
+struct jt_ctx {
+	__u64 x;
+	__u64 y;
+};
+
+/* What case x of switch n in progs/linked_gotox[12].c computes */
+static __u64 expected(__u64 x, __u64 y, int n)
+{
+	if (x >= 16)
+		return n;
+	switch (x % 4) {
+	case 0:
+		return y * (x + 3 + n);
+	case 1:
+		return y ^ (0x11 * x + n);
+	case 2:
+		return y + 31 * x + n;
+	default:
+		return y << (x % 5 + n);
+	}
+}
+
+static void run(struct bpf_program *prog, struct jt_ctx *ctx)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		    .ctx_in = ctx,
+		    .ctx_size_in = sizeof(*ctx),
+	);
+
+	ASSERT_OK(bpf_prog_test_run_opts(bpf_program__fd(prog), &topts), "test_run");
+}
+
+void test_linked_gotox(void)
+{
+	struct jt_ctx ctx = { .y = 0x1234 };
+	struct linked_gotox *skel;
+
+	skel = linked_gotox__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
+		return;
+
+	if (skel->data->skip) {
+		test__skip();
+		goto out;
+	}
+
+	for (ctx.x = 0; ctx.x <= 16; ctx.x++) {
+		run(skel->progs.jt_prog1, &ctx);
+		ASSERT_EQ(skel->bss->ret1, expected(ctx.x, ctx.y, 1), "ret1");
+		run(skel->progs.jt_sub_prog1, &ctx);
+		ASSERT_EQ(skel->bss->ret2, expected(ctx.x, ctx.y, 2), "ret2");
+		run(skel->progs.jt_prog2, &ctx);
+		ASSERT_EQ(skel->bss->ret3, expected(ctx.x, ctx.y, 3), "ret3");
+		run(skel->progs.jt_sub_prog2, &ctx);
+		ASSERT_EQ(skel->bss->ret4, expected(ctx.x, ctx.y, 4), "ret4");
+	}
+out:
+	linked_gotox__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/linked_gotox1.c b/tools/testing/selftests/bpf/progs/linked_gotox1.c
new file mode 100644
index 00000000000..bd007b60986
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/linked_gotox1.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+/*
+ * Each file has a switch in a program and one in a subprogram in .text. With
+ * clang >= 22 and -mcpu=v4 each becomes a jump table. When the two files are
+ * linked, the code of the second one comes after the code of the first one,
+ * so its jump tables have to be adjusted too.
+ */
+
+#ifdef __BPF_FEATURE_GOTOX
+__u64 skip SEC(".data") = 0;
+#else
+__u64 skip = 1;
+#endif
+
+__u64 ret1;
+__u64 ret2;
+
+struct jt_ctx {
+	__u64 x;
+	__u64 y;
+};
+
+static __noinline __u64 jt_sub1(__u64 x, __u64 y)
+{
+	__u64 r;
+
+	switch (x) {
+	case 0:
+		r = y * 5;
+		break;
+	case 1:
+		r = y ^ 19;
+		break;
+	case 2:
+		r = y + 64;
+		break;
+	case 3:
+		r = y << 5;
+		break;
+	case 4:
+		r = y * 9;
+		break;
+	case 5:
+		r = y ^ 87;
+		break;
+	case 6:
+		r = y + 188;
+		break;
+	case 7:
+		r = y << 4;
+		break;
+	case 8:
+		r = y * 13;
+		break;
+	case 9:
+		r = y ^ 155;
+		break;
+	case 10:
+		r = y + 312;
+		break;
+	case 11:
+		r = y << 3;
+		break;
+	case 12:
+		r = y * 17;
+		break;
+	case 13:
+		r = y ^ 223;
+		break;
+	case 14:
+		r = y + 436;
+		break;
+	case 15:
+		r = y << 2;
+		break;
+	default:
+		r = 2;
+		break;
+	}
+	return r;
+}
+
+SEC("syscall")
+int jt_prog1(struct jt_ctx *ctx)
+{
+	switch (ctx->x) {
+	case 0:
+		ret1 = ctx->y * 4;
+		break;
+	case 1:
+		ret1 = ctx->y ^ 18;
+		break;
+	case 2:
+		ret1 = ctx->y + 63;
+		break;
+	case 3:
+		ret1 = ctx->y << 4;
+		break;
+	case 4:
+		ret1 = ctx->y * 8;
+		break;
+	case 5:
+		ret1 = ctx->y ^ 86;
+		break;
+	case 6:
+		ret1 = ctx->y + 187;
+		break;
+	case 7:
+		ret1 = ctx->y << 3;
+		break;
+	case 8:
+		ret1 = ctx->y * 12;
+		break;
+	case 9:
+		ret1 = ctx->y ^ 154;
+		break;
+	case 10:
+		ret1 = ctx->y + 311;
+		break;
+	case 11:
+		ret1 = ctx->y << 2;
+		break;
+	case 12:
+		ret1 = ctx->y * 16;
+		break;
+	case 13:
+		ret1 = ctx->y ^ 222;
+		break;
+	case 14:
+		ret1 = ctx->y + 435;
+		break;
+	case 15:
+		ret1 = ctx->y << 1;
+		break;
+	default:
+		ret1 = 1;
+		break;
+	}
+	return 0;
+}
+
+SEC("syscall")
+int jt_sub_prog1(struct jt_ctx *ctx)
+{
+	ret2 = jt_sub1(ctx->x, ctx->y);
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/linked_gotox2.c b/tools/testing/selftests/bpf/progs/linked_gotox2.c
new file mode 100644
index 00000000000..9846c2251ea
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/linked_gotox2.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+__u64 ret3;
+__u64 ret4;
+
+struct jt_ctx {
+	__u64 x;
+	__u64 y;
+};
+
+static __noinline __u64 jt_sub2(__u64 x, __u64 y)
+{
+	__u64 r;
+
+	switch (x) {
+	case 0:
+		r = y * 7;
+		break;
+	case 1:
+		r = y ^ 21;
+		break;
+	case 2:
+		r = y + 66;
+		break;
+	case 3:
+		r = y << 7;
+		break;
+	case 4:
+		r = y * 11;
+		break;
+	case 5:
+		r = y ^ 89;
+		break;
+	case 6:
+		r = y + 190;
+		break;
+	case 7:
+		r = y << 6;
+		break;
+	case 8:
+		r = y * 15;
+		break;
+	case 9:
+		r = y ^ 157;
+		break;
+	case 10:
+		r = y + 314;
+		break;
+	case 11:
+		r = y << 5;
+		break;
+	case 12:
+		r = y * 19;
+		break;
+	case 13:
+		r = y ^ 225;
+		break;
+	case 14:
+		r = y + 438;
+		break;
+	case 15:
+		r = y << 4;
+		break;
+	default:
+		r = 4;
+		break;
+	}
+	return r;
+}
+
+SEC("syscall")
+int jt_prog2(struct jt_ctx *ctx)
+{
+	switch (ctx->x) {
+	case 0:
+		ret3 = ctx->y * 6;
+		break;
+	case 1:
+		ret3 = ctx->y ^ 20;
+		break;
+	case 2:
+		ret3 = ctx->y + 65;
+		break;
+	case 3:
+		ret3 = ctx->y << 6;
+		break;
+	case 4:
+		ret3 = ctx->y * 10;
+		break;
+	case 5:
+		ret3 = ctx->y ^ 88;
+		break;
+	case 6:
+		ret3 = ctx->y + 189;
+		break;
+	case 7:
+		ret3 = ctx->y << 5;
+		break;
+	case 8:
+		ret3 = ctx->y * 14;
+		break;
+	case 9:
+		ret3 = ctx->y ^ 156;
+		break;
+	case 10:
+		ret3 = ctx->y + 313;
+		break;
+	case 11:
+		ret3 = ctx->y << 4;
+		break;
+	case 12:
+		ret3 = ctx->y * 18;
+		break;
+	case 13:
+		ret3 = ctx->y ^ 224;
+		break;
+	case 14:
+		ret3 = ctx->y + 437;
+		break;
+	case 15:
+		ret3 = ctx->y << 3;
+		break;
+	default:
+		ret3 = 3;
+		break;
+	}
+	return 0;
+}
+
+SEC("syscall")
+int jt_sub_prog2(struct jt_ctx *ctx)
+{
+	ret4 = jt_sub2(ctx->x, ctx->y);
+	return 0;
+}
-- 
2.53.0


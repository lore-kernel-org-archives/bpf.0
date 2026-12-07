Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617020;
	b=l7Sw8dzcmrnQERlPiiZL3jba7Q4Dg/izsk/WzHTcoS7mfRUpIMBcqKbBelTzcHqxMGnZ
	 R1gDuNJHprdwbH0PTTm0PhSwzGEcVEJ1KofMK2nHeYYjG1ndMBjDY1Mk0lmLXGZFV190v
	 P3YIQ4ZmsW7g1O+dikXiTM98JGh5puvbE4HsteUxpYLxHUG4olKwX6lRjtBUJIXkNAh07
	 QLVHQ3nFo53agaYgXeyF9v586HTnkIZMlq+nG6kpwML6Joj0/iO+y7e0sirsmaAiLI43T
	 A/SdX5Z1HXofkOVaVy2QlTK0u2TTruz0Swq2uT8RCR0tesXeKIIAZdydVQ6C2HLwm4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ftC4f6+ou+CniS/eJSWNmLpRFA9rC2zeMhILPTQpdX4=;
	b=qyuCaB+CXM2c4NV+VpAh++tccG8eSpZv+3F2/eA0UFZiXkOlHPV++0jthCfekCWthD4C
	 Q8U/oHw3lbZI1mERwKPGoBfTdQEAYp+EQV1kXp2CyM0xFXtkVIUa5oLV+yheGGFLmFXT5
	 E1P9IGiMZPzWjJv29fnBdVXwZuqFMqUDnJbgMKeasH758ncQuE3zucZ/A6gQt8ngrQnQe
	 Wa2qBqeSPrlFwNxZazgbHu7/orPMIWLLSZaYj90Cwve7GZfqnfon6r/ohqxd+Mr0RsAUV
	 R6l8wWPA1kAV3uOqXZUqcI9+xXCmkYQR/klWCWsPrZnpsCjB79p6Iw406tF1sBHnGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=isqT3p43;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1B2606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 04:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=isqT3p43
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f048476ab9so23442895ad.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 20:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796617019; x=1797221819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftC4f6+ou+CniS/eJSWNmLpRFA9rC2zeMhILPTQpdX4=;
        b=isqT3p43CTx17uNUDWVwocMML2kLyMfYnGLnoD2kBkc8S8Y9LXFpUmtNJ7MU0JLk1S
         aPch6FhJCblKH0PvyZps6ppz3K4kRRRPYOWwWHkZ7b+V/NpFlFguXzoDCO5/k4k2LgUr
         xSZDF03l/YZeVQWj3KhFVuMY2dSoSCsNq/SWGrbYkQL/b93QFxB/a1Zv2UzwT1DwIDvi
         XGn10/dj9azySWq1J6oLKuTRUZJvOtqOUcQZSbY3d9SK2nAsPJ/kNOCTKP5mLQkhOREp
         8R5xd8ZyfrR+eleTHNj3fl0rp/P4K/ndIr4P0cP/PYZv721QYZPQjwAz65HHMYo1dDPM
         AF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617019; x=1797221819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftC4f6+ou+CniS/eJSWNmLpRFA9rC2zeMhILPTQpdX4=;
        b=gCFHf2owkYm0TjO41I3nl3lCGqo8J2Ap81TFHJk9+xyEs1OJR0S4/O6NG/gRq5FfvA
         uxhWtloU32wf8RWDw8tjPxqHA+d/JSvEVpBAS3QhcTuEHt0jvZD1zWycC5qdWP+IctC8
         L88KwF0xwOiTYb3JIIrhtFDlQmYo2R8O511AAnIRI7RhWBjz8W2/UV+KPIjlfKKtRgr9
         pwYQTsYchDGqpilvvr4k9a20bvK3wlOnY0VSRc1EWCzYWzFkJesrgEION2dJxc8pwDfu
         M6rBCvS2iWOhimQZFoktPEl8ej6ck7RDfx1E0doZlt3bCyZalYyH0AYj7UlWwg5LS1lv
         ZvgQ==
X-Gm-Message-State: AB4q+uGuRAog6UX2AUsWBgYKc9aiA2DqPEf/Q14SEXK26u82+EvjA0Ya
	eO98wBYydKZHt/zVaWOei0t5+m79kIDjoNA19nWlbthj13fJeHvX1sdyXSvHFA==
X-Gm-Gg: AZFdTZextcukgL5bM9uD383d6EafqHhRnKcVT81Sqtf8IydYqwR2QzZ6Kie+mpDtkcS
	QM9jgdspuO5DKLnIsT6fM9F5cA61PHdjsXo12uzeHHx0OTW57ULbdyU5I49JmEIgSezNYbx5Jtv
	W9ImyH3fvoJM9y8XRTlhexoOXS0stZOm5aYaSvDK7QvIGaNMiyOQYUMkL9uXIN/9bH/IdVb6YV/
	lIgpG2u1mH/Wd8sz/AdKmedTAUbJLkWCdBGOpudfZnGW+OWpg74mCeuB0T2c9/ELhTM3OMfF0Cp
	c3lZfZi4MvIzFPs5p7+PbNBtS1ryJK7khgLdFvFd+b1RSgGqwCulvn5l4uc4ScKTnT/1dlAfFAB
	Cm1Eg6l/SZPwwHwGZYNcrlxCbdB3p2JHTS6IEHK/zfetkM4xFBCWKN8FZqhzkEfD95pEEa71Csn
	un28QZLsVDs/6QGnQca7jKiDvwYO/3JjxxYpu9fY0pt+n8h4zh+gN9tcRlZY4xqPwhBIK/mA7Yh
	CukTzdN//oCmJaQTH4LcV02XTHe6qgQgfJSpM9nUfGnqrRctHB+s+5mpKhx/VE7wcTjhawJpAqw
	kTTktEkfxfKyFiI88Emxp5iLBvJJgj86Z1lWuv9eSULpP8suOTTDwwx78ego5hNb1oxFFN2gngD
	hEMTMpssrEzDv3EM4v9shrZBr7PEw+ha+VwTpe79YV1l7K+9akk6Q0xgYz8SyPWtXy4Ms/RWe0u
	M=
X-Received: by 2002:a17:90b:4c43:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b5e067d7camr9394133a91.34.1796617018297;
        Sun, 06 Dec 2026 20:16:58 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm20230569a91.17.2026.12.06.20.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:16:58 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test that a light skeleton binds the arena
Date: Mon,  7 Dec 2026 04:16:44 +0000
Message-ID: <20261207041644.1801926-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
References: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Load the programs of struct_ops_arena_autobind as a light skeleton. Check
that each of them gets the arena and no other map, and run the struct_ops
callback. Add a program that uses other maps to check map fds that the
loader stores into insns.

The loader doesn't mmap the arena, so set map_extra.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/Makefile.skel     |  2 +-
 .../bpf/prog_tests/test_struct_ops_arena.c    | 40 +++++++++++++++++++
 .../bpf/progs/struct_ops_arena_autobind.c     |  3 ++
 .../bpf/progs/struct_ops_arena_light.c        | 18 +++++++++
 4 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_arena_light.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index f1708da95e74..84f12e9a008f 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -35,7 +35,7 @@ LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
 	core_kern.c core_kern_overflow.c test_ringbuf.c			\
 	test_ringbuf_n.c test_ringbuf_map_key.c test_ringbuf_write.c    \
 	test_ringbuf_overwrite.c callx_rodata.c many_progs.c		\
-	struct_ops_vmlinux.c struct_ops_mod.c				\
+	struct_ops_vmlinux.c struct_ops_mod.c struct_ops_arena_light.c	\
 	test_ksyms_strong_typeless.c
 
 LSKELS_SIGNED := fentry_test.c fexit_test.c share_subprogs_signed.c atomics.c \
diff --git a/tools/testing/selftests/bpf/prog_tests/test_struct_ops_arena.c b/tools/testing/selftests/bpf/prog_tests/test_struct_ops_arena.c
index e53ec9d7f413..134dc5795a4a 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_struct_ops_arena.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_struct_ops_arena.c
@@ -14,6 +14,7 @@
 #include "struct_ops_arena_member_fail__write.skel.h"
 #include "struct_ops_arena_member_fail__no_arena.skel.h"
 #include "struct_ops_arena_autobind.skel.h"
+#include "struct_ops_arena_light.lskel.h"
 
 #if defined(__x86_64__) || defined(__aarch64__)
 /*
@@ -191,6 +192,43 @@ static void arena_autobind(void)
 	struct_ops_arena_autobind__destroy(skel);
 }
 
+/* The same binding by the loader of a light skeleton. */
+static void arena_autobind_lskel(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+	struct struct_ops_arena_light_lskel *skel;
+	struct bpf_prog_info prog_info = {};
+	struct bpf_map_info info = {};
+	__u32 len = sizeof(info);
+	int fd, key = 0, value = 0;
+
+	skel = struct_ops_arena_light_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "struct_ops_arena_light_lskel__open_and_load"))
+		return;
+
+	ASSERT_OK(bpf_map_get_info_by_fd(skel->maps.arena.map_fd, &info, &len), "arena_info");
+	assert_prog_map(skel->progs.test_arena_cb.prog_fd, info.id, "test_arena_cb");
+	assert_prog_map(skel->progs.unrelated.prog_fd, info.id, "unrelated");
+	assert_prog_map(skel->progs.trigger.prog_fd, info.id, "trigger");
+
+	fd = skel->progs.other_maps.prog_fd;
+	len = sizeof(prog_info);
+	ASSERT_OK(bpf_prog_get_info_by_fd(fd, &prog_info, &len), "prog_info");
+	ASSERT_EQ(prog_info.nr_map_ids, 3, "arena_array_bss");
+	skel->bss->value = 42;
+	ASSERT_OK(bpf_prog_test_run_opts(fd, &topts), "other_maps");
+	ASSERT_OK(bpf_map_lookup_elem(skel->maps.array.map_fd, &key, &value), "array_lookup");
+	ASSERT_EQ(value, 42, "array_value");
+
+	fd = struct_ops_arena_light_lskel__testmod_arena_autobind__attach(skel);
+	if (!ASSERT_OK_FD(fd, "attach"))
+		goto out;
+	ASSERT_OK(bpf_prog_test_run_opts(skel->progs.trigger.prog_fd, &topts), "test_run");
+	ASSERT_EQ(topts.retval, 0, "trigger_retval");
+out:
+	struct_ops_arena_light_lskel__destroy(skel);
+}
+
 /*
  * The same binding through bpf_object__prepare() and bpf_program__clone(),
  * the arena takes slot 0 of a continuous fd_array, next to the module BTF
@@ -353,6 +391,8 @@ void serial_test_struct_ops_arena(void)
 	}
 	if (test__start_subtest("arena_autobind"))
 		arena_autobind();
+	if (test__start_subtest("arena_autobind_lskel"))
+		arena_autobind_lskel();
 	if (test__start_subtest("arena_autobind_clone"))
 		arena_autobind_clone();
 	if (test__start_subtest("arena_autobind_manual"))
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_arena_autobind.c b/tools/testing/selftests/bpf/progs/struct_ops_arena_autobind.c
index 3455ca9e2d47..47dab91b9d79 100644
--- a/tools/testing/selftests/bpf/progs/struct_ops_arena_autobind.c
+++ b/tools/testing/selftests/bpf/progs/struct_ops_arena_autobind.c
@@ -15,6 +15,9 @@ struct {
 	__uint(type, BPF_MAP_TYPE_ARENA);
 	__uint(map_flags, BPF_F_MMAPABLE);
 	__uint(max_entries, 1);
+#ifdef ARENA_VM_START
+	__ulong(map_extra, ARENA_VM_START);
+#endif
 } arena SEC(".maps");
 
 /*
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_arena_light.c b/tools/testing/selftests/bpf/progs/struct_ops_arena_light.c
new file mode 100644
index 000000000000..7c8dfaa96719
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_arena_light.c
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0
+#define ARENA_VM_START (1ull << 32)
+#include "struct_ops_arena_autobind.c"
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, int);
+} array SEC(".maps");
+
+int key, value;
+
+SEC("syscall")
+int other_maps(void *ctx)
+{
+	return bpf_map_update_elem(&array, &key, &value, BPF_ANY);
+}

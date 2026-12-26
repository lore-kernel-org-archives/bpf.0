Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291331;
	b=am1fHIBbMY0zGVu7biuaI2fl4DnqOTe+7GoMTKhHzXnFBB4UhcXvdEKYAksDBMmFEzRh
	 6KxVB0t/s0bTZ+0ffhqQpa/AhONJzZCOI8XLgnhU5xhlP+2Io4LZO3422a8kNZnVfMwht
	 f/ufJxI6erRo9TmGHbm8zDiRomfPJGDO/YUaxVTTYuo6wXFa1abpNmQYUOe1iEzKXwSwx
	 oKAOcyDsEddDu0/GMBNkqTUeU4EI4K2ifGlg0N58pct4M7ydNQQpwCsymDjMkNws9Y6TP
	 UUq9sRPiR0zIUPtH+HZsn/LMM3MeEpp4sK/njSffJ7DWtYJ/PeSjc+L5oCdYij/288A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=03NBddAaZhM9LRJPvMHBUGnbxZKJG22MkFGkHSUL+5A=;
	b=amksBlUJY+w/XLk0viBKThLaDUhfyoNiwmEzHJtFWAg7itLeP/tpa4+JKD4zZxfNr/FW
	 GE8RDsiG5ZIBqBG4dlWzoNI/Z/79DAhwJD1hb5UJzPw58DoDLzo9xBs9/x+WGi4NjPsAA
	 w/bMhSFNTvRXFBuUH0Y5Vh91cy7yrLC8cWFhO/koE5C80oQluopvxnEOJy7k3N+uWGeTv
	 qzY9sCdDNlFFnXcOVzqYcImGTg3F5ioEyjbFjwnKcm/8eVSEUAA0bilEl7FkoTdfTdCn2
	 qilIukei8GdaKcQmujw8PZVczWEgFK3DuyYhAoghL4BkzVeq+9RV40Dm4lLFqgntgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=0996q0IV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3A7606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=0996q0IV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2535387f8f.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291328; x=1798896128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03NBddAaZhM9LRJPvMHBUGnbxZKJG22MkFGkHSUL+5A=;
        b=0996q0IVfL4MM4/MhIcCuEmFN0H0HZ8Ms8TQAUMdjOt7LYKbHfHoI2qtlzNw1Y56o2
         Esi/skdEw25tJWFFh/x6PwyDM0lHFkvz+9B3OMkfrB8kYPbzuvJifbNKTzjpfW/nSeAY
         1E9iYZQ0VWtBtK5H0QCu3RfgEdjNTfVJaWHNOw8P7EhvpuyboO69IsFkxjleCCESFgzD
         CGli9XaaBMab7HqS/hn+ESBFKDuzCgbDAzD2aUN5PL+R2NsjitzDfJ/aJbFkdGQ/6qnm
         nvpe4lY/I8XaJn6aBTQ40NaDkVikSfZ+mCcx9HKVDShNqbylVD8VJfgDbzTW6iSk9lpK
         FAtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291328; x=1798896128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03NBddAaZhM9LRJPvMHBUGnbxZKJG22MkFGkHSUL+5A=;
        b=tQaL9KRwPaS4bxpanYDtkIyHac8lB/KQ8h2WzuuKcNmUfMXkFvyfQi1JQ5lbvGNfNG
         kBN7i2OgvSzWbJB4EtfyNMRwM0cMc3hSxl+P1VEQvlydow9TkM1+H0Pn6TyCELvQbJ3b
         TciwyPf1EIrbFYsixcEiI1bbtUWjAcOiEZNUvgQzPZscbp3koL2tT0FJY2/HAe/cHmcD
         kTc8/iDU+HNEaUGfFH+ypJm0ilYVbYa9XEMLTg05LUD/JgohZBo/8nY7JAv1Y9h1anTe
         U5MLqEVhBtJY39/QIKa28mH8sKcsAJSIMfv0VD14ZOprfVyHTNu9nkegxbkwUArFS+o9
         nyaw==
X-Gm-Message-State: AB4q+uGp6sXg8YXvP/MRogUIVS1IKkYJ3tKxPLRL+fkA3gKCJh7FEGXb
	i6PWlIjlLqFFwD9GmpW8T315/Q61ybHhS5GQqxbtdCQiWcZWTPh6j62D+Qr/h1XzdmwrH3oHxiB
	9b4icvRnblFU=
X-Gm-Gg: AZFdTZeX6zJTVw9vtkFt099No1JyJeYjQR80x9p/Nvoe49bHaYWoRaBoVK6czSw+Zgp
	xN9nQ0Wmg1VAwmymG3QhiBhmg6KoCEjbNimoR2/pQTIHTyOTt6aHTUnH3PiWWeYASB7iwen0UP1
	vns7YTRt9avP7tedvWzR5IsZZPE6oJnzZzhWua/IYlWaKVJ7u8pgrNfIIMUigFChTC0T3M42sHa
	aYYfI9XwH7atIN+8LtIOTunNW5ycPWuBXnV0D/HNIp3AwMA+gRFABlrFQSg+ziHssJShSX0bWi/
	qNxeqB76zn1/xwHDfuffTHXCfL8fqqn1v3ioEOGUVw942G42U7g+ojoRXIe0V3vNt4xuxsAi8xw
	D2ZzASqF9Ow8AguDoFWYBmSSOzfqZdkA17g51P7jGLIOeHAHfp9ka6IyEB+5qYT2LjZInSVCKef
	SdomgXAEdmdsgryutXh/B3AINO0lTLVCVFsJFVhtDjTBy95HaSt0JgcSUYvPSwHiUyFl8Iw7hzl
	d4aZitQz5XehSlrUIu88Na7rl/GjaJ4o6lj92i94WLLxYVa2tbmBNI7G2AtxLpKGplEJzwQG2VD
	WmH3OPEzeaERzs/RR/UKnzolsXcIeENBkeBJ0w5z+N+RdIn4k5ZDjd5AuckLGYbopm4gmKZZ2vT
	eQ79DzPq7mM7LyfsImxb5VgEK2xSVLkvC0uv95PPSIO3GF4JQ+xYpphYUGkalfcEybwLZxTcYJc
	dhCiia7qZSDcfTM2mKUvoUXV0qbrGwIWxDr6QokIoJpCzgjuForxeiPf019rwwD93bevhB4IAPU
	95ySVoBdjJ7xt91tq1WKREoljkfic/xw5OXwLVAthGSxsyq
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr235481965e9.14.1798291326220;
        Sat, 26 Dec 2026 05:22:06 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.22.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:22:04 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next v2 14/15] selftests/bpf: Test sizes and loops that depend on the packet length
Date: Sat, 26 Dec 2026 14:21:25 +0100
Message-ID: <20261226132126.95296-15-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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

verifier_pkt_len.c: offset + size against data_end, sizes from data_end,
pointers that a size moves, and the forms that compilers make of them.
verifier_pkt_change.c: each helper that can move the packet and
bpf_xdp_pull_data(), also in a callee and in a callback, writes through a
dynptr, and a tail call.
verifier_pkt_loop.c: loops that stop at data_end, and loops over the packet
and the metadata in which the checked range of a pointer gets smaller.
verifier_pkt_args.c: kfuncs, global functions and other consumers of the
proof, sums with too many terms, and programs without CAP_PERFMON.
verifier_related_sizes.c: the same relations for the stack and map values,
also with a lock behind the buffer.
verifier_gotox.c: a helper that reads a part of a jump table.
verifier_equations.c: a fill of 64 bits over a spill of 32, where the
equations know only the low half.
pkt_jmp32.c: pairs of programs that share a function with a 32-bit jump,
and 32-bit jumps that must stay as they are.

Most programs come in two forms. The one with _bad at the end of its name
is wrong by one byte or lacks one check, and must be refused. A few of
these are safe, but go over a limit of the verifier.

Some tests also have a pattern for the number of insns. Without the rule
that they are for they would end the same way, only much later. This
includes two tests that are there today, two_strides_bad and
second_choice_bad.

GCC unrolls all loops for BPF by default, and it can compute the value of a
pointer after a loop from data_end. With GCC 16.2.1 in the CI, 11 correct
programs of verifier_pkt_loop.c are refused then: arithmetic with data_end
is not allowed, or the loop gets several entries that the verifier follows
one by one. So most C loops of this file, 58 of the 105 subtests, are
skipped with GCC. 43 correct programs were tried with GCC 16.2.0 and
-fno-unroll-loops -fno-unroll-all-loops -fno-tree-scev-cprop, and all load,
also with GCC trunk. crc32 and the eight loops in which the checked range
gets smaller were not tried with GCC.

On LoongArch a loop that only data_end stops is still refused, see "bpf:
Track the length of the packet in the equations". The tests that need such
a loop, or another offset of 64K or more, have __skip_without_far_pkt_ptr
and are skipped there. Nothing was run on LoongArch. With its limit in the
x86 kernel, no other test of these files fails.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 .../selftests/bpf/prog_tests/pkt_jmp32.c      |  69 ++
 .../selftests/bpf/prog_tests/verifier.c       |  10 +
 tools/testing/selftests/bpf/progs/bpf_misc.h  |  10 +
 .../selftests/bpf/progs/pkt_jmp32_shared.c    | 218 +++++
 .../selftests/bpf/progs/verifier_equations.c  |  25 +-
 .../selftests/bpf/progs/verifier_gotox.c      |  43 +
 .../selftests/bpf/progs/verifier_partition.c  |   2 +
 .../selftests/bpf/progs/verifier_pkt_args.c   | 336 ++++++++
 .../selftests/bpf/progs/verifier_pkt_change.c | 262 ++++++
 .../selftests/bpf/progs/verifier_pkt_len.c    | 724 +++++++++++++++++
 .../selftests/bpf/progs/verifier_pkt_loop.c   | 766 ++++++++++++++++++
 .../bpf/progs/verifier_related_sizes.c        | 463 +++++++++++
 12 files changed, 2927 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c
 create mode 100644 tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_args.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_change.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_len.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_related_sizes.c

diff --git a/tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c b/tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c
new file mode 100644
index 0000000000..5b819044b7
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/pkt_jmp32.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <network_helpers.h>
+#include "pkt_jmp32_shared.skel.h"
+
+/* The class of the only jump of the program that compares two registers */
+static int jump_class(const struct bpf_program *prog, __u8 op)
+{
+	struct bpf_insn *insns = NULL;
+	int class = -ENOENT;
+	__u32 i, cnt = 0;
+
+	if (!ASSERT_OK(get_xlated_program(bpf_program__fd(prog), &insns, &cnt), "xlated"))
+		return -EINVAL;
+	for (i = 0; i < cnt; i++)
+		if (BPF_OP(insns[i].code) == op && BPF_SRC(insns[i].code) == BPF_X &&
+		    (BPF_CLASS(insns[i].code) == BPF_JMP || BPF_CLASS(insns[i].code) == BPF_JMP32))
+			class = BPF_CLASS(insns[i].code);
+	free(insns);
+	return class;
+}
+
+static int shared_loads, failed_shared_loads, unsupported_shared_loads;
+static libbpf_print_fn_t old_print;
+
+static int count_shared_loads(enum libbpf_print_level level, const char *fmt, va_list args)
+{
+	va_list copy;
+	char msg[256];
+
+	if (!strstr(fmt, "load with %u entries"))
+		return old_print(level, fmt, args);
+	va_copy(copy, args);
+	vsnprintf(msg, sizeof(msg), fmt, copy);
+	va_end(copy);
+	shared_loads++;
+	failed_shared_loads += !!strstr(msg, "entries: -");
+	unsupported_shared_loads += !!strstr(msg, "entries: -EOPNOTSUPP");
+	return old_print(level, fmt, args);
+}
+
+/*
+ * A 32-bit jump that compares packet pointers becomes a 64-bit jump. Two programs share one, and
+ * for the second it compares numbers. The first must not end up with the 32-bit jump, so they are
+ * loaded one by one. The other three pairs can be loaded together.
+ */
+void test_pkt_jmp32(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts, .data_in = &pkt_v4, .data_size_in = sizeof(pkt_v4));
+	struct pkt_jmp32_shared *skel;
+
+	old_print = libbpf_set_print(count_shared_loads);
+	skel = pkt_jmp32_shared__open_and_load();
+	libbpf_set_print(old_print);
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	ASSERT_EQ(shared_loads, 4, "shared loads");
+	/* not every JIT can load programs together, then all of them are loaded one by one */
+	if (unsupported_shared_loads != shared_loads)
+		ASSERT_EQ(failed_shared_loads, 1, "failed shared loads");
+	ASSERT_EQ(jump_class(skel->progs.with_packet, BPF_JGT), BPF_JMP, "jump with pointers");
+	ASSERT_EQ(jump_class(skel->progs.with_numbers, BPF_JGT), BPF_JMP32, "jump with numbers");
+	ASSERT_EQ(jump_class(skel->progs.one_pointer, BPF_JGT), BPF_JMP32, "one pointer");
+	ASSERT_EQ(jump_class(skel->progs.common_bits, BPF_JSET), BPF_JMP32, "jset");
+	/* the program that shares the jump and comes later must not change it */
+	ASSERT_OK(bpf_prog_test_run_opts(bpf_program__fd(skel->progs.numbers_first), &opts), "run");
+	ASSERT_EQ(opts.retval, 1, "retval");
+	pkt_jmp32_shared__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 09c800acca..d75387b612 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -120,6 +120,10 @@
 #include "verifier_no_limits.skel.h"
 #include "verifier_patch_list.skel.h"
 #include "verifier_percpu_addr.skel.h"
+#include "verifier_pkt_args.skel.h"
+#include "verifier_pkt_change.skel.h"
+#include "verifier_pkt_len.skel.h"
+#include "verifier_pkt_loop.skel.h"
 #include "verifier_precision.skel.h"
 #include "verifier_prevent_map_lookup.skel.h"
 #include "verifier_private_stack.skel.h"
@@ -131,6 +135,7 @@
 #include "verifier_reg_equal.skel.h"
 #include "verifier_ref_tracking.skel.h"
 #include "verifier_regalloc.skel.h"
+#include "verifier_related_sizes.skel.h"
 #include "verifier_ringbuf.skel.h"
 #include "verifier_runtime_jit.skel.h"
 #include "verifier_scalar_ids.skel.h"
@@ -383,6 +388,10 @@ void serial_test_verifier_patch_list(void)
 	sysctl_set_or_fail(harden, NULL, old);
 }
 void test_verifier_percpu_addr(void)          { RUN(verifier_percpu_addr); }
+void test_verifier_pkt_args(void)             { RUN_TESTS(verifier_pkt_args); }
+void test_verifier_pkt_change(void)           { RUN(verifier_pkt_change); }
+void test_verifier_pkt_len(void)              { RUN(verifier_pkt_len); }
+void test_verifier_pkt_loop(void)             { RUN(verifier_pkt_loop); }
 void test_verifier_precision(void)            { RUN(verifier_precision); }
 void test_verifier_prevent_map_lookup(void)   { RUN(verifier_prevent_map_lookup); }
 void test_verifier_private_stack(void)        { RUN(verifier_private_stack); }
@@ -394,6 +403,7 @@ void test_verifier_raw_tp_writable(void)      { RUN(verifier_raw_tp_writable); }
 void test_verifier_reg_equal(void)            { RUN(verifier_reg_equal); }
 void test_verifier_ref_tracking(void)         { RUN(verifier_ref_tracking); }
 void test_verifier_regalloc(void)             { RUN(verifier_regalloc); }
+void test_verifier_related_sizes(void)        { RUN(verifier_related_sizes); }
 void test_verifier_ringbuf(void)              { RUN(verifier_ringbuf); }
 void test_verifier_runtime_jit(void)          { RUN(verifier_runtime_jit); }
 void test_verifier_scalar_ids(void)           { RUN(verifier_scalar_ids); }
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index e0f7623fa4..d341798fff 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -126,6 +126,11 @@
  *                   __skip() when the compiler does not support the arena
  *                   address space, nothing otherwise.
  *
+ * __skip_without_far_pkt_ptr
+ *                   __skip() when no jump tells anything about a packet pointer
+ *                   that can be 64K or more behind the start of the packet, see
+ *                   MAX_PKT_PTR_OFF. Nothing otherwise.
+ *
  * __log_level       Log level to use for the program, numeric value expected.
  *
  * __flag            Adds one flag use for the program, the following values are valid:
@@ -171,6 +176,11 @@
 #else
 #define __skip_without_arena	__skip("compiler does not support the arena address space")
 #endif
+#ifdef __TARGET_ARCH_loongarch
+#define __skip_without_far_pkt_ptr	__skip("a packet pointer counts only up to 64K")
+#else
+#define __skip_without_far_pkt_ptr
+#endif
 #define __msg_unpriv(msg)	__test_tag("test_expect_msg_unpriv=" msg)
 #define __not_msg_unpriv(msg)	__test_tag("test_expect_not_msg_unpriv=" msg)
 #define __msg_next_unpriv(msg)	__test_tag("test_expect_msg_next_unpriv=" msg)
diff --git a/tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c b/tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c
new file mode 100644
index 0000000000..e8d2cad55d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/pkt_jmp32_shared.c
@@ -0,0 +1,218 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pairs of programs that call the same function. libbpf tries to load each pair with one copy of
+ * it. The last two programs share nothing.
+ */
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+static __used __naked int last_byte_of_header(void)
+{
+	asm volatile ("				\
+	r4 = r1;				\
+	r4 += 14;				\
+	if w4 > w2 goto 1f;			\
+	if r3 == 0 goto 1f;			\
+	r0 = *(u8 *)(r1 + 13);			\
+	exit;					\
+1:	r0 = 0;					\
+	exit;					\
+"	::: __clobber_all);
+}
+
+SEC("tc")
+__naked int with_packet(void)
+{
+	asm volatile ("				\
+	r2 = *(u32 *)(r1 + %[data_end]);	\
+	r1 = *(u32 *)(r1 + %[data]);		\
+	r3 = 1;					\
+	call last_byte_of_header;		\
+	r0 = 0;					\
+	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(data_end, offsetof(struct __sk_buff, data_end))
+	: __clobber_all);
+}
+
+SEC("tc")
+__naked int with_numbers(void)
+{
+	asm volatile ("				\
+	r1 = *(u32 *)(r1 + %[len]);		\
+	r2 = 100;				\
+	r3 = 0;					\
+	call last_byte_of_header;		\
+	r0 = 0;					\
+	exit;					\
+"	:
+	: __imm_const(len, offsetof(struct __sk_buff, len))
+	: __clobber_all);
+}
+
+static __used __naked int compare_if_r3(void)
+{
+	asm volatile ("				\
+	r0 = 0;					\
+	if r3 == 0 goto 1f;			\
+	if w1 > w2 goto 1f;			\
+	r0 = 1;					\
+1:	exit;					\
+"	::: __clobber_all);
+}
+
+SEC("tc")
+__naked int skips_jump(void)
+{
+	asm volatile ("				\
+	r1 = 0;					\
+	r2 = 0;					\
+	r3 = 0;					\
+	call compare_if_r3;			\
+	r0 = 0;					\
+	exit;					\
+"	::: __clobber_all);
+}
+
+/* The jump gets 64 bits, and then it has to be a 32-bit jump again. Nothing is proven with it. */
+SEC("tc")
+__naked int packet_then_numbers(void)
+{
+	asm volatile ("				\
+	r6 = r1;				\
+	r2 = *(u32 *)(r6 + %[data_end]);	\
+	r1 = *(u32 *)(r6 + %[data]);		\
+	r3 = 1;					\
+	call compare_if_r3;			\
+	r1 = *(u32 *)(r6 + %[len]);		\
+	r2 = 100;				\
+	r3 = 1;					\
+	call compare_if_r3;			\
+	r0 = 0;					\
+	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(data_end, offsetof(struct __sk_buff, data_end)),
+	  __imm_const(len, offsetof(struct __sk_buff, len))
+	: __clobber_all);
+}
+
+static __used __naked int compare_only(void)
+{
+	asm volatile ("				\
+	r0 = 0;					\
+	if w1 > w2 goto 1f;			\
+	r0 = 1;					\
+1:	exit;					\
+"	::: __clobber_all);
+}
+
+/* Returns 1: the lower halves are 0 and 5. With a 64-bit jump it would return 0. */
+SEC("tc")
+__naked int numbers_first(void)
+{
+	asm volatile ("				\
+	r1 = 1;					\
+	r1 <<= 32;				\
+	r2 = 5;					\
+	call compare_only;			\
+	exit;					\
+"	::: __clobber_all);
+}
+
+/* Nothing needs the 64-bit jump here, so both can be loaded together with the 32-bit one */
+SEC("tc")
+__naked int packet_second(void)
+{
+	asm volatile ("				\
+	r2 = *(u32 *)(r1 + %[data_end]);	\
+	r1 = *(u32 *)(r1 + %[data]);		\
+	call compare_only;			\
+	r0 = 0;					\
+	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(data_end, offsetof(struct __sk_buff, data_end))
+	: __clobber_all);
+}
+
+static __used __naked int read_if_r3(void)
+{
+	asm volatile ("				\
+	r0 = 0;					\
+	if r3 == 0 goto 1f;			\
+	r4 = r1;				\
+	r4 += 14;				\
+	if w4 > w2 goto 1f;			\
+	r0 = *(u8 *)(r1 + 13);			\
+1:	exit;					\
+"	::: __clobber_all);
+}
+
+SEC("tc")
+__naked int skips_read(void)
+{
+	asm volatile ("				\
+	r1 = 0;					\
+	r2 = 0;					\
+	r3 = 0;					\
+	call read_if_r3;			\
+	r0 = 0;					\
+	exit;					\
+"	::: __clobber_all);
+}
+
+/* The program before it did not get to the jump, so it can still get 64 bits */
+SEC("tc")
+__naked int reads_second(void)
+{
+	asm volatile ("				\
+	r2 = *(u32 *)(r1 + %[data_end]);	\
+	r1 = *(u32 *)(r1 + %[data]);		\
+	r3 = 1;					\
+	call read_if_r3;			\
+	r0 = 0;					\
+	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(data_end, offsetof(struct __sk_buff, data_end))
+	: __clobber_all);
+}
+
+/* A packet pointer and a number: the lower halves are compared, and it stays a 32-bit jump */
+SEC("tc")
+__naked int one_pointer(void)
+{
+	asm volatile ("				\
+	r2 = *(u32 *)(r1 + %[len]);		\
+	r1 = *(u32 *)(r1 + %[data]);		\
+	r0 = 0;					\
+	if w1 > w2 goto 1f;			\
+	r0 = 1;					\
+1:	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(len, offsetof(struct __sk_buff, len))
+	: __clobber_all);
+}
+
+/* Not a test of the order, the upper halves would change it */
+SEC("tc")
+__naked int common_bits(void)
+{
+	asm volatile ("				\
+	r2 = *(u32 *)(r1 + %[data_end]);	\
+	r1 = *(u32 *)(r1 + %[data]);		\
+	r0 = 0;					\
+	if w1 & w2 goto 1f;			\
+	r0 = 1;					\
+1:	exit;					\
+"	:
+	: __imm_const(data, offsetof(struct __sk_buff, data)),
+	  __imm_const(data_end, offsetof(struct __sk_buff, data_end))
+	: __clobber_all);
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_equations.c b/tools/testing/selftests/bpf/progs/verifier_equations.c
index 21a30e6c9b..e7b0d12b64 100644
--- a/tools/testing/selftests/bpf/progs/verifier_equations.c
+++ b/tools/testing/selftests/bpf/progs/verifier_equations.c
@@ -1273,7 +1273,7 @@ __naked void name(void)							\
 }
 
 TWO_STRIDES(two_strides, __success __log_level(4) __msg("processed {{[0-9]{2} }}insns"), 15)
-TWO_STRIDES(two_strides_bad, BAD_PKT, 16)
+TWO_STRIDES(two_strides_bad, BAD_PKT __log_level(4) __msg("processed {{[0-9]{1,4} }}insns"), 16)
 
 #ifdef SPEC_V1
 #define BARRIER_AT_CALL __xlated_unpriv("nospec") __xlated_unpriv("call")
@@ -1585,4 +1585,27 @@ __naked void rest_of_packet_bad(void)
 	: __clobber_all);
 }
 
+/*
+ * A fill of 64 bits over a spill of 32: the half at r10 - 32 is 5, the equations show it, and the
+ * other half is unknown. So the index is not 5. A fill of 32 bits gives 5.
+ */
+#define SPILL_HALF(half)						\
+	"call %[bpf_ktime_get_ns];"					\
+	"*(u32 *)(r10 - 28) = r0;"					\
+	half
+#define SUM_IS_5							\
+	"w6 = w6; r2 = r6; r2 += 5; r3 = r6; w2 -= w3;"			\
+	"*(u32 *)(r10 - 32) = r2;"
+/* the jump is behind the spill and shows the number in the slot too */
+#define JUMP_SHOWS_5							\
+	"w6 = w6; *(u32 *)(r10 - 32) = r6; if r6 != 5 goto 9f;"
+/* a big endian kernel knows no bound of r7 here and has another message for it */
+#define BAD_SUM __failure __msg("fp pointer")
+ONE_TEST(fill_of_half, __success, 6, SPILL_HALF(SUM_IS_5) "r7 = *(u32 *)(r10 - 32);")
+ONE_TEST(fill_of_half_bad, BAD_WRITE, 5, SPILL_HALF(SUM_IS_5) "r7 = *(u32 *)(r10 - 32);")
+ONE_TEST(fill_of_both_halves_bad, BAD_SUM, 6, SPILL_HALF(SUM_IS_5) "r7 = *(u64 *)(r10 - 32);")
+ONE_TEST(late_fill_of_half, __success, 6, SPILL_HALF(JUMP_SHOWS_5) "r7 = *(u32 *)(r10 - 32);")
+ONE_TEST(late_fill_of_both_halves_bad, BAD_SUM, 6,
+	 SPILL_HALF(JUMP_SHOWS_5) "r7 = *(u64 *)(r10 - 32);")
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_gotox.c b/tools/testing/selftests/bpf/progs/verifier_gotox.c
index 3d1ff7078a..f7883869be 100644
--- a/tools/testing/selftests/bpf/progs/verifier_gotox.c
+++ b/tools/testing/selftests/bpf/progs/verifier_gotox.c
@@ -588,6 +588,49 @@ nop_%=:								\
 	: __clobber_all);
 }
 
+/* Helpers can read a jump table, @size bytes in all. It has 8 bytes for each target. */
+#define READ_TABLE(name, verdict, targets, size, more)			\
+	SEC("tc")							\
+	verdict								\
+	__naked void name(void)						\
+	{								\
+		asm volatile ("						\
+		.pushsection .jumptables,\"\",@progbits;		\
+	jt0_%=:								\
+		.rept " #targets ";					\
+		.quad ret0_%= - tc;					\
+		.endr;							\
+		.size jt0_%=, " #size ";				\
+		.global jt0_%=;						\
+		.popsection;						\
+									\
+		call %[bpf_get_prandom_u32];				\
+		r6 = r0;						\
+		r6 &= 0xff;						\
+		if r6 > " #size " goto ret0_%=;				\
+		r2 = " #size ";						\
+		r2 -= r6;						\
+		r2 += " #more ";					\
+		r1 = jt0_%= ll;						\
+		r1 += r6;						\
+		r3 = 0;							\
+		r4 = 0;							\
+		r5 = 0;							\
+		call %[bpf_csum_diff];					\
+		ret0_%=:						\
+		r0 = 0;							\
+		exit;							\
+	"	:							\
+		: __imm(bpf_get_prandom_u32), __imm(bpf_csum_diff)	\
+		: __clobber_all);					\
+	}
+
+#define BAD_TABLE __failure __msg("invalid access to map value")
+READ_TABLE(read_table_of_1, __success, 1, 8, 0)
+READ_TABLE(read_table_of_1_bad, BAD_TABLE, 1, 8, 1)
+READ_TABLE(read_table_of_3, __success, 3, 24, 0)
+READ_TABLE(read_table_of_3_bad, BAD_TABLE, 3, 24, 1)
+
 #endif /* gotox: x86, arm64, powerpc, riscv64 */
 
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_partition.c b/tools/testing/selftests/bpf/progs/verifier_partition.c
index 456684bdb0..13e71a8fd6 100644
--- a/tools/testing/selftests/bpf/progs/verifier_partition.c
+++ b/tools/testing/selftests/bpf/progs/verifier_partition.c
@@ -884,6 +884,8 @@ __naked void second_choice(void)
 SEC("tc")
 __description("undo: a second choice, one element too many")
 __failure __msg("invalid access to map value, value_size=2048 off=2048")
+/* a distance of low and high would cost more than 16000 */
+__log_level(4) __msg("processed {{1[0-5][0-9]{3} }}insns")
 __naked void second_choice_bad(void)
 {
 	ASM(BINARY_SEARCH(65));
diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_args.c b/tools/testing/selftests/bpf/progs/verifier_pkt_args.c
new file mode 100644
index 0000000000..4581cbd06d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_pkt_args.c
@@ -0,0 +1,336 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Consumers of a proof other than helpers, limits of the search, loads without CAP_PERFMON */
+#include <linux/bpf.h>
+#include <linux/in.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+#define BAD_PKT __failure __msg("invalid access to packet")
+
+/* A kfunc with a __sz argument: the size is one of the numbers in the proof */
+struct nf_conn;
+struct bpf_ct_opts___local {
+	__s32 netns_id;
+	__s32 error;
+	__u8 l4proto;
+	__u8 dir;
+	__u8 reserved[2];
+} __attribute__((preserve_access_index));
+
+/* weak: conntrack can be a module, and finding its kfuncs needs CAP_SYS_ADMIN */
+struct nf_conn *bpf_xdp_ct_lookup(struct xdp_md *, struct bpf_sock_tuple *, __u32,
+				  struct bpf_ct_opts___local *, __u32) __weak __ksym;
+void bpf_ct_release(struct nf_conn *) __weak __ksym;
+
+#define KFUNC_SIZE(name, verdict, more)					\
+SEC("xdp") verdict							\
+int name(struct xdp_md *ctx)						\
+{									\
+	void *data = (void *)(long)ctx->data, *end = (void *)(long)ctx->data_end; \
+	struct bpf_ct_opts___local opts = { .netns_id = -1, .l4proto = IPPROTO_TCP }; \
+	__u64 len = ctx->rx_queue_index & 63;				\
+	struct nf_conn *ct;						\
+									\
+	barrier_var(len);						\
+	if (data + len > end)						\
+		return XDP_PASS;					\
+	ct = bpf_xdp_ct_lookup(ctx, data, len + more, &opts, sizeof(opts)); \
+	if (ct)								\
+		bpf_ct_release(ct);					\
+	return XDP_PASS;						\
+}
+
+KFUNC_SIZE(kfunc_size, __success, 0)
+KFUNC_SIZE(kfunc_size_bad, BAD_PKT, 1)
+
+/* A global function: the size is a constant, and only the caller has the check */
+__noinline __used int read_u32(__u32 *p)
+{
+	return p ? *p & 1 : 0;
+}
+
+/* r6 = data, r7 = data_end, r8 and r9 = 0..255 */
+#define PKT_PROG(sec, name, verdict, body)				\
+SEC(sec)								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 = *(u32 *)(r1 + %[priority]);"				\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r8 &= 255;"							\
+	"r9 &= 255;"							\
+	body								\
+"9:"									\
+	"r0 = 1;"							\
+	"exit;"								\
+	:: __imm(bpf_csum_diff), __imm(bpf_skb_pull_data),		\
+	   __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),	\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+/* if (p + len > data_end || i + @size > len) return; r6 = p + i; */
+#define AT_INDEX(size, insn)						\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
+	"r3 = r9; r3 += " #size "; if r3 > r8 goto 9f; r6 += r9;" insn
+
+PKT_PROG("tc", global_func_arg, __success, AT_INDEX(4, "r1 = r6; call read_u32;"))
+PKT_PROG("tc", global_func_arg_bad, BAD_PKT, AT_INDEX(3, "r1 = r6; call read_u32;"))
+
+#if (defined(__TARGET_ARCH_arm64) || defined(__TARGET_ARCH_x86) || \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_arm) || defined(__TARGET_ARCH_s390) || \
+	defined(__TARGET_ARCH_loongarch)) && \
+	(__clang_major__ >= 18 || defined(__BPF_FEATURE_LDSX))
+/* A load with a sign overwrites its address like any load */
+PKT_PROG("tc", signed_load, __success, AT_INDEX(2, "r6 = *(s16 *)(r6 + 0);"))
+PKT_PROG("tc", signed_load_bad, BAD_PKT, AT_INDEX(1, "r6 = *(s16 *)(r6 + 0);"))
+#endif
+
+/* The proof is for the bytes. It does not make the packet writable. */
+PKT_PROG("cgroup_skb/ingress", cgroup_read, __success, AT_INDEX(2, "r0 = *(u16 *)(r6 + 0);"))
+PKT_PROG("cgroup_skb/ingress", cgroup_read_bad, BAD_PKT, AT_INDEX(1, "r0 = *(u16 *)(r6 + 0);"))
+PKT_PROG("cgroup_skb/ingress", cgroup_write_bad, __failure __msg("cannot write into packet"),
+	 AT_INDEX(2, "*(u16 *)(r6 + 0) = r8;"))
+
+/*
+ * A speculative path can skip the jump, so without CAP_PERFMON it proves nothing. Not where the
+ * JIT needs no barriers, see bpf_jit_bypass_spec_v1().
+ */
+#ifdef SPEC_V1
+#define BAD_WITHOUT_PERFMON(caps, msg)					\
+	__caps_unpriv(caps) __failure_unpriv __msg_unpriv(msg)
+#else
+#define BAD_WITHOUT_PERFMON(caps, msg)
+#endif
+PKT_PROG("tc", no_perfmon_no_const,
+	 __success BAD_WITHOUT_PERFMON(CAP_BPF | CAP_NET_ADMIN, "invalid access to packet"),
+	 AT_INDEX(2, "r0 = *(u16 *)(r6 + 0);"))
+PKT_PROG("tc", no_perfmon_const, __success __success_unpriv __caps_unpriv(CAP_BPF | CAP_NET_ADMIN),
+	 "r2 = r6; r2 += 4; if r2 > r7 goto 9f; r0 = *(u16 *)(r6 + 2);")
+/* A speculative path comes to the 32-bit jump with numbers. The program does not. */
+PKT_PROG("tc", no_perfmon_jmp32, __success __success_unpriv __caps_unpriv(CAP_BPF | CAP_NET_ADMIN),
+	 "r2 = 0; r3 = 0; if r8 > 7 goto 1f; r2 = r6; r3 = r7;"
+	 "1: if r8 > 7 goto 9f; if w2 >= w3 goto 9f; r0 = *(u8 *)(r2 + 0);")
+
+/* n = data_end - data; if (i >= n) return; p[i], and n is in a stack slot with few bits */
+#define LEN_IN_SLOT(type, more)						\
+	"r3 = r7; r3 -= r6;"						\
+	"*(" #type " *)(r10 - 8) = r3; r3 = *(" #type " *)(r10 - 8);"	\
+	"if r8 >= r3 goto 9f; r6 += r8; r0 = *(u8 *)(r6 + " #more ");"
+PKT_PROG("tc", len_in_u16, __success, LEN_IN_SLOT(u16, 0))
+PKT_PROG("tc", len_in_u16_bad, BAD_PKT, LEN_IN_SLOT(u16, 1))
+PKT_PROG("tc", len_in_u8, __success, LEN_IN_SLOT(u8, 0))
+PKT_PROG("tc", len_in_u8_bad, BAD_PKT, LEN_IN_SLOT(u8, 1))
+
+/* A loop over blocks of 8 bytes with a loop in it. Then a loop up to the low bits of the length */
+#define BLOCKS_THEN_BYTES(more)						\
+	"r4 = r6;"							\
+"1:"	"r5 = r4; r5 += 8; if r5 > r7 goto 4f; r1 = r4;"		\
+"2:"	"if r1 >= r5 goto 3f; r0 = *(u8 *)(r1 + 1); r1 += 2; goto 2b;"	\
+"3:"	"r4 += 8; goto 1b;"						\
+"4:"	"r1 = r7; r1 -= r6; r1 &= 0xffff; r2 = 0;"			\
+"5:"	"if r2 >= r1 goto 9f; r5 = r6; r5 += r2;"			\
+	"r0 = *(u8 *)(r5 + " #more "); r2 += 8; goto 5b;"
+PKT_PROG("tc", blocks_then_bytes, __success __skip_without_far_pkt_ptr, BLOCKS_THEN_BYTES(0))
+PKT_PROG("tc", blocks_then_bytes_bad, BAD_PKT, BLOCKS_THEN_BYTES(1))
+
+/* The loop tests r1 and loads with r4. The jumps give a limit to both, or each trip is peeled. */
+#define TEST_ANOTHER_POINTER(off)					\
+	"r4 = r6; r4 += 2; r1 = r6; r1 += 14;"				\
+"1:"	"if r7 > r1 goto 2f; goto 9f;"					\
+"2:"	"r0 = *(u8 *)(r4 + " #off "); r4 += 4; r1 += 4; if r7 != r1 goto 1b;"
+PKT_PROG("tc", test_another_pointer, __success __skip_without_far_pkt_ptr,
+	 TEST_ANOTHER_POINTER(12))
+PKT_PROG("tc", test_another_pointer_bad, BAD_PKT, TEST_ANOTHER_POINTER(13))
+
+/* The order of two known offsets is known, also if no number has an equation */
+#define KNOWN_OFFSETS(op)						\
+	"r2 = r6; r2 += 8; r3 = r6; r3 += 8;"				\
+	"if r2 " #op " r3 goto 9f; r0 = *(u8 *)(r6 + 0);"
+PKT_PROG("tc", known_offsets, __success, KNOWN_OFFSETS(>=))
+PKT_PROG("tc", known_offsets_bad, BAD_PKT, KNOWN_OFFSETS(>))
+
+/* The largest packet has 2^29 - 1 bytes, see MAX_PKT_LEN. This jump is the only guard. */
+#define LARGEST_LEN(max)						\
+	"r2 = r7; r2 -= r6; if r2 <= " #max " goto 9f; r0 = *(u8 *)(r6 + 0); r0 = *(u8 *)(r7 + 0);"
+PKT_PROG("tc", largest_len, __success, LARGEST_LEN(0x1fffffff))
+PKT_PROG("tc", largest_len_bad, __failure __msg("R7 invalid mem access 'pkt_end'"),
+	 LARGEST_LEN(0x1ffffffe))
+
+/* data + x - 3 can be before the packet, and there it can wrap. So it says nothing about x. */
+#define BEHIND_END(sub, max)						\
+	"r2 = r6; r2 += 14; if r2 > r7 goto 9f;"			\
+	"r2 = r6; r2 += " #sub "; r2 += r8; if r2 >= r7 goto 1f; goto 9f;" \
+"1:"	"if r8 > " #max " goto 9f; r0 = *(u8 *)(r7 + 0);"
+PKT_PROG("tc", behind_end, __success, BEHIND_END(0, 13))
+PKT_PROG("tc", behind_end_bad, __failure __msg("R7 invalid mem access 'pkt_end'"),
+	 BEHIND_END(0, 14))
+PKT_PROG("tc", before_packet_wraps_bad, __failure __msg("R7 invalid mem access 'pkt_end'"),
+	 BEHIND_END(-3, 2))
+
+/*
+ * if (p + x + y + 3 > data_end) return; csum(p + x, y + a + b); a and b are 0..3
+ * This sum has more terms than the search can hold. It must not forget one of them.
+ */
+#define MANY_TERMS(first, second, last)					\
+	"r5 = *(u32 *)(r1 + %[mark]); r5 >>= 30;"			\
+	"r0 = *(u32 *)(r1 + %[priority]); r0 >>= 30;"			\
+	"r3 = r6; r3 += r8; r2 = r3; r2 += r9; r2 += 3; if r2 > r7 goto 9f;" \
+	"r4 = " first "; r4 += " second "; r4 += " last ";"		\
+	"r1 = 0; r2 = 0; r5 = 0; call %[bpf_csum_diff];"
+PKT_PROG("tc", many_terms, __success, MANY_TERMS("r9", "r5", "0"))
+PKT_PROG("tc", many_terms_bad, BAD_PKT, MANY_TERMS("r9", "r5", "r0"))
+PKT_PROG("tc", many_terms_swapped_bad, BAD_PKT, MANY_TERMS("r5", "r9", "r0"))
+
+/* The packet has 8 checked bytes in the first trip and 4 in the others. The fewer are left. */
+#define FEWER_IN_LOOP(off)						\
+	"r9 = r1; r8 = 0; r2 = r6; r2 += 8; if r2 > r7 goto 9f;"	\
+"1:"	"r0 = *(u8 *)(r6 + " #off "); r8 += 1; if r8 > 1000 goto 9f;"	\
+	"r1 = r9; r2 = 0; call %[bpf_skb_pull_data];"			\
+	"r7 = *(u32 *)(r9 + %[data_end]); r6 = *(u32 *)(r9 + %[data]);"	\
+	"r2 = r6; r2 += 4; if r2 > r7 goto 9f; goto 1b;"
+PKT_PROG("tc", fewer_in_loop, __success, FEWER_IN_LOOP(3))
+PKT_PROG("tc", fewer_in_loop_bad, BAD_PKT, FEWER_IN_LOOP(4))
+
+/*
+ * A loop tests p == data_end, and p can be before the end or behind it. The test says nothing
+ * about the length, but the length that was checked before the loop has to stay.
+ */
+#define EQ_LOOP(in_loop, behind_loop)					\
+	"*(u32 *)(r10 - 4) = r8; *(u64 *)(r10 - 24) = r6; if r9 == 0 goto 9f;" \
+	"r1 = r6; r1 += r9; if r1 > r7 goto 9f; r8 = 0;"		\
+"1:"	"if r8 >= 20 goto 3f; r8 += 1; if r6 == r7 goto 3f;"		\
+	"r0 = *(u32 *)(r10 - 4); if r0 == 0 goto 2f; r6 += 4;"		\
+"2:"	in_loop "goto 1b;"						\
+"3:"	behind_loop
+#define SUM_LEN(more)							\
+	"*(u64 *)(r10 - 16) = r6; r1 = 0; r2 = 0; r3 = *(u64 *)(r10 - 24);" \
+	"r4 = r9; r4 += " #more "; r5 = 0; call %[bpf_csum_diff]; r6 = *(u64 *)(r10 - 16);"
+PKT_PROG("tc", len_in_eq_loop, __success, EQ_LOOP(SUM_LEN(0), ""))
+PKT_PROG("tc", len_in_eq_loop_bad, BAD_PKT, EQ_LOOP(SUM_LEN(1), ""))
+PKT_PROG("tc", len_behind_eq_loop, __success, EQ_LOOP("", SUM_LEN(0)))
+PKT_PROG("tc", len_behind_eq_loop_bad, BAD_PKT, EQ_LOOP("", SUM_LEN(1)))
+
+char big[4096] SEC(".bss.big");
+
+/* It is proven only if all trips are peeled. An equation that is not needed costs too much. */
+SEC("tc") __success
+__naked void many_trips(void)
+{
+	asm volatile (
+	"r8 = *(u32 *)(r1 + %[mark]);"
+	"r9 = *(u32 *)(r1 + %[priority]);"
+	"r7 = *(u32 *)(r1 + %[data_end]);"
+	"r6 = *(u32 *)(r1 + %[data]);"
+	"*(u64 *)(r10 - 8) = r6;"
+	"*(u64 *)(r10 - 16) = r7;"
+	"*(u64 *)(r10 - 32) = r6;"
+	"r1 = 0;"
+	"*(u64 *)(r10 - 40) = r1;"
+	"r5 = 0;"
+	"if r8 > 255 goto 21f;"
+	"if r9 <= 200 goto 22f;"
+	"21:"
+	"r5 = 1;"
+	"22:"
+	"*(u64 *)(r10 - 48) = r5;"
+	"r1 = r6;"
+	"r1 += 8;"
+	"r2 = *(u64 *)(r10 - 16);"
+	"if r1 > r2 goto 9f;"
+	"r0 = *(u8 *)(r6 + 7);"
+	"r6 += 8;"
+	"r1 = 0;"
+	"*(u64 *)(r10 - 24) = r1;"
+	"23:"
+	"r1 = *(u64 *)(r10 - 24);"
+	"if r1 >= 2100 goto 24f;"
+	"r1 += 1;"
+	"*(u64 *)(r10 - 24) = r1;"
+	"if r6 == r7 goto 24f;"
+	"if r8 > r9 goto 25f;"
+	"r6 += 4;"
+	"25:"
+	"goto 23b;"
+	"24:"
+	"r1 = *(u64 *)(r10 - 32);"
+	"if r6 <= r1 goto 26f;"
+	"*(u64 *)(r10 - 32) = r6;"
+	"26:"
+	"r1 = r6;"
+	"r1 += 14;"
+	"if r1 > r7 goto 9f;"
+	"r0 = *(u8 *)(r6 + 13);"
+	"r6 += 14;"
+	"r1 = r6;"
+	"r1 += 4;"
+	"if r1 > r7 goto 9f;"
+	"r0 = *(u8 *)(r6 + 0);"
+	"r0 &= 15;"
+	"r0 += 1;"
+	"r6 += r0;"
+	"r5 = *(u64 *)(r10 - 48);"
+	"if r5 != 0 goto 9f;"
+	"r1 = %[big] ll;"
+	"r1 += r8;"
+	"r1 += r9;"
+	"r0 = *(u8 *)(r1 + 0);"
+"9:"	"r0 = 0;"
+	"exit;"
+	:: __imm_const(mark, offsetof(struct __sk_buff, mark)),
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),
+	   __imm_const(data, offsetof(struct __sk_buff, data)),
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end)),
+	   __imm_addr(big)
+	: __clobber_all);
+}
+
+/* The two paths have checked a different number of bytes */
+#define JOIN_CHECKED(off)						\
+	"if r8 > 7 goto 1f;"						\
+	"r2 = r6; r2 += 4; if r2 > r7 goto 9f; goto 2f;"		\
+"1:"	"r2 = r6; r2 += 8; if r2 > r7 goto 9f;"				\
+"2:"	"r0 = *(u8 *)(r6 + " #off ");"
+PKT_PROG("tc", join_checked, __success, JOIN_CHECKED(3))
+PKT_PROG("tc", join_checked_bad, BAD_PKT, JOIN_CHECKED(4))
+
+struct {
+	__uint(type, BPF_MAP_TYPE_RINGBUF);
+	__uint(max_entries, 4096);
+} ringbuf SEC(".maps");
+
+/* if (a + b > max) return; mem[a + b]; Not without CAP_PERFMON: the jump proves nothing. */
+#define MEM_SUM(name, verdict, max)					\
+SEC("socket")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns]; r6 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r7 = r0;"				\
+	"r1 = %[ringbuf] ll; r2 = 64; r3 = 0;"				\
+	"call %[bpf_ringbuf_reserve];"					\
+	"if r0 == 0 goto 9f;"						\
+	"r6 &= 127; r7 &= 127;"						\
+	"r4 = r6; r4 += r7; if r4 > " #max " goto 8f;"			\
+	"r1 = r0; r1 += r6; r1 += r7; *(u8 *)(r1 + 0) = 0;"		\
+"8:"	"r1 = r0; r2 = 0;"						\
+	"call %[bpf_ringbuf_discard];"					\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_ktime_get_ns), __imm(bpf_ringbuf_reserve),		\
+	   __imm(bpf_ringbuf_discard), __imm_addr(ringbuf) : __clobber_all); \
+}
+
+MEM_SUM(mem_sum_no_perfmon,
+	__success BAD_WITHOUT_PERFMON(CAP_BPF, "invalid access to memory"), 63)
+MEM_SUM(mem_sum_bad, __failure __msg("invalid access to memory"), 64)
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_change.c b/tools/testing/selftests/bpf/progs/verifier_pkt_change.c
new file mode 100644
index 0000000000..948c68d155
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_pkt_change.c
@@ -0,0 +1,262 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Everything that can move or resize a packet makes the lengths known so far useless */
+#include <stdbool.h>
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+#include "bpf_kfuncs.h"
+
+extern int bpf_xdp_pull_data(struct xdp_md *x, __u32 len) __ksym;
+extern int bpf_dynptr_memset(const struct bpf_dynptr *p, __u64 offset, __u64 size, __u8 val) __ksym;
+
+#define PKT(field) ((void *)(long)ctx->field)
+#define LEN(field) (PKT(field##_end) - PKT(field))
+
+static __always_inline int last_byte(void *p, __u64 len)
+{
+	__u64 ret;
+
+	asm volatile (
+	"%[p] += %[len];"
+	"%[ret] = *(u8 *)(%[p] - 1);"
+	: [ret]"=r"(ret), [p]"+r"(p) : [len]"r"(len));
+	return ret & 1;
+}
+
+/*
+ * @name reads the length again after @change.
+ * @name_bad uses the old length with the new pointers.
+ */
+#define CHANGE(sec, type, name, data, change)				\
+SEC(sec) __success							\
+int name(type *ctx)							\
+{									\
+	__u64 len = LEN(data);						\
+									\
+	if (len < 1 || len > 1500)					\
+		return 0;						\
+	change;								\
+	len = LEN(data);						\
+	barrier_var(len);						\
+	if (len < 1 || len > 1500)					\
+		return 0;						\
+	return last_byte(PKT(data), len);				\
+}									\
+									\
+SEC(sec) __failure __msg("invalid access to packet")			\
+int name##_bad(type *ctx)						\
+{									\
+	__u64 len = LEN(data);						\
+									\
+	if (len < 1 || len > 1500)					\
+		return 0;						\
+	change;								\
+	return last_byte(PKT(data), len);				\
+}
+
+/* The calls that leave the packet alone. The old length is the new one. */
+#define NO_CHANGE(sec, type, name, data, call)				\
+SEC(sec) __success							\
+int name(type *ctx)							\
+{									\
+	__u64 len = LEN(data);						\
+									\
+	if (len < 1 || len > 1500)					\
+		return 0;						\
+	call;								\
+	return last_byte(PKT(data), len);				\
+}
+
+#define CHANGE_SKB(name, change) CHANGE("tc", struct __sk_buff, name, data, change)
+#define CHANGE_XDP(name, change) CHANGE("xdp", struct xdp_md, name, data, change)
+#define CHANGE_MSG(name, change) CHANGE("sk_msg", struct sk_msg_md, name, data, change)
+
+char buf[8];
+
+NO_CHANGE("tc", struct __sk_buff, skb_same, data, bpf_skb_load_bytes(ctx, 0, buf, sizeof(buf)))
+NO_CHANGE("xdp", struct xdp_md, xdp_same, data, bpf_xdp_load_bytes(ctx, 0, buf, sizeof(buf)))
+NO_CHANGE("sk_msg", struct sk_msg_md, msg_same, data, bpf_msg_apply_bytes(ctx, 1))
+NO_CHANGE("sockops", struct bpf_sock_ops, sockops_same, skb_data, bpf_sock_ops_cb_flags_set(ctx, 0))
+NO_CHANGE("lwt_seg6local", struct __sk_buff, seg6_same, data, bpf_get_prandom_u32())
+
+CHANGE_SKB(pull_data, bpf_skb_pull_data(ctx, 0))
+CHANGE_SKB(store_bytes, bpf_skb_store_bytes(ctx, 0, buf, sizeof(buf), 0))
+CHANGE_SKB(l3_csum_replace, bpf_l3_csum_replace(ctx, 0, 0, 0, 2))
+CHANGE_SKB(l4_csum_replace, bpf_l4_csum_replace(ctx, 0, 0, 0, 2))
+CHANGE_SKB(clone_redirect, bpf_clone_redirect(ctx, 1, 0))
+CHANGE_SKB(adjust_room, bpf_skb_adjust_room(ctx, 8, 0, 0))
+CHANGE_SKB(change_head, bpf_skb_change_head(ctx, 14, 0))
+CHANGE_SKB(change_tail, bpf_skb_change_tail(ctx, 14, 0))
+CHANGE_SKB(change_proto, bpf_skb_change_proto(ctx, 0, 0))
+CHANGE_SKB(vlan_push, bpf_skb_vlan_push(ctx, 0, 0))
+CHANGE_SKB(vlan_pop, bpf_skb_vlan_pop(ctx))
+
+CHANGE_XDP(adjust_head, bpf_xdp_adjust_head(ctx, 8))
+CHANGE_XDP(adjust_meta, bpf_xdp_adjust_meta(ctx, -8))
+CHANGE_XDP(adjust_tail, bpf_xdp_adjust_tail(ctx, -8))
+CHANGE_XDP(xdp_pull_data, bpf_xdp_pull_data(ctx, 8))
+/* No matter what the helper returns */
+CHANGE_XDP(adjust_tail_ok, if (bpf_xdp_adjust_tail(ctx, 8)) return 0)
+CHANGE_XDP(adjust_tail_failed, if (!bpf_xdp_adjust_tail(ctx, 8)) return 0)
+
+CHANGE_MSG(msg_pull_data, bpf_msg_pull_data(ctx, 0, 1, 0))
+CHANGE_MSG(msg_push_data, bpf_msg_push_data(ctx, 0, 1, 0))
+CHANGE_MSG(msg_pop_data, bpf_msg_pop_data(ctx, 0, 1, 0))
+
+CHANGE("sockops", struct bpf_sock_ops, store_hdr_opt, skb_data,
+       bpf_store_hdr_opt(ctx, buf, 4, 0))
+
+CHANGE("lwt_in", struct __sk_buff, push_encap, data,
+       bpf_lwt_push_encap(ctx, 0, buf, sizeof(buf)))
+CHANGE("lwt_seg6local", struct __sk_buff, seg6_action, data,
+       bpf_lwt_seg6_action(ctx, 0, buf, sizeof(buf)))
+CHANGE("lwt_seg6local", struct __sk_buff, seg6_adjust_srh, data,
+       bpf_lwt_seg6_adjust_srh(ctx, 0, 8))
+CHANGE("lwt_seg6local", struct __sk_buff, seg6_store_bytes, data,
+       bpf_lwt_seg6_store_bytes(ctx, 0, buf, sizeof(buf)))
+
+/* A write through a dynptr of the skb can pull data */
+#define WITH_DYNPTR(use) ({						\
+	struct bpf_dynptr __ptr;					\
+									\
+	bpf_dynptr_from_skb(ctx, 0, &__ptr);				\
+	use; })
+
+NO_CHANGE("tc", struct __sk_buff, dynptr_read, data,
+	  WITH_DYNPTR(bpf_dynptr_read(buf, sizeof(buf), &__ptr, 0, 0)))
+CHANGE_SKB(dynptr_write, WITH_DYNPTR(bpf_dynptr_write(&__ptr, 0, buf, sizeof(buf), 0)))
+CHANGE_SKB(dynptr_memset, WITH_DYNPTR(bpf_dynptr_memset(&__ptr, 0, 8, 0)))
+
+/* A callee, a callee of the callee, a function that is verified on its own */
+static __noinline int func_none(struct __sk_buff *ctx)
+{
+	return bpf_skb_load_bytes(ctx, 0, buf, sizeof(buf));
+}
+
+static __noinline int func_pull(struct __sk_buff *ctx)
+{
+	return bpf_skb_pull_data(ctx, 0);
+}
+
+static __noinline int func_calls_pull(struct __sk_buff *ctx)
+{
+	return func_pull(ctx) + 1;
+}
+
+__noinline int global_none(struct __sk_buff *ctx)
+{
+	return bpf_skb_load_bytes(ctx, 0, buf, sizeof(buf));
+}
+
+__noinline int global_pull(struct __sk_buff *ctx)
+{
+	return bpf_skb_pull_data(ctx, 0);
+}
+
+NO_CHANGE("tc", struct __sk_buff, call_none, data, func_none(ctx))
+NO_CHANGE("tc", struct __sk_buff, call_global_none, data, global_none(ctx))
+CHANGE_SKB(call_pull, func_pull(ctx))
+CHANGE_SKB(call_calls_pull, func_calls_pull(ctx))
+CHANGE_SKB(call_global_pull, global_pull(ctx))
+
+/* The program behind a tail call can do anything */
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} jmp_table SEC(".maps");
+
+static __noinline int func_tail_call(struct __sk_buff *ctx)
+{
+	int ret = 0;
+
+	bpf_tail_call(ctx, &jmp_table, 0);
+	barrier_var(ret);
+	return ret;
+}
+
+CHANGE_SKB(call_tail_call, func_tail_call(ctx))
+
+/* A callback that runs 0 to 4 times */
+struct cb_ctx {
+	struct __sk_buff *skb;
+};
+
+static int cb_none(__u32 i, struct cb_ctx *c)
+{
+	return bpf_skb_load_bytes(c->skb, 0, buf, sizeof(buf)) == 1;
+}
+
+static int cb_pull(__u32 i, struct cb_ctx *c)
+{
+	return bpf_skb_pull_data(c->skb, 0) == 1;
+}
+
+NO_CHANGE("tc", struct __sk_buff, loop_none, data,
+	  struct cb_ctx c = { ctx }; bpf_loop(4, cb_none, &c, 0))
+CHANGE_SKB(loop_pull, struct cb_ctx c = { ctx }; bpf_loop(4, cb_pull, &c, 0))
+
+/* The change is in one of the trips, the access in the next one */
+SEC("tc") __failure __msg("invalid access to packet")
+int change_in_loop_bad(struct __sk_buff *ctx)
+{
+	__u64 len = LEN(data);
+	int i, ret = 0;
+
+	if (len < 1 || len > 1500)
+		return 0;
+	bpf_for(i, 0, 100) {
+		ret += last_byte(PKT(data), len);
+		if (ret == 7)
+			bpf_skb_pull_data(ctx, 0);
+	}
+	return ret;
+}
+
+SEC("tc") __success
+int change_ends_loop(struct __sk_buff *ctx)
+{
+	__u64 len = LEN(data);
+	int i, ret = 0;
+
+	if (len < 1 || len > 1500)
+		return 0;
+	bpf_for(i, 0, 100) {
+		ret += last_byte(PKT(data), len);
+		if (ret == 7) {
+			bpf_skb_pull_data(ctx, 0);
+			break;
+		}
+	}
+	return ret;
+}
+
+/* Only one of two paths changes the packet */
+SEC("tc") __failure __msg("invalid access to packet")
+int change_in_branch_bad(struct __sk_buff *ctx)
+{
+	__u64 len = LEN(data);
+
+	if (len < 1 || len > 1500)
+		return 0;
+	if (ctx->mark)
+		bpf_skb_pull_data(ctx, 0);
+	return last_byte(PKT(data), len);
+}
+
+/* An old length is still a number. A new check makes it useful. */
+SEC("tc") __success
+int old_len_new_check(struct __sk_buff *ctx)
+{
+	__u64 len = LEN(data);
+
+	if (len < 1 || len > 1500)
+		return 0;
+	bpf_skb_pull_data(ctx, 0);
+	if (PKT(data) + len > PKT(data_end))
+		return 0;
+	return last_byte(PKT(data), len);
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_len.c b/tools/testing/selftests/bpf/progs/verifier_pkt_len.c
new file mode 100644
index 0000000000..d0d96eec7a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_pkt_len.c
@@ -0,0 +1,724 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bpf.h>
+#include <linux/if_ether.h>
+#include <linux/ip.h>
+#include <linux/tcp.h>
+#include <bpf/bpf_endian.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+#define BAD_PKT __failure __msg("invalid access to packet")
+#define UNBOUNDED __failure __msg("R4 unbounded memory access")
+
+/* r6 = data, r7 = data_end, r8 = 0..60, r9 = 0..255. @body leaves a pointer in r3, a size in r4 */
+#define PKT_TEST(name, verdict, body)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 = *(u32 *)(r1 + %[priority]);"				\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r8 &= 60;"							\
+	"r9 &= 255;"							\
+	body								\
+	"r1 = 0;"							\
+	"r2 = 0;"							\
+	"r5 = 0;"							\
+	"call %[bpf_csum_diff];"					\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_csum_diff),					\
+	   __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),	\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+/* if (p + len > data_end) return; csum(p, len + @more); */
+#define CHECKED_LEN(jump, more)						\
+	"r2 = r6; r2 += r8;" jump					\
+	"r3 = r6; r4 = r8; r4 += " #more ";"
+
+PKT_TEST(len_gt, __success, CHECKED_LEN("if r2 > r7 goto 9f;", 0))
+PKT_TEST(len_gt_bad, BAD_PKT, CHECKED_LEN("if r2 > r7 goto 9f;", 1))
+PKT_TEST(len_lt, __success, CHECKED_LEN("if r7 < r2 goto 9f;", 0))
+PKT_TEST(len_lt_bad, BAD_PKT, CHECKED_LEN("if r7 < r2 goto 9f;", 1))
+/* p + len < data_end: one more byte is there */
+PKT_TEST(len_ge, __success, CHECKED_LEN("if r2 >= r7 goto 9f;", 1))
+PKT_TEST(len_ge_bad, BAD_PKT, CHECKED_LEN("if r2 >= r7 goto 9f;", 2))
+PKT_TEST(len_le, __success, CHECKED_LEN("if r7 <= r2 goto 9f;", 1))
+PKT_TEST(len_le_bad, BAD_PKT, CHECKED_LEN("if r7 <= r2 goto 9f;", 2))
+PKT_TEST(len_eq, __success, CHECKED_LEN("if r2 != r7 goto 9f;", 0))
+PKT_TEST(len_eq_bad, BAD_PKT, CHECKED_LEN("if r2 != r7 goto 9f;", 1))
+PKT_TEST(len_eq_swapped, __success, CHECKED_LEN("if r7 != r2 goto 9f;", 0))
+PKT_TEST(len_eq_swapped_bad, BAD_PKT, CHECKED_LEN("if r7 != r2 goto 9f;", 1))
+/* no packet is next to the sign change of an address */
+PKT_TEST(len_sgt, __success, CHECKED_LEN("if r2 s> r7 goto 9f;", 0))
+PKT_TEST(len_sgt_bad, BAD_PKT, CHECKED_LEN("if r2 s> r7 goto 9f;", 1))
+PKT_TEST(len_sge, __success, CHECKED_LEN("if r7 s<= r2 goto 9f;", 1))
+PKT_TEST(len_sge_bad, BAD_PKT, CHECKED_LEN("if r7 s<= r2 goto 9f;", 2))
+PKT_TEST(wrong_way_bad, BAD_PKT, CHECKED_LEN("if r2 < r7 goto 9f;", 0))
+PKT_TEST(no_check_bad, BAD_PKT, CHECKED_LEN("", 0))
+
+/* The part with the variable length is behind a header */
+#define BEHIND_HEADER(header, end)					\
+	"r2 = r6; r2 += " #header "; if r2 > r7 goto 9f;"		\
+	"r3 = r6; r3 += " #end "; r2 = r3; r2 += r8;"			\
+	"if r2 > r7 goto 9f;"						\
+	"r3 = r6; r3 += 34; r4 = r8;"
+
+PKT_TEST(len_behind_header, __success, BEHIND_HEADER(34, 34))
+PKT_TEST(len_behind_header_bad, BAD_PKT, BEHIND_HEADER(34, 33))
+
+/* Two headers with variable lengths, one behind the other */
+PKT_TEST(two_lens, __success,
+	"r3 = r6; r3 += r8; r2 = r3; r2 += r9;"
+	"if r2 > r7 goto 9f;"
+	"r4 = r9;")
+PKT_TEST(two_lens_bad, BAD_PKT,
+	"r3 = r6; r3 += r8; r2 = r3; r2 += r9;"
+	"if r2 > r7 goto 9f;"
+	"r4 = r9; r4 += r8;")
+
+/* len = data_end - p; */
+#define REST(check, sub, limit, size)					\
+	"r3 = r6; r3 += 34;" check					\
+	"r4 = r7;" sub							\
+	"if r4 > " #limit " goto 9f;"					\
+	"r4 += " #size ";"
+
+PKT_TEST(rest, __success, REST("if r3 > r7 goto 9f;", "r4 -= r3;", 1500, 0))
+PKT_TEST(rest_bad, BAD_PKT, REST("if r3 > r7 goto 9f;", "r4 -= r3;", 1500, 1))
+PKT_TEST(rest_32bit, __success, REST("if r3 > r7 goto 9f;", "w4 -= w3;", 1500, 0))
+PKT_TEST(rest_32bit_bad, BAD_PKT, REST("if r3 > r7 goto 9f;", "w4 -= w3;", 1500, 1))
+/* The bound itself shows that the difference is not negative */
+PKT_TEST(rest_without_check, __success, REST("", "r4 -= r3;", 1500, 0))
+/* bpf_csum_diff(0, 0, data, data_end - data, 0) */
+PKT_TEST(whole_packet, __success, "r3 = r6; r4 = r7; r4 -= r6;")
+PKT_TEST(whole_packet_32bit, __success, "r3 = r6; r4 = r7; w4 -= w6;")
+PKT_TEST(whole_packet_bad, BAD_PKT, "r3 = r6; r3 += 1; r4 = r7; r4 -= r6; if r4 > 1500 goto 9f;")
+PKT_TEST(whole_packet_add_bad, UNBOUNDED, "r3 = r6; r4 = r7; r4 -= r6; r4 += 1;")
+/* This one can be negative */
+PKT_TEST(rest_no_limit_bad, __failure __msg("R4 min value is negative"),
+	"r3 = r6; r3 += 34; r4 = r7; r4 -= r3;")
+PKT_TEST(rest_32bit_negative_bad, BAD_PKT,
+	"r3 = r6; r3 += r8; r4 = r7; w4 -= w3; if r4 s< 0 goto 9f; r4 &= 0xfff;")
+/* The low bits and the high bits together are the number again */
+#define SPLIT(more)							\
+	"r4 = r7; r4 -= r6; r5 = r4; r5 >>= 8; r5 <<= 8; r4 &= 255;"	\
+	"r4 += r5; r4 += " #more "; if r4 > 1500 goto 9f; r3 = r6;"
+PKT_TEST(rest_split, __success, SPLIT(0))
+PKT_TEST(rest_split_bad, BAD_PKT, SPLIT(1))
+/* A mask makes a positive number of a negative one */
+PKT_TEST(rest_mask, __success,
+	"r3 = r6; r3 += 34; if r3 > r7 goto 9f;"
+	"r4 = r7; r4 -= r3; r4 &= 0xffff;")
+PKT_TEST(rest_mask_more_bad, BAD_PKT,
+	"r3 = r6; r3 += 34; if r3 > r7 goto 9f;"
+	"r4 = r7; r4 -= r3; r4 &= 0xffff; r4 += 1;")
+PKT_TEST(rest_mask_bad, BAD_PKT,
+	"r3 = r6; r3 += 34;"
+	"r4 = r7; r4 -= r3; r4 &= 0xffff;")
+
+/* The check ends before the part does */
+PKT_TEST(short_check, __success,
+	"if r8 < 4 goto 9f; r2 = r6; r2 += r8; r2 += -4; if r2 > r7 goto 9f;"
+	"r3 = r6; r4 = r8; r4 += -4;")
+PKT_TEST(short_check_bad, BAD_PKT,
+	"if r8 < 4 goto 9f; r2 = r6; r2 += r8; r2 += -4; if r2 > r7 goto 9f;"
+	"r3 = r6; r4 = r8;")
+
+/* The offset has a limit of 1 GB. Without a limit p + len could wrap. */
+#define FAR_LEN(mask, shift)						\
+	"r9 = *(u32 *)(r1 + %[mark]); r9 &= " #mask "; r9 <<= " #shift ";" \
+	"r2 = r6; r2 += r9; if r2 > r7 goto 9f;"			\
+	"r3 = r6; r4 = r9;"
+
+#define FAR_LEN_SWAPPED(mask, shift)					\
+	"r9 = *(u32 *)(r1 + %[mark]); r9 &= " #mask "; r9 <<= " #shift ";" \
+	"r2 = r6; r2 += r9; if r7 < r2 goto 9f;"			\
+	"r3 = r6; r4 = r9;"
+
+PKT_TEST(offset_limit, __success __skip_without_far_pkt_ptr, FAR_LEN(0x1fffffff, 1))
+PKT_TEST(offset_limit_bad, UNBOUNDED, FAR_LEN(0x3fffffff, 1))
+PKT_TEST(offset_wraps_bad, UNBOUNDED, FAR_LEN(0x7fffffff, 32))
+/*
+ * Both are safe. But in the first r2 can be before the packet at the jump, and the verifier learns
+ * nothing from such a jump.
+ */
+#define BEFORE_PACKET(first, second)					\
+	"r2 = r6; r2 += -3; r2 += r8;" first second			\
+	"r3 = r6; r4 = r8; r4 += -3;"
+PKT_TEST(before_packet_bad, BAD_PKT,
+	 BEFORE_PACKET("if r2 > r7 goto 9f;", "if r8 < 4 goto 9f;"))
+PKT_TEST(before_packet_test_first, __success,
+	 BEFORE_PACKET("if r8 < 4 goto 9f;", "if r2 > r7 goto 9f;"))
+
+PKT_TEST(offset_limit_swapped, __success __skip_without_far_pkt_ptr, FAR_LEN_SWAPPED(0x1fffffff, 1))
+PKT_TEST(offset_limit_swapped_bad, UNBOUNDED, FAR_LEN_SWAPPED(0x3fffffff, 1))
+
+/* The two paths have different headers. The length is the same for both. */
+PKT_TEST(join, __success,
+	"r3 = r6; r3 += 34; if r9 > 7 goto 1f; r3 += 20;"
+"1:"	"r2 = r3; r2 += r8; if r2 > r7 goto 9f;"
+	"r4 = r8;")
+PKT_TEST(join_after_check, __success,
+	"r3 = r6; if r9 > 7 goto 1f;"
+	"r2 = r3; r2 += r8; if r2 > r7 goto 9f; goto 2f;"
+"1:"	"r2 = r3; r2 += r8; r2 += 4; if r2 > r7 goto 9f;"
+"2:"	"r4 = r8;")
+PKT_TEST(join_after_check_bad, BAD_PKT,
+	"r3 = r6; if r9 > 7 goto 1f;"
+	"r2 = r3; r2 += r8; if r2 > r7 goto 9f; goto 2f;"
+"1:"	"r2 = r3; r2 += r8; r2 += -4; if r2 > r7 goto 9f;"
+"2:"	"r4 = r8;")
+
+/* r0 = p[@index] */
+#define PKT_LOAD(name, verdict, body)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 = *(u32 *)(r1 + %[priority]);"				\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r8 &= 255;"							\
+	"r9 &= 255;"							\
+	body								\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),	\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+/* if (p + len > data_end || i >= len) return; p[i]; */
+#define INDEX(jump, off)						\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;" jump			\
+	"r6 += r9;"							\
+	"r6 = *(u8 *)(r6 + " #off ");"
+
+PKT_LOAD(index_below_len, __success, INDEX("if r9 >= r8 goto 9f;", 0))
+PKT_LOAD(index_below_len_bad, BAD_PKT, INDEX("if r9 >= r8 goto 9f;", 1))
+PKT_LOAD(index_gt_bad, BAD_PKT, INDEX("if r9 > r8 goto 9f;", 0))
+PKT_LOAD(index_check_len_last, __success,
+	"if r9 >= r8 goto 9f; r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+	"r6 += r9; r0 = *(u8 *)(r6 + 0);")
+
+/* if (p + a + b > data_end || i >= b) return; p[a + i]; */
+PKT_LOAD(index_in_second_part, __success,
+	"r5 = *(u32 *)(r1 + %[mark]); r5 >>= 24;"
+	"r2 = r6; r2 += r8; r2 += r9; if r2 > r7 goto 9f; if r5 >= r9 goto 9f;"
+	"r6 += r8; r6 += r5; r0 = *(u8 *)(r6 + 0); r0 = r9;")
+PKT_LOAD(index_in_second_part_bad, BAD_PKT,
+	"r5 = *(u32 *)(r1 + %[mark]); r5 >>= 24;"
+	"r2 = r6; r2 += r8; r2 += r9; if r2 > r7 goto 9f; if r5 > r9 goto 9f;"
+	"r6 += r8; r6 += r5; r0 = *(u8 *)(r6 + 0); r0 = r9;")
+
+/* The end of the packet minus itself is 0, not the length */
+PKT_LOAD(end_minus_end_bad, BAD_PKT,
+	"r4 = r7; r4 -= r7; if r4 > 255 goto 9f; r6 += r4; r0 = *(u8 *)(r6 + 0);")
+
+/* The address of the end is not the length */
+PKT_LOAD(end_and_number_bad, BAD_PKT,
+	"if r7 <= r9 goto 9f; r6 += r9; r0 = *(u8 *)(r6 + 0);")
+
+/* n = data - data_end: the length with a minus */
+#define MINUS_LEN(add)							\
+	"r2 = r6; r2 -= r7; r2 += r8; r2 += " #add "; if r2 s> 0 goto 9f;" \
+	"r6 += r8; r0 = *(u8 *)(r6 + 0);"
+PKT_LOAD(minus_len, __success, MINUS_LEN(1))
+PKT_LOAD(minus_len_bad, BAD_PKT, MINUS_LEN(0))
+
+/* a | b is not a + b */
+#define CHECKED_OR(index)						\
+	"r3 = r8; r3 |= r9; r2 = r6; r2 += r3; if r2 >= r7 goto 9f;"	\
+	index "r0 = *(u8 *)(r6 + 0); r0 = r3;"
+PKT_LOAD(index_or, __success, CHECKED_OR("r6 += r3;"))
+PKT_LOAD(index_or_sum_bad, BAD_PKT, CHECKED_OR("r6 += r8; r6 += r9;"))
+
+/* The log has the length. The number of its sym can change. */
+PKT_LOAD(length_in_log,
+	 __success __log_level(2) __msg("pkt_len=1*sym{{[0-9]+}}"),
+	 "r2 = r6; r2 += r8; if r2 >= r7 goto 9f; r6 += r8; r0 = *(u8 *)(r6 + 0);")
+
+/* A 32-bit op on a pointer clears the upper half of the number that it makes */
+#define LOW_HALF(shift, off)						\
+	"r2 = r6; r2 += 16; if r2 > r7 goto 9f;"			\
+	"r2 = r7; w2 += 1; r2 >>= " #shift "; r6 += r2; r0 = *(u8 *)(r6 + " #off ");"
+PKT_LOAD(low_half, __success, LOW_HALF(32, 15))
+PKT_LOAD(low_half_off_bad, BAD_PKT, LOW_HALF(32, 16))
+PKT_LOAD(low_half_shift_bad, BAD_PKT, LOW_HALF(31, 15))
+
+#define LOW_HALF_OP(op)							\
+	"r2 = r6; r2 += 16; if r2 > r7 goto 9f;"			\
+	"r2 = r6; " op " r2 >>= 32; r6 += r2; r0 = *(u8 *)(r6 + 15);"
+PKT_LOAD(low_half_or, __success, LOW_HALF_OP("w2 |= 1;"))
+PKT_LOAD(low_half_or64_bad, BAD_PKT, LOW_HALF_OP("r2 |= 1;"))
+PKT_LOAD(low_half_xor, __success, LOW_HALF_OP("w2 ^= w7;"))
+PKT_LOAD(low_half_xor64_bad, BAD_PKT, LOW_HALF_OP("r2 ^= r7;"))
+
+/* The checked bytes are a lower bound of the length */
+PKT_LOAD(min_len, __success,
+	"r2 = r6; r2 += 14; if r2 > r7 goto 9f;"
+	"r2 = r7; r2 -= r6; r2 -= r8; if r2 s< 14 goto 9f;"
+	"r6 += r8; r0 = *(u8 *)(r6 + 13);")
+PKT_LOAD(min_len_bad, BAD_PKT,
+	"r2 = r6; r2 += 14; if r2 > r7 goto 9f;"
+	"r2 = r7; r2 -= r6; if r2 == r8 goto +0;"
+	"r0 = *(u8 *)(r6 + 14);")
+
+/* if (end - data < x + 4) return; *(u32 *)(data + x); */
+#define REST_ABOVE(off)							\
+	"r2 = r7; r2 -= r6; r3 = r9; r3 += 4; if r2 < r3 goto 9f;"	\
+	"r6 += r9; r0 = *(u32 *)(r6 + " #off ");"
+
+PKT_LOAD(rest_above, __success, REST_ABOVE(0))
+PKT_LOAD(rest_above_bad, BAD_PKT, REST_ABOVE(1))
+
+/* The length has one value, also after a join */
+#define EXACT_LEN(test, off)						\
+	test "if r8 > 7 goto 1f; r9 = 0;"				\
+"1:"	"r0 = *(u8 *)(r6 + " #off "); r0 += r9;"
+
+PKT_LOAD(exact_len, __success, EXACT_LEN("r2 = r6; r2 += 64; if r2 != r7 goto 9f;", 63))
+PKT_LOAD(exact_len_bad, BAD_PKT, EXACT_LEN("r2 = r6; r2 += 64; if r2 != r7 goto 9f;", 64))
+PKT_LOAD(exact_len_diff, __success, EXACT_LEN("r2 = r7; r2 -= r6; if r2 != 64 goto 9f;", 63))
+PKT_LOAD(exact_len_diff_bad, BAD_PKT, EXACT_LEN("r2 = r7; r2 -= r6; if r2 != 64 goto 9f;", 64))
+
+/* n = data_end - data; data[n - 1]; The packet has a byte if data is not data_end. */
+#define LAST_BYTE(test, off)						\
+	test "r2 = r7; r2 -= r6; if r2 > 255 goto 9f;"			\
+	"r6 += r2; r0 = *(u8 *)(r6 " #off ");"
+
+PKT_LOAD(last_byte, __success, LAST_BYTE("if r6 == r7 goto 9f;", -1))
+PKT_LOAD(last_byte_swapped, __success, LAST_BYTE("if r7 == r6 goto 9f;", -1))
+PKT_LOAD(last_byte_no_test_bad, BAD_PKT, LAST_BYTE("", -1))
+PKT_LOAD(last_byte_wrong_way_bad, BAD_PKT, LAST_BYTE("if r6 != r7 goto 9f;", -1))
+PKT_LOAD(last_byte_off_bad, BAD_PKT, LAST_BYTE("if r6 == r7 goto 9f;", -2))
+
+/* The load overwrites its own address. A store and a wide load. */
+#define AT_INDEX(insn)							\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
+	"r3 = r9; r3 += 2; if r3 > r8 goto 9f; r6 += r9;" insn
+
+PKT_LOAD(wide_load, __success, AT_INDEX("r6 = *(u16 *)(r6 + 0);"))
+PKT_LOAD(wide_load_bad, BAD_PKT, AT_INDEX("r6 = *(u32 *)(r6 + 0);"))
+PKT_LOAD(store, __success, AT_INDEX("*(u16 *)(r6 + 0) = r8;"))
+PKT_LOAD(store_bad, BAD_PKT, AT_INDEX("*(u16 *)(r6 + 1) = r8;"))
+PKT_LOAD(store_imm_bad, BAD_PKT, AT_INDEX("*(u32 *)(r6 + 0) = 0;"))
+
+/* For the compiler __sk_buff->data is a u32, so it can compare 32 bits. That is a 64-bit jump. */
+PKT_LOAD(jmp32_gt, __success, "r2 = r6; r2 += 4; if w2 > w7 goto 9f; r0 = *(u8 *)(r6 + 3);")
+PKT_LOAD(jmp32_gt_bad, BAD_PKT, "r2 = r6; r2 += 4; if w2 > w7 goto 9f; r0 = *(u8 *)(r6 + 4);")
+PKT_LOAD(jmp32_ge, __success, "if w6 >= w7 goto 9f; r0 = *(u8 *)(r6 + 0);")
+PKT_LOAD(jmp32_ge_bad, BAD_PKT, "if w6 >= w7 goto 9f; r0 = *(u8 *)(r6 + 1);")
+PKT_LOAD(jmp32_len, __success,
+	"r2 = r6; r2 += r8; if w2 >= w7 goto 9f; r6 += r8; r0 = *(u8 *)(r6 + 0);")
+PKT_LOAD(jmp32_len_bad, BAD_PKT,
+	"r2 = r6; r2 += r8; if w2 > w7 goto 9f; r6 += r8; r0 = *(u8 *)(r6 + 0);")
+/* The jump has pointers on one path and numbers on the other. It stays as it is. */
+#define TWO_KINDS							\
+	"r2 = r6; r2 += 4; r3 = r7;"					\
+	"if r8 > 7 goto 1f; r2 = r8; r3 = r9;"				\
+"1:"	"if w2 > w3 goto 9f;"
+PKT_LOAD(jmp32_two_kinds, __success, TWO_KINDS "r0 = 0;")
+PKT_LOAD(jmp32_two_kinds_bad, BAD_PKT, TWO_KINDS "if r8 <= 7 goto 9f; r0 = *(u8 *)(r6 + 3);")
+/* The same, but the path with the numbers comes first */
+#define TWO_KINDS_SWAPPED						\
+	"r2 = r6; r2 += 4; r3 = r7;"					\
+	"if r8 > 7 goto 2f; goto 1f; 2: r2 = r8; r3 = r9;"		\
+"1:"	"if w2 > w3 goto 9f;"
+PKT_LOAD(jmp32_two_kinds_swapped, __success, TWO_KINDS_SWAPPED "r0 = 0;")
+PKT_LOAD(jmp32_two_kinds_swapped_bad, BAD_PKT,
+	TWO_KINDS_SWAPPED "if r8 > 7 goto 9f; r0 = *(u8 *)(r6 + 3);")
+/* The first pass has no proof for r2 += r3, so r2 is a number in it. The jump has two pointers. */
+#define UNPROVEN_OPERAND(off)						\
+	"r3 = r9; r3 <<= 56; r4 = 0;"					\
+	"if r8 > 7 goto 1f; r3 = r9; r4 = 1;"				\
+"1:"	"if r4 != 1 goto 9f; r2 = r6; r2 += r3; r2 += 1;"		\
+	"if w2 > w7 goto 9f; r6 += r3; r0 = *(u8 *)(r6 + " #off ");"
+PKT_LOAD(jmp32_unproven, __success, UNPROVEN_OPERAND(0))
+PKT_LOAD(jmp32_unproven_bad, BAD_PKT, UNPROVEN_OPERAND(1))
+/* The first pass loads a number from one of the two slots, the next pass loads a pointer */
+#define UNPROVEN_SLOT(off)						\
+	"r2 = r6; *(u64 *)(r10 - 16) = r2; r2 += 4; *(u64 *)(r10 - 8) = r2;" \
+	"r9 &= 1; r9 <<= 3; r3 = r10; r3 += -16; r3 += r9; r3 = *(u64 *)(r3 + 0);" \
+	"r4 = r3; r4 += 14; if w4 > w7 goto 9f; r0 = *(u8 *)(r3 + " #off ");"
+PKT_LOAD(jmp32_slot, __success, UNPROVEN_SLOT(13))
+PKT_LOAD(jmp32_slot_bad, BAD_PKT, UNPROVEN_SLOT(14))
+/* The jump does not use r0 */
+PKT_LOAD(jmp32_imm_bad, BAD_PKT,
+	"r2 = r6; r2 += 4; r0 = r7; if w2 > 0 goto 9f; r0 = *(u8 *)(r6 + 3);")
+/* Only a comparison of two pointers gets 64 bits */
+PKT_LOAD(jmp32_ptrs, __success __xlated("if r6 > r7 goto"), "if w6 > w7 goto 9f; r0 = 1;")
+PKT_LOAD(jmp32_jset, __success __xlated("if w6 & w7 goto"), "if w6 & w7 goto 9f; r0 = 1;")
+PKT_LOAD(jmp32_number_ptr, __success __xlated("if w8 > w7 goto"), "if w8 > w7 goto 9f; r0 = 1;")
+PKT_LOAD(jmp32_ptr_number, __success __xlated("if w7 > w8 goto"), "if w7 > w8 goto 9f; r0 = 1;")
+
+/* The largest offset of r2 is above the longest packet, that of the byte is not */
+#define FAR_END(off)							\
+	"r8 = *(u32 *)(r1 + %[mark]); r8 &= 0x1fffffff;"		\
+	"r2 = r6; r2 += r8; if r2 >= r7 goto 9f;"			\
+	"r2 += 8; r0 = *(u8 *)(r2 - " #off ");"
+PKT_LOAD(far_end, __success __skip_without_far_pkt_ptr, FAR_END(8))
+PKT_LOAD(far_end_bad, BAD_PKT, FAR_END(7))
+
+/* A jump finds r2 behind data_end, or at it. The bytes in front of r2 can be in the packet. */
+#define OUTSIDE __failure __msg("offset is outside of the packet")
+#define BACK_FROM_BEHIND(off)						\
+	"if r6 >= r7 goto 9f; r2 = r6; r2 += 8; if r2 <= r7 goto 9f;"	\
+	"r0 = *(u8 *)(r2 - " #off ");"
+#define BACK_FROM_END(off)						\
+	"r2 = r6; r2 += r8; r2 += 1; if r2 > r7 goto 9f; if r2 < r7 goto 9f;" \
+	"r0 = *(u8 *)(r2 - " #off ");"
+PKT_LOAD(back_from_behind, __success, BACK_FROM_BEHIND(8))
+PKT_LOAD(back_from_behind_bad, OUTSIDE, BACK_FROM_BEHIND(7))
+PKT_LOAD(back_from_end, __success, BACK_FROM_END(1))
+PKT_LOAD(back_from_end_bad, OUTSIDE, BACK_FROM_END(0))
+
+/* p < data_end: one byte is at p, also if p is data */
+PKT_LOAD(first_byte, __success, "if r6 >= r7 goto 9f; r0 = *(u8 *)(r6 + 0);")
+PKT_LOAD(first_byte_swapped, __success, "if r7 <= r6 goto 9f; r0 = *(u8 *)(r6 + 0);")
+PKT_LOAD(first_byte_bad, BAD_PKT, "if r6 > r7 goto 9f; r0 = *(u8 *)(r6 + 0);")
+
+/* A jump of a register against itself always goes the same way, wherever the pointer is */
+#define SELF(move, op)							\
+	move "if r6 " op " r6 goto 1f; goto 9f; 1: r0 = *(u8 *)(r6 + 100);"
+#define MAYBE_BEFORE	"r6 += r8; r6 += -3;"
+#define AHEAD		"r6 += r8; r6 += 4;"
+#define FAR_BEHIND	"r8 = *(u32 *)(r1 + %[mark]); r8 &= 0x1fffffff; r6 += r8; r6 += r8;"
+PKT_LOAD(self_gt_before, __success, SELF(MAYBE_BEFORE, ">"))
+PKT_LOAD(self_ge_before_bad, BAD_PKT, SELF(MAYBE_BEFORE, ">="))
+PKT_LOAD(self_gt_ahead, __success, SELF(AHEAD, ">"))
+PKT_LOAD(self_ge_ahead_bad, BAD_PKT, SELF(AHEAD, ">="))
+PKT_LOAD(self_gt_behind, __success, SELF(FAR_BEHIND, ">"))
+PKT_LOAD(self_ge_behind_bad, BAD_PKT, SELF(FAR_BEHIND, ">="))
+PKT_LOAD(second_byte_bad, BAD_PKT, "if r6 >= r7 goto 9f; r0 = *(u8 *)(r6 + 1);")
+
+/* The length keeps its lower bound when the header length turns out to be a constant */
+#define KNOWN_HEADER(off)						\
+	"r8 &= 60; r2 = r6; r2 += r8; if r2 > r7 goto 9f;"		\
+	"r3 = r9; r3 &= 20; r3 += r6; r3 += 80; if r3 > r7 goto 9f;"	\
+	"if r8 != 20 goto 9f; r6 += r8; r0 = *(u8 *)(r6 + " #off ");"
+PKT_LOAD(known_header, __success, KNOWN_HEADER(59))
+PKT_LOAD(known_header_bad, BAD_PKT, KNOWN_HEADER(60))
+
+/* if (p + len > data_end) return; if (p + len > data_end) p[1000]; */
+#define CHECKED_TWICE(test)						\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
+	"if " test " goto 1f; goto 9f;"					\
+"1:"	"r0 = *(u8 *)(r6 + 1000);"
+PKT_LOAD(checked_twice, __success, CHECKED_TWICE("r2 > r7"))
+PKT_LOAD(checked_twice_swapped, __success, CHECKED_TWICE("r7 < r2"))
+PKT_LOAD(checked_twice_bad, BAD_PKT, CHECKED_TWICE("r2 >= r7"))
+
+/* A constant offset below the smallest checked length */
+PKT_LOAD(const_index, __success,
+	"if r8 < 4 goto 9f; r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+	"r0 = *(u8 *)(r6 + 3);")
+PKT_LOAD(const_index_bad, BAD_PKT,
+	"if r8 < 4 goto 9f; r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+	"r0 = *(u8 *)(r6 + 4);")
+
+/* for (end = p + len; p < end; p++) *p; */
+#define WALK(step)							\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
+"1:"	"if r6 >= r2 goto 9f;"						\
+	"r0 = *(u8 *)(r6 + 0); r6 += " #step "; goto 1b;"
+
+PKT_LOAD(walk, __success, WALK(1))
+PKT_LOAD(walk_step, __success, WALK(3))
+PKT_LOAD(walk_bad, BAD_PKT,
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+"1:"	"if r6 > r2 goto 9f;"
+	"r0 = *(u8 *)(r6 + 0); r6 += 1; goto 1b;")
+
+/* TLV options: only the end of the options is compared with the end of the packet */
+#define OPTIONS(need)							\
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
+	"r9 = 0;"							\
+"1:"	"r9 += 1; if r9 > 40 goto 9f;"					\
+	"r3 = r6; r3 += " #need "; if r3 > r2 goto 9f;"			\
+	"r0 = *(u8 *)(r6 + 1); r6 += r0; goto 1b;"
+
+PKT_LOAD(options, __success, OPTIONS(2))
+PKT_LOAD(options_bad, BAD_PKT, OPTIONS(1))
+
+/* r8 = data_meta, r6 = data, r7 = data_end, r9 = 0..255 */
+#define META_LOAD(name, verdict, body)					\
+SEC("xdp")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[data_meta]);"				\
+	"r9 = *(u32 *)(r1 + %[rx_queue_index]);"			\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r9 &= 255;"							\
+	body								\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(data_meta, offsetof(struct xdp_md, data_meta)),	\
+	   __imm_const(rx_queue_index, offsetof(struct xdp_md, rx_queue_index)), \
+	   __imm_const(data, offsetof(struct xdp_md, data)),		\
+	   __imm_const(data_end, offsetof(struct xdp_md, data_end))	\
+	: __clobber_all);						\
+}
+
+/* The packet has an offset that the metadata does not have */
+#define META_INDEX(ptr)							\
+	"r2 = r6; r2 += r9; if r2 >= r7 goto 9f;"			\
+	ptr "r2 += r9; r0 = *(u8 *)(r2 + 0);"
+META_LOAD(meta_index, __success, META_INDEX("r2 = r6;"))
+META_LOAD(meta_index_bad, BAD_PKT, META_INDEX("r2 = r8;"))
+
+/* p < data: one byte is at p, also if p is data_meta. The length does not help here. */
+META_LOAD(meta_first_byte, __success, "if r8 >= r6 goto 9f; r0 = *(u8 *)(r8 + 0);")
+META_LOAD(meta_first_byte_bad, BAD_PKT, "if r8 > r6 goto 9f; r0 = *(u8 *)(r8 + 0);")
+META_LOAD(meta_second_byte_bad, BAD_PKT, "if r8 >= r6 goto 9f; r0 = *(u8 *)(r8 + 1);")
+
+/* The bytes that are checked in the metadata are not in the packet */
+#define META_LAST_BYTES(check)						\
+	"r2 = r8; r2 += 4; if r2 > r6 goto 9f;" check			\
+	"r2 = r7; r2 -= r6; if r2 > 1500 goto 9f;"			\
+	"r6 += r2; r0 = *(u8 *)(r6 - 4); r0 = *(u8 *)(r8 + 3);"
+META_LOAD(meta_last_bytes, __success, META_LAST_BYTES("r2 = r6; r2 += 4; if r2 > r7 goto 9f;"))
+META_LOAD(meta_last_bytes_bad, BAD_PKT, META_LAST_BYTES(""))
+
+/* An offset from data_meta says nothing about the same offset from data */
+META_LOAD(meta_to_end_bad, BAD_PKT,
+	  "r2 = r8; r2 += 8; if r2 > r7 goto 9f; r0 = *(u8 *)(r6 + 7);")
+META_LOAD(meta_index_to_end_bad, BAD_PKT,
+	  "r2 = r8; r2 += r9; if r2 >= r7 goto 9f; r6 += r9; r0 = *(u8 *)(r6 + 0);")
+
+/* r9 <= 15 if both pointers start at data */
+#define META_AND_DATA(ptr)						\
+	"r2 = r6; r2 += 16; if r2 > r7 goto 9f;"			\
+	ptr "r2 += r9; r3 = r6; r3 += 15; if r2 > r3 goto 9f;"		\
+	"r6 += r9; r0 = *(u8 *)(r6 + 0);"
+META_LOAD(meta_and_data, __success, META_AND_DATA("r2 = r6;"))
+META_LOAD(meta_and_data_bad, BAD_PKT, META_AND_DATA("r2 = r8;"))
+
+/* Two parts of the packet in one call */
+#define TWO_PARTS(name, verdict, checked, len)				\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 = *(u32 *)(r1 + %[priority]);"				\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r8 &= 60;"							\
+	"r9 &= 252;"							\
+	"r3 = r6; r3 += r8; r2 = r3; r2 += " checked ";"		\
+	"if r2 > r7 goto 9f;"						\
+	"r1 = r6; r2 = r8; r4 = " len "; r5 = 0;"			\
+	"call %[bpf_csum_diff];"					\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_csum_diff),					\
+	   __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),	\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+TWO_PARTS(two_parts, __success, "r9", "r9")
+TWO_PARTS(two_parts_bad, BAD_PKT, "r8", "r9")
+
+/* A length belongs to one version of the packet */
+#define OLD_LEN(name, verdict, change)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r9 = r1;"							\
+	"r8 = *(u32 *)(r1 + %[data_end]);"				\
+	"r3 = *(u32 *)(r1 + %[data]);"					\
+	"r8 -= r3;"							\
+	"if r8 > 1500 goto 9f;"						\
+	change								\
+	"r4 = r8;"							\
+	"r1 = 0;"							\
+	"r2 = 0;"							\
+	"r5 = 0;"							\
+	"call %[bpf_csum_diff];"					\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_csum_diff),					\
+	   __imm(bpf_skb_pull_data),					\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+OLD_LEN(same_packet, __success,
+	"r7 = *(u32 *)(r9 + %[data_end]);"
+	"r3 = *(u32 *)(r9 + %[data]);")
+OLD_LEN(old_len_bad, BAD_PKT,
+	"r1 = r9; r2 = 0; call %[bpf_skb_pull_data];"
+	"r7 = *(u32 *)(r9 + %[data_end]);"
+	"r3 = *(u32 *)(r9 + %[data]);")
+OLD_LEN(old_len_new_compare_bad, BAD_PKT,
+	"r1 = r9; r2 = 0; call %[bpf_skb_pull_data];"
+	"r7 = *(u32 *)(r9 + %[data_end]);"
+	"r3 = *(u32 *)(r9 + %[data]);"
+	"r1 = r7; r1 -= r3; if r1 > 1500 goto 9f;")
+
+/* The callee changes the packet. The caller has the old length. */
+static __noinline __used __naked int change_packet(void)
+{
+	asm volatile (
+	"r2 = 0;"
+	"call %[bpf_skb_pull_data];"
+	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_skb_pull_data) : __clobber_all);
+}
+
+OLD_LEN(old_len_after_call_bad, BAD_PKT,
+	"r1 = r9; call change_packet;"
+	"r7 = *(u32 *)(r9 + %[data_end]);"
+	"r3 = *(u32 *)(r9 + %[data]);")
+
+/* The callee has the check, or the caller has it */
+static __noinline __used __naked int csum_checked(void)
+{
+	asm volatile (
+	"r5 = r1; r5 += r2; if r5 > r3 goto 1f;"
+	"r4 = r2; r3 = r1; r1 = 0; r2 = 0; r5 = 0;"
+	"call %[bpf_csum_diff];"
+"1:"	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_csum_diff) : __clobber_all);
+}
+
+PKT_TEST(callee_checks, __success,
+	"r1 = r6; r2 = r8; r3 = r7; call csum_checked; r3 = r10; r3 += -8; r4 = 0;")
+
+static __noinline __used __naked int csum_unchecked(void)
+{
+	asm volatile (
+	"r4 = r2; r3 = r1; r1 = 0; r2 = 0; r5 = 0;"
+	"call %[bpf_csum_diff];"
+	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_csum_diff) : __clobber_all);
+}
+
+PKT_TEST(caller_checks, __success,
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+	"r1 = r6; r2 = r8; call csum_unchecked; r3 = r10; r3 += -8; r4 = 0;")
+PKT_TEST(caller_checks_bad, BAD_PKT,
+	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"
+	"r1 = r6; r2 = r8; r2 += 1; call csum_unchecked; r3 = r10; r3 += -8; r4 = 0;")
+
+/* The size is r8 + 1 on one path, r8 + 2 on the other. The join after the call keeps the larger */
+#define JOIN_DISTANCES(first, second, checked)				\
+	"if r9 > 7 goto 1f;"						\
+	"r5 = r8; r5 += " first "; goto 2f;"				\
+"1:"	"r5 = r8; r5 += " second ";"					\
+"2:"	"*(u64 *)(r10 - 16) = r5;"					\
+	"r1 = 0; r2 = 0; r3 = 0; r4 = 0; r5 = 0;"			\
+	"call %[bpf_csum_diff];"					\
+	"r2 = r6; r2 += r8; r2 += " checked "; if r2 > r7 goto 9f;"	\
+	"r3 = r6; r4 = *(u64 *)(r10 - 16);"
+
+PKT_TEST(join_distances, __success, JOIN_DISTANCES("1", "2", "2"))
+PKT_TEST(join_distances_bad, BAD_PKT, JOIN_DISTANCES("1", "2", "1"))
+PKT_TEST(join_distances_swapped, __success, JOIN_DISTANCES("2", "1", "2"))
+PKT_TEST(join_distances_swapped_bad, BAD_PKT, JOIN_DISTANCES("2", "1", "1"))
+
+/* The callee is entered with fewer and fewer bytes behind the pointer. No loop is around that. */
+static __noinline __used __naked int four_bytes(void)
+{
+	asm volatile (
+	"r0 = *(u8 *)(r1 + 0);"
+	"r1 = *(u8 *)(r1 + 3);"
+	"r0 += r1;"
+	"exit;"
+	::: __clobber_all);
+}
+
+#define FOUR_BYTES_TWICE(second)					\
+	"r3 = r6; r3 += 16; if r3 > r7 goto 9f;"			\
+	"r1 = r6; call four_bytes;"					\
+	"r1 = r6; r1 += " second "; call four_bytes;" \
+	"r3 = r6; r4 = 16;"
+
+PKT_TEST(callee_twice, __success, FOUR_BYTES_TWICE("12"))
+PKT_TEST(callee_twice_bad, BAD_PKT, FOUR_BYTES_TWICE("13"))
+
+/* The size is what is left. Only the caller knows that it is not negative. */
+static __noinline __used __naked int csum_rest(void)
+{
+	asm volatile (
+	"r4 = r2; r4 -= r1; if r4 s> 64 goto 1f;"
+	"r3 = r1; r1 = 0; r2 = 0; r5 = 0;"
+	"call %[bpf_csum_diff];"
+"1:"	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_csum_diff) : __clobber_all);
+}
+
+PKT_TEST(rest_in_callee, __success,
+	"r1 = r6; r1 += 14; if r1 > r7 goto 9f;"
+	"r2 = r7; call csum_rest; r3 = r10; r3 += -8; r4 = 0;")
+PKT_TEST(rest_in_callee_bad, __failure __msg("R4 min value is negative"),
+	"r1 = r6; r1 += 14; r2 = r1; r2 += -1; if r2 > r7 goto 9f;"
+	"r2 = r7; call csum_rest; r3 = r10; r3 += -8; r4 = 0;")
+
+/* What people write in C. test_tcp_custom_syncookie.c and xdp_synproxy_kern.c have this. */
+SEC("tc")
+__success
+int tcp_header_csum(struct __sk_buff *skb)
+{
+	void *data = (void *)(long)skb->data, *data_end = (void *)(long)skb->data_end;
+	struct tcphdr *tcp = data + sizeof(struct ethhdr) + sizeof(struct iphdr);
+	__u32 len;
+
+	if ((void *)(tcp + 1) > data_end)
+		return 0;
+	len = tcp->doff * 4;
+	if (len < sizeof(*tcp) || (void *)tcp + len > data_end)
+		return 0;
+	return bpf_csum_diff(0, 0, (void *)tcp, len, 0) & 1;
+}
+
+SEC("xdp")
+__success
+int payload_csum(struct xdp_md *ctx)
+{
+	void *data = (void *)(long)ctx->data, *data_end = (void *)(long)ctx->data_end;
+	void *payload = data + sizeof(struct ethhdr);
+	__u64 len;
+
+	if (payload > data_end)
+		return XDP_PASS;
+	len = data_end - payload;
+	if (len > 1500)
+		return XDP_PASS;
+	return bpf_csum_diff(0, 0, payload, len, 0) & 1 ? XDP_PASS : XDP_DROP;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_loop.c b/tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
new file mode 100644
index 0000000000..fa2ca587c3
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
@@ -0,0 +1,766 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Loops that only the end of the packet stops */
+#include <linux/bpf.h>
+#include <bpf/bpf_endian.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+/*
+ * GCC unrolls all loops for BPF, and it can compute the value of a pointer after a loop from
+ * data_end. The verifier refuses some of the correct loops then.
+ */
+#ifdef __clang__
+#define CLANG_LOOP __skip_without_far_pkt_ptr
+#else
+#define CLANG_LOOP __skip("GCC unrolls the loop or computes with data_end")
+#endif
+
+#define BAD_PKT __failure __msg("invalid access to packet")
+#define DATA(ctx) ((void *)(long)(ctx)->data)
+#define DATA_END(ctx) ((void *)(long)(ctx)->data_end)
+#define LOAD(type, p) (*(volatile type *)(p))
+
+/* @good and @bad are two versions of a condition, an offset or a size */
+#define PKT_LOOP(sec, type, name, good, bad, ...)			\
+static __always_inline int __##name(type *ctx, const int x)		\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	__u8 *p = data;							\
+	__u32 sum = 0;							\
+									\
+	__VA_ARGS__							\
+	return sum & 1;							\
+}									\
+									\
+SEC(sec) __success CLANG_LOOP						\
+int name(type *ctx)							\
+{									\
+	return __##name(ctx, good);					\
+}									\
+									\
+SEC(sec) BAD_PKT CLANG_LOOP						\
+int name##_bad(type *ctx)						\
+{									\
+	return __##name(ctx, bad);					\
+}
+
+#define SKB_LOOP(...) PKT_LOOP("tc", struct __sk_buff, __VA_ARGS__)
+#define XDP_LOOP(...) PKT_LOOP("xdp", struct xdp_md, __VA_ARGS__)
+/* here data and data_end are 64-bit pointers for the compiler too */
+#define MSG_LOOP(...) PKT_LOOP("sk_msg", struct sk_msg_md, __VA_ARGS__)
+
+#define end8 ((__u8 *)end)
+
+/* Without the rules for the cost these loops need ten times the insns, or many more */
+#define FEW_INSNS __log_level(4) __msg("processed {{[0-9]{2,3} }}insns")
+
+/* The packet limits the trips, so there is no may_goto */
+__log_level(2) __msg("has trip count 67108863")
+int words(struct __sk_buff *ctx);
+SKB_LOOP(words, 8, 7,
+	 for (; p + x <= end8; p += 8)
+		sum += LOAD(__u64, p);)
+/* the compiler can put the test at the end of the loop */
+FEW_INSNS int words_test_last(struct __sk_buff *ctx);
+SKB_LOOP(words_test_last, 8, 7,
+	 if (p + 8 <= end8)
+		do {
+			sum += LOAD(__u64, p);
+			p += 8;
+			barrier_var(p);
+		} while (p + x <= end8);)
+/*
+ * Each bit is a branch, and the verifier comes back to its other side when the loop has settled.
+ * If these states do not meet the loop header, they go on trip by trip, and this is refused.
+ */
+__log_level(4) __msg("processed {{[0-9]{2,4} }}insns")
+int crc32(struct xdp_md *ctx);
+XDP_LOOP(crc32, 1, 0,
+	 __u32 crc = ~0U;
+
+	 if (p + 1 > end8)
+		return 0;
+	 p += 14 + (*p & 15) * 4;
+	 if (p + 1 <= end8)
+		do {
+			crc ^= *p++;
+			for (int i = 0; i < 8; i++)
+				crc = (crc >> 1) ^ (crc & 1 ? 0xedb88320 : 0);
+		} while (p + x <= end8);
+	 sum = crc;)
+/* the pointer that loads is a step behind the one that is tested */
+SKB_LOOP(words_behind, 4, 3,
+	 for (;;) {
+		__u8 *word = p;
+
+		p += x;
+		barrier_var(p);
+		if (p > end8)
+			break;
+		sum += LOAD(__u32, word);
+	 })
+/* the same, but the test is a step further than the pointer that moves */
+#define TEST_A_STEP_FURTHER						\
+	 for (;;) {							\
+		__u8 *word = p;						\
+									\
+		p += 4;							\
+		barrier_var(p);						\
+		if (p + 4 > end8)					\
+			break;						\
+		sum += LOAD(__u32, word + x);				\
+	 }
+SKB_LOOP(words_two_behind, 4, 5, TEST_A_STEP_FURTHER)
+/* the load needs less than the test shows */
+SKB_LOOP(words_and_gap, 0, 6, TEST_A_STEP_FURTHER)
+/* the pointer that loads is a step ahead, it can be behind the longest packet */
+SKB_LOOP(bytes_ahead, 4, 3,
+	 while (p < end8) {
+		p += 4;
+		barrier_var(p);
+		sum += LOAD(__u8, p - x);
+	 })
+SKB_LOOP(bytes_step_7, 7, 6,
+	 for (; p + x <= end8; p += 7)
+		sum += LOAD(__u32, p + 3);)
+SKB_LOOP(words_by_diff, 8, 7,
+	 for (; end - (void *)p >= x; p += 8)
+		sum += LOAD(__u64, p);)
+SKB_LOOP(bytes, 0, 1,
+	 for (; p < end8; p++)
+		sum += LOAD(__u8, p + x);)
+MSG_LOOP(msg_bytes, 0, 1,
+	 for (; p < end8; p++)
+		sum += LOAD(__u8, p + x);)
+/* a step of 2 can jump over the end */
+MSG_LOOP(bytes_until_end, 1, 2,
+	 for (; p != end8; p += x)
+		sum += LOAD(__u8, p);)
+MSG_LOOP(bytes_by_index, 0, 1,
+	 __u32 i;
+
+	 for (i = 0; i < end - data; i++)
+		sum += LOAD(__u8, p + i + x);)
+/* the rest gets smaller while the pointer moves */
+SKB_LOOP(words_and_rest, 4, 5,
+	 __u64 rest = end - data;
+
+	 for (; rest >= 4; rest -= 4, p += x)
+		sum += LOAD(__u32, p);)
+
+/* The last bytes have a loop of their own. It needs what the first loop shows about the length */
+SKB_LOOP(words_then_bytes, 0, 1,
+	 for (; p + 4 <= end8; p += 4)
+		sum += LOAD(__u32, p);
+	 for (; p < end8; p++)
+		sum += LOAD(__u8, p + x);)
+SKB_LOOP(blocks_words_bytes, 0, 1,
+	 for (; p + 64 <= end8; p += 64)
+		sum += LOAD(__u64, p) + LOAD(__u64, p + 56);
+	 for (; p + 8 <= end8; p += 8)
+		sum += LOAD(__u64, p);
+	 for (; p < end8; p++)
+		sum += LOAD(__u8, p + x);)
+
+/*
+ * Copy what is left to a buffer of 8 bytes. The jumps give the length an upper bound, and no
+ * register has it when they are done.
+ */
+#define REST_IN_BUF(name, verdict, ...)					\
+SEC("tc") verdict							\
+int name(struct __sk_buff *ctx)						\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	__u8 *p = data, buf[8] = {};					\
+	__u32 sum = 0;							\
+	__u64 rest;							\
+									\
+	__VA_ARGS__							\
+	rest = end8 - p;						\
+	barrier_var(rest);						\
+	if (rest)							\
+		bpf_skb_load_bytes(ctx, (void *)p - data, buf, rest);	\
+	return (sum + buf[0]) & 1;					\
+}
+#define BAD_BUF __failure __msg("memory, len pair leads to invalid memory access")
+
+REST_IN_BUF(rest_in_buf, __success CLANG_LOOP,
+	    for (; p + 8 <= end8; p += 8)
+		sum += LOAD(__u64, p);)
+REST_IN_BUF(rest_in_buf_bad, BAD_BUF CLANG_LOOP,
+	    for (; p + 10 <= end8; p += 8)
+		sum += LOAD(__u64, p);)
+/* one of two upper bounds, the larger one stays */
+REST_IN_BUF(two_limits, __success,
+	    if (ctx->mark ? p + 4 <= end8 : p + 9 <= end8)
+		return 0;)
+REST_IN_BUF(two_limits_bad, BAD_BUF,
+	    if (ctx->mark ? p + 4 <= end8 : p + 10 <= end8)
+		return 0;)
+/* no upper bound for the path that skips the jump */
+REST_IN_BUF(limit_for_one_path_bad, BAD_BUF,
+	    if (ctx->mark ? p + 8 <= end8 : ctx->priority)
+		return 0;)
+
+struct rest_ctx {
+	__u64 rest;
+};
+
+static int drop_byte(__u32 i, struct rest_ctx *c)
+{
+	if ((__s64)c->rest <= 0)
+		return 1;
+	c->rest--;
+	return 0;
+}
+
+/* If the first trip finds no byte, the length of the packet is 0. It still is the rest. */
+#define DROP_BYTES(name, verdict, off)					\
+SEC("tc") verdict							\
+int name(struct __sk_buff *ctx)						\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	struct rest_ctx c = { end - data };				\
+	__u8 *p = data;							\
+									\
+	bpf_loop(ctx->mark & 15, drop_byte, &c, 0);			\
+	if (!c.rest || c.rest > 100)					\
+		return 0;						\
+	return p[c.rest + off] & 1;					\
+}
+DROP_BYTES(drop_bytes, __success, -1)
+DROP_BYTES(drop_bytes_bad, BAD_PKT, 0)
+
+/* The packet has one length, before and after each trip: see join_known_pkt_len() */
+#define KNOWN_LEN(name, verdict, mask)					\
+SEC("tc") verdict							\
+int name(struct __sk_buff *ctx)						\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	__u32 i = ctx->mark & (mask), sum = 0;				\
+	__u8 *p = data;							\
+									\
+	if (p + 64 != end8)						\
+		return 0;						\
+	while (bpf_get_prandom_u32() & 7)				\
+		sum++;							\
+	return (sum + p[i]) & 1;					\
+}
+KNOWN_LEN(known_len, __success, 63)
+KNOWN_LEN(known_len_bad, BAD_PKT, 64)
+
+/* The program computed the rest before it knew the length */
+#define KNOWN_LEN_REST(name, verdict, cmp)				\
+SEC("tc") verdict							\
+int name(struct __sk_buff *ctx)						\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	__u32 n = ctx->priority, sum = 0;				\
+	__u8 *p = data + (ctx->mark & 31);				\
+	__u64 rest = end8 - p;						\
+									\
+	barrier_var(rest);						\
+	if (data + 64 != end)						\
+		return 0;						\
+	while (bpf_get_prandom_u32() & 7)				\
+		sum++;							\
+	if (n cmp rest)							\
+		return 0;						\
+	return (sum + p[n]) & 1;					\
+}
+KNOWN_LEN_REST(known_len_rest, __success, >=)
+KNOWN_LEN_REST(known_len_rest_bad, BAD_PKT, >)
+
+/* p + rest is data_end, so p gets a constant offset */
+#define KNOWN_END(name, verdict, off)					\
+SEC("tc") verdict							\
+int name(struct __sk_buff *ctx)						\
+{									\
+	void *data = DATA(ctx), *end = DATA_END(ctx);			\
+	__u8 *p = data + (ctx->mark & 31);				\
+	__u64 rest = end8 - p;						\
+									\
+	barrier_var(rest);						\
+	if (data + 64 != end)						\
+		return 0;						\
+	p += rest;							\
+	return p[off] & 1;						\
+}
+KNOWN_END(known_end, __success, -1)
+KNOWN_END(known_end_bad, BAD_PKT, 0)
+
+/* The low 32 bits of data_end - data, which can only be 64, are 64: see expr_low_bits() */
+#define KNOWN_LEN32(name, verdict, off)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r3 = *(u32 *)(r1 + %[data_end]);"				\
+	"r2 = *(u32 *)(r1 + %[data]);"					\
+	"r4 = r2; r4 += 64; if r4 != r3 goto 1f;"			\
+	"w3 -= w2;"							\
+	"r2 += r3;"							\
+	"r0 = *(u8 *)(r2 " off ");"					\
+"1:"	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+KNOWN_LEN32(known_len32, __success, "- 1")
+KNOWN_LEN32(known_len32_bad, BAD_PKT, "+ 0")
+
+/* data - data_end is -64. Without a sign extension the 32 bits are 2^32 - 64. */
+#define NEG_LEN32(name, verdict, ext)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r3 = *(u32 *)(r1 + %[data_end]);"				\
+	"r2 = *(u32 *)(r1 + %[data]);"					\
+	"r4 = r2; r4 += 64; if r4 != r3 goto 1f;"			\
+	"r5 = r2; w5 -= w3;"						\
+	ext								\
+	"r5 += 64;"							\
+	"r2 += r5;"							\
+	"r0 = *(u8 *)(r2 + 63);"					\
+"1:"	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+NEG_LEN32(neg_len32, __success, "r5 <<= 32; r5 s>>= 32;")
+NEG_LEN32(neg_len32_bad, BAD_PKT, "")
+
+/*
+ * w3 is -8 and r3 is 2^32 - 8. If expr_low_bits() took r3 for -8, both ways of the jump would look
+ * dead, and nothing behind it would be checked.
+ */
+#define NEG_CONST32(name, verdict, ext)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r2 = *(u32 *)(r1 + %[mark]);"					\
+	"r0 = 0;"							\
+	"*(u64 *)(r10 - 8) = r0;"					\
+	"r3 = r2; r3 += -8; w3 -= w2;"					\
+	"if w3 s>= 0 goto 1f;"						\
+	ext								\
+	"r2 = r10; r2 += r3;"						\
+	"r0 = *(u8 *)(r2 + 0);"						\
+"1:"	"exit;"								\
+	:: __imm_const(mark, offsetof(struct __sk_buff, mark))		\
+	: __clobber_all);						\
+}
+NEG_CONST32(neg_const32, __success, "r3 <<= 32; r3 s>>= 32;")
+NEG_CONST32(neg_const32_bad,
+	    __failure __msg("invalid unbounded variable-offset read from stack R2"), "")
+
+/*
+ * Two pointers with different steps. In the first trip both are constants, and only the ranges show
+ * that r5 + 8 is in the packet: see join_pkt_dists().
+ */
+#define FIRST_TRIP(name, verdict, off)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r3 = *(u32 *)(r1 + %[data_end]);"				\
+	"r5 = *(u32 *)(r1 + %[data]);"					\
+	"r4 = r5; r4 += 8;"						\
+"1:"	"if r3 < r4 goto 3f;"						\
+	"r0 = 0;"							\
+	"if w3 < w5 goto 2f;"						\
+	"r0 = *(u8 *)(r5 + 7);"						\
+"2:"	"r0 = *(u64 *)(r5 + " off ");"					\
+	"r5 += 2; r4 += 8;"						\
+	"if r3 s>= r5 goto 1b;"						\
+"3:"	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+FIRST_TRIP(first_trip, __success __skip_without_far_pkt_ptr, "0")
+FIRST_TRIP(first_trip_bad, BAD_PKT, "1")
+
+/* A loop with an index, then a call that reads the whole packet */
+FEW_INSNS int len_after_loop(struct __sk_buff *ctx);
+SKB_LOOP(len_after_loop, 0, 1,
+	 __s64 i, len = end - data;
+
+	 for (i = 0; i < len; i++)
+		sum += LOAD(__u8, p + i);
+	 sum += bpf_csum_diff(0, 0, data, len + x, 0);)
+/* the loop reads nothing and has one trip more */
+FEW_INSNS int len_after_count(struct __sk_buff *ctx);
+SKB_LOOP(len_after_count, 0, 1,
+	 __s64 i, len = end - data;
+
+	 for (i = 0; i <= len; i++) {
+		barrier_var(sum);
+		sum = sum * 31 + 7;
+	 }
+	 sum += bpf_csum_diff(0, 0, (__be32 *)p, len + x, 0);)
+/* the trips forget no length that shows how far p is from the end */
+FEW_INSNS int len_after_ptr_loop(struct __sk_buff *ctx);
+SKB_LOOP(len_after_ptr_loop, 0, 1,
+	 for (; p + 1 <= end8; p++)
+		sum += LOAD(__u8, p);
+	 sum += bpf_csum_diff(0, 0, data, end - data + x, 0);)
+
+/* the loop reads nothing, and the packet has one length */
+FEW_INSNS int known_len_after_loop(struct __sk_buff *ctx);
+SKB_LOOP(known_len_after_loop, 0, 1,
+	 if (p + 72 != end8)
+		return 0;
+	 for (; p + 12 < end8; p += 12)
+		barrier_var(sum);
+	 sum += bpf_csum_diff(0, 0, (__be32 *)p, end8 - p + x, 0);)
+
+/* The packet has the number of its records. The access is in the loop, so the length stays */
+SKB_LOOP(counted_records, 48, 47,
+	 __u16 n;
+	 int i;
+
+	 p += 42;
+	 if (p + 24 > end8)
+		return 0;
+	 n = bpf_ntohs(*(__u16 *)(p + 2));
+	 p += 24;
+	 if (n > 30)
+		return 0;
+	 for (i = 0; i < n; i++) {
+		if (p + x > end8)
+			return 0;
+		sum += *(__u32 *)(p + 44);
+		p += 48;
+	 })
+
+/*
+ * Find a TCP option. Only the end of the header is tested against data_end. The trips keep the
+ * length of the packet: the tests are far apart. The default build needs 1150 insns, and 2000
+ * without the length. With other flags of the compiler it needs fewer.
+ */
+__log_level(4) __msg("processed {{([0-9]{2,3}|1[0-5][0-9]{2}) }}insns")
+int tcp_option(struct xdp_md *ctx);
+XDP_LOOP(tcp_option, 0, 1,
+	 __u8 *stop;
+
+	 if (p + 20 > end8)
+		return 0;
+	 stop = p + (p[12] >> 4) * 4;
+	 if (stop > end8)
+		return 0;
+	 p += 20;
+	 while (p + 2 <= stop && *p) {
+		if (*p == 1) {
+			p++;
+			continue;
+		}
+		if (p[1] < 2 || p + p[1] > stop)
+			break;
+		if (*p == 253 && p[1] >= 6)
+			return LOAD(__u32, p + 2 + x) & 1;
+		p += p[1];
+	 })
+
+/* The Internet checksum: words, then the odd byte */
+FEW_INSNS int checksum(struct xdp_md *ctx);
+XDP_LOOP(checksum, 1, 0,
+	 for (; p + 2 <= end8; p += 2)
+		sum += LOAD(__u16, p);
+	 if (p + x <= end8)
+		sum += LOAD(__u8, p);)
+
+/* The loop has two exits. After it p can be the end. */
+MSG_LOOP(find_newline, 4, 3,
+	 while (p < end8 && LOAD(__u8, p) != '\n')
+		p++;
+	 if (p + x <= end8)
+		sum += LOAD(__u32, p);)
+
+/* The packet has the size of each step */
+SKB_LOOP(tlv, 2, 1,
+	 while (p + 2 <= end8) {
+		__u8 len = LOAD(__u8, p + 1);
+
+		if (p + x + len > end8)
+			break;
+		if (len)
+			sum += LOAD(__u8, p + 1 + len);
+		p += 2 + len;
+	 })
+
+/* The step has a small limit, and a cap stops the loop too */
+SKB_LOOP(tlv_with_cap, 4, 3,
+	 for (int i = 0; i < 40 && p + x <= end8; i++) {
+		sum += LOAD(__u8, p + 3);
+		p += LOAD(__u8, p) << 2;
+	 })
+
+/* More trips than the packet has words */
+SKB_LOOP(words_with_cap, 8, 7,
+	 int i;
+
+	 bpf_for(i, 0, 8000) {
+		if (p + x > end8)
+			break;
+		sum += LOAD(__u64, p);
+		p += 8;
+	 })
+
+/* A loop in a loop: records, and the bytes of each record */
+SKB_LOOP(records, 1, 2,
+	 while (p + 1 <= end8) {
+		__u8 *next = p + 1 + LOAD(__u8, p);
+
+		if (next > end8)
+			break;
+		for (p++; p + 1 <= next; p++)
+			sum += LOAD(__u8, p + x - 1);
+	 })
+
+char big[65536 + 8] SEC(".bss.big");
+
+/*
+ * data_end is a limit for the offset of a pointer, but not one of 64k. The first load asks. The
+ * range of the pointer goes into the index when the pointer moves on.
+ */
+static __always_inline int offset_as_index(struct __sk_buff *ctx, __u32 mask, int more)
+{
+	void *data = DATA(ctx), *p = data;
+
+	p += ctx->mark & mask;
+	/* or the compiler takes the index from the mark */
+	barrier_var(p);
+	if (p + more >= DATA_END(ctx) || !LOAD(__u8, p))
+		return 0;
+	p += ctx->priority & 7;
+	barrier_var(p);
+	return LOAD(__u8, big + (p - data));
+}
+
+SEC("tc") __success
+int offset_up_to_64k(struct __sk_buff *ctx)
+{
+	return offset_as_index(ctx, 0xffff, 0);
+}
+
+SEC("tc") __failure __msg("invalid access to map value") __skip_without_far_pkt_ptr
+int offset_up_to_128k_bad(struct __sk_buff *ctx)
+{
+	return offset_as_index(ctx, 0x1ffff, 0);
+}
+
+/* the jump tests another register, the limit goes from there to p */
+SEC("tc") __success __skip_without_far_pkt_ptr
+int offset_before_64k(struct __sk_buff *ctx)
+{
+	return offset_as_index(ctx, 0xffff, 4);
+}
+
+SEC("tc") __failure __msg("invalid access to map value") __skip_without_far_pkt_ptr
+int offset_before_128k_bad(struct __sk_buff *ctx)
+{
+	return offset_as_index(ctx, 0x1ffff, 4);
+}
+
+/*
+ * The check in the loop leaves bytes after r3, and r6 can take one of them in each trip. The limit
+ * of r6 is far away. The verifier must not go there one byte at a time.
+ */
+#define RANGE_FALLS(name, verdict, off)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r8 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 = *(u32 *)(r1 + %[priority]);"				\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"*(u64 *)(r10 - 8) = r6;"					\
+	"r5 = 0;"							\
+	"if r8 > 255 goto 1f;"						\
+	"if r9 <= 200 goto 2f;"						\
+"1:"	"r5 = 1;"							\
+"2:"	"if r5 != 0 goto 9f;"						\
+	"r1 = r6; r1 += 8; if r1 > r7 goto 9f;"				\
+	"r0 = *(u8 *)(r6 + 0); r6 += r0;"				\
+	"r4 = 0;"							\
+"3:"	"if r4 >= 16 goto 5f; r4 += 1;"					\
+	"r1 = *(u64 *)(r10 - 8); r2 = r6; r2 -= r1;"			\
+	"if r2 > 65000 goto 5f;"					\
+	"r1 = %[big] ll; r1 += r2; r0 = *(u8 *)(r1 + 0);"		\
+	"if r8 > r9 goto 4f; r6 += 1;"					\
+"4:"	"r3 = r6; r3 += r9; r1 = r3; r1 += 1; if r1 > r7 goto 5f;"	\
+	"r0 = *(u8 *)(r3 + " #off ");"					\
+	"goto 3b;"							\
+"5:"	"if r5 != 0 goto 9f;"						\
+	"r1 = %[big] ll; r1 += r8; r1 += r9; r0 = *(u8 *)(r1 + 0);"	\
+"9:"	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(priority, offsetof(struct __sk_buff, priority)),	\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end)),	\
+	   __imm_addr(big)						\
+	: __clobber_all);						\
+}
+
+RANGE_FALLS(range_falls, __success FEW_INSNS, 0)
+RANGE_FALLS(range_falls_bad, BAD_PKT, 1)
+
+/* Each trip checks another length. Only the index has a relation to the trips. */
+#define NEW_LEN(name, verdict, test)					\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r7 = *(u32 *)(r1 + %[data_end]);"				\
+	"r6 = *(u32 *)(r1 + %[data]);"					\
+	"r8 = 0;"							\
+"1:"	"r9 = *(u32 *)(r1 + %[mark]);"					\
+	"r9 &= 255;"							\
+	"if " test " goto 2f;"						\
+	"r2 = r6; r2 += r9; if r2 > r7 goto 2f;"			\
+	"r3 = r6; r3 += r8; r0 = *(u8 *)(r3 + 0);"			\
+	"r8 += 1;"							\
+	"goto 1b;"							\
+"2:"	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(data, offsetof(struct __sk_buff, data)),		\
+	   __imm_const(data_end, offsetof(struct __sk_buff, data_end))	\
+	: __clobber_all);						\
+}
+
+NEW_LEN(new_len, __success FEW_INSNS, "r8 >= r9")
+NEW_LEN(new_len_bad, BAD_PKT, "r8 > r9")
+NEW_LEN(new_len_swapped, __success FEW_INSNS, "r9 <= r8")
+NEW_LEN(new_len_swapped_bad, BAD_PKT, "r9 < r8")
+
+/*
+ * The checked range of p gets smaller in the loop. For a packet that must not go on for each byte,
+ * and it must not lose a range that one trip lowers late. The metadata has no length in the
+ * equations, so there the range stays.
+ */
+#define RANGE_LOOP(name, verdict, start, end, body)			\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r9 = *(u32 *)(r1 + %[mark]);"					\
+	"r7 = *(u32 *)(r1 + %[" #end "]);"				\
+	"r6 = *(u32 *)(r1 + %[" #start "]);"				\
+	"r9 &= 7;"							\
+	body								\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_get_prandom_u32), __imm_addr(big),			\
+	   __imm_const(mark, offsetof(struct __sk_buff, mark)),		\
+	   __imm_const(start, offsetof(struct __sk_buff, start)),	\
+	   __imm_const(end, offsetof(struct __sk_buff, end))		\
+	: __clobber_all);						\
+}
+#define RANGE_IN_META(name, verdict, body)				\
+	RANGE_LOOP(meta_ ## name, verdict, data_meta, data, body)
+#define RANGE_IN_PKT(name, verdict, body)				\
+	RANGE_LOOP(pkt_ ## name, verdict, data, data_end, body)
+
+/* The first 14 bytes are checked, and p stays in the first 8. After @still trips it can move. */
+#define AT_START(off, still, all)					\
+	"r2 = r6; r2 += 14; if r2 > r7 goto 9f;"			\
+	"r8 = r6; r8 += r9; r2 = r8; r2 += 40; if r2 > r7 goto 9f;"	\
+	"r6 = 0;"							\
+"1:"	"if r6 >= " #all " goto 9f;"					\
+	"r0 = *(u8 *)(r8 + " #off ");"					\
+	"if r6 < " #still " goto 2f; if r9 > 6 goto 9f;"		\
+	"call %[bpf_get_prandom_u32]; r0 &= 1; r8 += r0; r9 += r0;"	\
+"2:"	"r6 += 1; goto 1b;"
+
+RANGE_IN_META(start, __success, AT_START(6, 500000, 1000000))
+RANGE_IN_META(start_bad, BAD_PKT, AT_START(33, 500, 1000))
+RANGE_IN_PKT(start, __success, AT_START(6, 500000, 1000000))
+RANGE_IN_PKT(start_bad, BAD_PKT, AT_START(33, 500, 1000))
+
+/* p moves once, by 15 bytes. Before that the bound of r9 goes from one constant to the next. */
+#define LATE(off, still, all)						\
+	"r6 += r9; r2 = r6; r2 += 100; if r2 > r7 goto 9f;"		\
+	"r8 = r6; r9 = 0;"						\
+"1:"	"r0 = *(u8 *)(r8 + " #off ");"					\
+	"r1 = %[big] ll; r1 += r9; r1 = *(u8 *)(r1 + 0);"		\
+	"if r9 <= " #still " goto 2f; r8 = r6; r8 += 15;"		\
+"2:"	"call %[bpf_get_prandom_u32];"					\
+	"if r0 == 7 goto 9f; if r0 > 1000 goto 1b;"			\
+	"r9 += 1; if r9 >= " #all " goto 9f; goto 1b;"
+
+RANGE_IN_META(late, __success, LATE(84, 60000, 65000))
+RANGE_IN_META(late_bad, BAD_PKT, LATE(85, 60, 65))
+RANGE_IN_PKT(late, __success, LATE(84, 60000, 65000))
+RANGE_IN_PKT(late_bad, BAD_PKT, LATE(85, 60, 65))
+
+/* Each byte is used for @per trips. The first check is for @len bytes, in the loop it is for 1. */
+#define RARELY(len, per, all, off)					\
+	"r2 = r6; r2 += " #len "; if r2 > r7 goto 9f;"			\
+	"r8 = 0; *(u64 *)(r10 - 8) = r8; *(u64 *)(r10 - 16) = r8;"	\
+"1:"	"r0 = *(u8 *)(r6 + " #off "); r1 = *(u64 *)(r10 - 8);"		\
+	"if r0 > 9 goto 2f; r1 += r0;"					\
+"2:"	"if r0 != 77 goto 3f; r1 = 0;"					\
+"3:"	"*(u64 *)(r10 - 8) = r1; r1 = *(u64 *)(r10 - 16);"		\
+	"r1 += 1; *(u64 *)(r10 - 16) = r1; if r1 < " #per " goto 4f;"	\
+	"r1 = 0; *(u64 *)(r10 - 16) = r1; r9 += 1; if r9 > 800 goto 9f;" \
+	"r6 += 1; r2 = r6; r2 += 1; if r2 > r7 goto 9f;"		\
+"4:"	"r8 += 1; if r8 < " #all " goto 1b;"
+
+RANGE_IN_META(rarely, __success, RARELY(40, 1000, 1000000, 0))
+RANGE_IN_META(rarely_bad, BAD_PKT, RARELY(40, 10, 1000, 1))
+RANGE_IN_META(rarely_long, __success, RARELY(400, 1000, 1000000, 0))
+RANGE_IN_META(rarely_long_bad, BAD_PKT, RARELY(400, 10, 5000, 1))
+RANGE_IN_PKT(rarely, __success, RARELY(40, 1000, 1000000, 0))
+RANGE_IN_PKT(rarely_bad, BAD_PKT, RARELY(40, 10, 1000, 1))
+RANGE_IN_PKT(rarely_long, __success, RARELY(400, 1000, 1000000, 0))
+RANGE_IN_PKT(rarely_long_bad, BAD_PKT, RARELY(400, 10, 5000, 1))
+
+/* The packet can be another one in each trip */
+SEC("xdp") __success
+int new_packet_in_loop(struct xdp_md *ctx)
+{
+	__u32 sum = 0, off;
+
+	for (off = 0; off < 1000; off += 8) {
+		void *data = DATA(ctx), *end = DATA_END(ctx);
+
+		if (data + off + 8 > end)
+			break;
+		sum += LOAD(__u64, data + off);
+		bpf_xdp_adjust_tail(ctx, -1);
+	}
+	return sum & 1 ? XDP_PASS : XDP_DROP;
+}
+
+SEC("xdp") BAD_PKT
+int old_end_in_loop_bad(struct xdp_md *ctx)
+{
+	__u64 rest = DATA_END(ctx) - DATA(ctx);
+	__u32 sum = 0, off;
+
+	for (off = 0; off + 8 <= rest; off += 8) {
+		sum += LOAD(__u64, DATA(ctx) + off);
+		if (sum == 7)
+			bpf_xdp_adjust_tail(ctx, -1);
+	}
+	return sum & 1 ? XDP_PASS : XDP_DROP;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_related_sizes.c b/tools/testing/selftests/bpf/progs/verifier_related_sizes.c
new file mode 100644
index 0000000000..63ad4b6326
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_related_sizes.c
@@ -0,0 +1,463 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+/* An offset and a size, or an index in a part of a buffer: one equation is not enough. */
+
+#define NEGATIVE __failure __msg("R2 min value is negative")
+#define BAD_PAIR __failure __msg("memory, len pair leads to invalid memory access")
+#define BAD_VALUE __failure __msg("invalid access to map value")
+
+char words[64] SEC(".bss.words");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 1);
+	__type(key, __u64);
+	__type(value, __u64);
+} hash SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_RINGBUF);
+	__uint(max_entries, 4096);
+} ringbuf SEC(".maps");
+
+/* r6, r7 and r8 are unknown. @body leaves a pointer in r1 and a size in r2. */
+#define SIZE_TEST(name, verdict, body)					\
+SEC("raw_tp")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns]; r6 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r7 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r8 = r0;"				\
+	body								\
+	"r3 = 0;"							\
+	"call %[bpf_probe_read_kernel];"				\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_ktime_get_ns), __imm(bpf_probe_read_kernel),	\
+	   __imm_addr(words) : __clobber_all);				\
+}
+
+#define WORDS		"r1 = %[words] ll;"
+#define STACK		"r1 = r10; r1 += -64;"
+
+/* if (len > size || off > len) return; read(buf + off, len - off); */
+#define ORDERED(buf, size, test)					\
+	"if r7 > " #size " goto 9f; if " test " goto 9f;"		\
+	buf "r1 += r6; r2 = r7; r2 -= r6;"
+
+SIZE_TEST(ordered_map_value, __success, ORDERED(WORDS, 64, "r6 > r7"))
+SIZE_TEST(ordered_map_value_bad, BAD_PAIR, ORDERED(WORDS, 65, "r6 > r7"))
+SIZE_TEST(ordered_stack, __success, ORDERED(STACK, 64, "r6 > r7"))
+SIZE_TEST(ordered_stack_bad, BAD_PAIR, ORDERED(STACK, 65, "r6 > r7"))
+SIZE_TEST(ordered_signed, __success, "r6 &= 127;" ORDERED(WORDS, 64, "r6 s> r7"))
+SIZE_TEST(wrong_order_bad, NEGATIVE, "r6 &= 63;" ORDERED(WORDS, 64, "r7 > r6"))
+/* the low 32 bits are ordered, the numbers are not */
+SIZE_TEST(ordered_32bit_bad, __failure __msg("unbounded min value is not allowed"),
+	  ORDERED(WORDS, 64, "w6 > w7"))
+
+/* r7 is 1 to 8 above r6, so a test is always true or never */
+#define SIZE_AFTER(test)						\
+	"r6 &= 63; r8 &= 7; r8 += 1; r7 = r6; r7 += r8;"		\
+	WORDS "r2 = 65;"						\
+	"if " test " goto 1f; r2 = 64;"					\
+"1:"
+
+SIZE_TEST(never_lt, __success, SIZE_AFTER("r7 < r6"))
+SIZE_TEST(never_le, __success, SIZE_AFTER("r7 <= r6"))
+SIZE_TEST(never_gt, __success, SIZE_AFTER("r6 > r7"))
+SIZE_TEST(never_ge, __success, SIZE_AFTER("r6 >= r7"))
+SIZE_TEST(never_sgt, __success, SIZE_AFTER("r6 s> r7"))
+SIZE_TEST(always_gt_bad, BAD_PAIR, SIZE_AFTER("r7 > r6"))
+SIZE_TEST(always_ge_bad, BAD_PAIR, SIZE_AFTER("r7 >= r6"))
+
+/* p = buf + off; read(buf, p - buf); */
+#define USED_PART(mask)							\
+	"r6 &= " #mask ";" WORDS "r2 = r1; r2 += r6; r2 -= r1;"
+
+SIZE_TEST(used_part, __success, USED_PART(63))
+SIZE_TEST(used_part_bad, BAD_PAIR, USED_PART(127))
+
+/* p = buf + off; end = buf + 64; n = end - p; if (n > 64) return; read(p, n); */
+#define TO_THE_END(buf, end, sub)					\
+	"r6 &= 63;" buf "r2 = r1; r2 += " #end "; r1 += r6;" sub	\
+	"if r2 > 64 goto 9f;"
+
+SIZE_TEST(to_the_end, __success, TO_THE_END(WORDS, 64, "r2 -= r1;"))
+SIZE_TEST(to_the_end_bad, BAD_PAIR, TO_THE_END(WORDS, 72, "r2 -= r1;"))
+SIZE_TEST(to_the_end_32bit, __success, TO_THE_END(WORDS, 64, "w2 -= w1;"))
+SIZE_TEST(to_the_end_32bit_bad, BAD_PAIR, TO_THE_END(WORDS, 72, "w2 -= w1;"))
+SIZE_TEST(stack_to_the_end, __success, TO_THE_END(STACK, 64, "r2 -= r1;"))
+/* pointers to two objects: the difference is any number */
+SIZE_TEST(two_objects_bad, BAD_PAIR,
+	"r6 &= 63;" WORDS "r2 = r10; r2 -= r1; if r2 > 65 goto 9f;")
+
+/* x - (s32)x is 0 or 2^32: the low bits with a sign are not x - 2^32 * (x >> 32) */
+#define MINUS_SIGNED_LOW_HALF(op)					\
+	op "r7 = r6; r7 <<= 32; r7 s>>= 32; r6 -= r7;"			\
+	WORDS "r1 += r6; r2 = 1;"
+
+SIZE_TEST(signed_low_half, __success, MINUS_SIGNED_LOW_HALF("w6 &= 0x7fffffff;"))
+SIZE_TEST(signed_low_half_bad, __failure __msg("R1 unbounded memory access"),
+	  MINUS_SIGNED_LOW_HALF("w6 = w6;"))
+
+/* The part [off, off + len) is in the buffer. The part [i, i + n) is in that part. */
+#define NESTED(size)							\
+	"r6 &= 127; r7 &= 127; r8 &= 127;"				\
+	"r3 = r6; r3 += r7; if r3 > " #size " goto 9f;"			\
+	"if r8 > r7 goto 9f;"						\
+	WORDS "r1 += r6; r1 += r8; r2 = r7; r2 -= r8;"
+
+SIZE_TEST(nested, __success, NESTED(64))
+SIZE_TEST(nested_bad, BAD_PAIR, NESTED(65))
+
+/* if (a + b > max) return; buf[a + b]; No jump compares two registers. */
+#define TWO_ADDS(max)							\
+	"r6 &= 127; r7 &= 127; r3 = r6; r3 += r7;"			\
+	"if r3 > " #max " goto 9f;"					\
+	WORDS "r1 += r6; r1 += r7; *(u8 *)(r1 + 0) = 0; r2 = 1;"
+
+SIZE_TEST(two_adds, __success, TWO_ADDS(63))
+SIZE_TEST(two_adds_bad, BAD_VALUE, TWO_ADDS(64))
+/* if (a + b > max) return; read(buf + a, b); */
+#define TWO_ARGS(max)							\
+	"r6 &= 127; r7 &= 127; r3 = r6; r3 += r7;"			\
+	"if r3 > " #max " goto 9f; r1 = %[words] ll; r1 += r6; r2 = r7;"
+
+SIZE_TEST(two_args, __success, TWO_ARGS(64))
+SIZE_TEST(two_args_bad, BAD_PAIR, TWO_ARGS(65))
+
+/* The size is masked too: r1 = buf + off; len = (size - off) & 63; */
+#define MASKED_REST(size)						\
+	"r6 &= 63; r7 = " #size "; r7 -= r6;" WORDS "r1 += r6; r2 = r7; w2 &= 63;"
+
+SIZE_TEST(masked_rest, __success, MASKED_REST(64))
+SIZE_TEST(masked_rest_bad, BAD_PAIR, MASKED_REST(65))
+
+/*
+ * for (i = 0; i < 8 && len <= rest; i++) { read(buf + off, len); off += len; rest -= len; }
+ * Each trip changes both numbers that the jump compares, and it gets the next len.
+ */
+#define APPEND(buf, size)						\
+	"r6 = 0; r7 = " #size "; r9 = 0;"				\
+"1:"	"if r8 > r7 goto 9f;"						\
+	buf "r1 += r6; r2 = r8; r3 = 0; call %[bpf_probe_read_kernel];"	\
+	"r6 += r8; r7 -= r8;"						\
+	"call %[bpf_ktime_get_ns]; r8 = r0;"				\
+	"r9 += 1; if r9 < 8 goto 1b;"					\
+	WORDS "r2 = 1;"
+
+SIZE_TEST(append_map_value, __success, APPEND(WORDS, 64))
+SIZE_TEST(append_map_value_bad, BAD_PAIR, APPEND(WORDS, 65))
+SIZE_TEST(append_stack, __success, APPEND(STACK, 64))
+SIZE_TEST(append_stack_bad, BAD_PAIR __log_level(4) __msg("processed {{[0-9]{2} }}insns"),
+	  APPEND(STACK, 65))
+
+/* The loop does not subtract, but rest is 64 - off */
+#define SLIDE(size)							\
+	"r6 &= 31; r7 = " #size "; r7 -= r6; r9 = 0;"			\
+"1:"	"if r8 > r7 goto 9f;"						\
+	WORDS "r1 += r6; r2 = r8; r3 = 0; call %[bpf_probe_read_kernel];" \
+	"r6 += 4; r7 += -4;"						\
+	"call %[bpf_ktime_get_ns]; r8 = r0;"				\
+	"r9 += 1; if r9 < 8 goto 1b;"					\
+	WORDS "r2 = 1;"
+
+SIZE_TEST(slide, __success, SLIDE(64))
+SIZE_TEST(slide_bad, BAD_PAIR, SLIDE(65))
+
+/* The loop writes neither len nor rest = size - (a + b), and no register keeps a + b */
+#define FIXED_REST(size)						\
+	"r6 &= 31; r7 &= 31; r1 = r6; r1 += r7;"			\
+	"r9 = " #size "; r9 -= r1; r1 = 0; *(u64 *)(r10 - 8) = r1;"	\
+"1:"	"if r8 > r9 goto 9f;"						\
+	WORDS "r1 += r6; r1 += r7; r2 = r8; r3 = 0;"			\
+	"call %[bpf_probe_read_kernel];"				\
+	"r1 = *(u64 *)(r10 - 8); r1 += 1; *(u64 *)(r10 - 8) = r1;"	\
+	"if r1 < 8 goto 1b;"						\
+	WORDS "r2 = 1;"
+
+SIZE_TEST(fixed_rest, __success, FIXED_REST(64))
+SIZE_TEST(fixed_rest_bad, BAD_PAIR, FIXED_REST(65))
+
+/* The offset of a pointer into the stack, and the rest of a buffer behind that offset */
+#define SUB_FP(size)							\
+	"r6 &= 63; r9 = r10; r9 += -64; r9 += r6; r9 -= r10; r9 += 64;"	\
+	"r8 = " #size "; r8 -= r6; if r7 > r8 goto 9f;"			\
+	WORDS "r1 += r9; r2 = r7; r3 = 0;"				\
+	"call %[bpf_probe_read_kernel];" WORDS "r2 = 1;"
+
+SIZE_TEST(sub_fp, __success, SUB_FP(64))
+SIZE_TEST(sub_fp_bad, BAD_PAIR, SUB_FP(65))
+
+/* r1 is a pointer into the stack of the caller. How far that is from this stack is not known. */
+static __naked __noinline __used int sub_frames(void)
+{
+	asm volatile (
+	"r2 = r1; r2 -= r10; r2 += 8;"
+	WORDS "r1 += r2;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"exit;"
+	:: __imm_addr(words) : __clobber_all);
+}
+
+#define UNKNOWN_FRAME __failure __msg("unbounded min value is not allowed")
+SIZE_TEST(two_frames_bad, UNKNOWN_FRAME,
+	  "r1 = r10; r1 += -8; call sub_frames;" WORDS "r2 = 1;")
+SIZE_TEST(two_frames_var_bad, UNKNOWN_FRAME,
+	  "r6 &= 7; r1 = r10; r1 += -8; r1 += r6; call sub_frames;" WORDS "r2 = 1;")
+
+/* A binary search that reads the part [low, high) in each trip */
+#define SEARCH(size)							\
+	"if r7 > " #size " goto 9f; r6 = 0; r9 = 0;"			\
+"1:"	"r9 += 1; if r9 > 7 goto 3f; if r6 >= r7 goto 3f;"		\
+	WORDS "r1 += r6; r2 = r7; r2 -= r6; r3 = 0; call %[bpf_probe_read_kernel];" \
+	"call %[bpf_ktime_get_ns]; r8 = r6; r8 += r7; r8 >>= 1;"	\
+	"if r0 == 0 goto 2f; r6 = r8; r6 += 1; goto 1b;"		\
+"2:"	"r7 = r8; goto 1b;"						\
+"3:"	WORDS "r2 = 1;"
+
+SIZE_TEST(search, __success, SEARCH(64))
+SIZE_TEST(search_bad, BAD_PAIR, SEARCH(65))
+
+/* if (off + len > size || i >= len) return; buf[off + i]; */
+#define INDEX_TEST(name, verdict, size, test)				\
+SEC("raw_tp")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns]; r6 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r7 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r8 = r0;"				\
+	"r6 &= 127; r7 &= 127; r8 &= 127;"				\
+	"r3 = r6; r3 += r7; if r3 > " #size " goto 9f;"			\
+	"if " test " goto 9f;"						\
+	"r6 += r8;"							\
+	"r1 = %[words] ll; r1 += r6;"					\
+	"r0 = *(u8 *)(r1 + 0);"						\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_ktime_get_ns), __imm_addr(words) : __clobber_all);	\
+}
+
+/*
+ * The proof needs "x = off + i" and "off + len <= size". There are 32 more sums with x, and no form
+ * of the sum may count twice against the limit of 64.
+ */
+#define SLOTS_8(X, a, b, c, d, e, f, g, h) X(a) X(b) X(c) X(d) X(e) X(f) X(g) X(h)
+#define SLOTS_32(X)							\
+	SLOTS_8(X, 8, 16, 24, 32, 40, 48, 56, 64)			\
+	SLOTS_8(X, 72, 80, 88, 96, 104, 112, 120, 128)			\
+	SLOTS_8(X, 136, 144, 152, 160, 168, 176, 184, 192)		\
+	SLOTS_8(X, 200, 208, 216, 224, 232, 240, 248, 256)
+#define MAKE_SUM(slot)							\
+	"call %[bpf_ktime_get_ns]; r0 &= 1023; r0 += r6; *(u64 *)(r10 - " #slot ") = r0;"
+#define USE_SUM(slot)	"r1 = *(u64 *)(r10 - " #slot "); r0 += r1;"
+
+#define MANY_SUMS(name, verdict, size)					\
+SEC("raw_tp")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns]; r6 = r0; r6 &= 127;"			\
+	SLOTS_32(MAKE_SUM)						\
+	"call %[bpf_ktime_get_ns]; r7 = r0; r7 &= 127;"			\
+	"call %[bpf_ktime_get_ns]; r8 = r0; r8 &= 127;"			\
+	"r3 = r7; r3 += r8; if r3 > " #size " goto 9f;"			\
+	"if r6 < r7 goto 9f; r9 = r6; r9 -= r7; if r9 >= r8 goto 9f;"	\
+	"r1 = %[words] ll; r1 += r6; r0 = *(u8 *)(r1 + 0);"		\
+	"r0 += r3; r0 += r7; r0 += r8; r0 += r9;"			\
+	SLOTS_32(USE_SUM)						\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_ktime_get_ns), __imm_addr(words) : __clobber_all);	\
+}
+
+MANY_SUMS(many_sums, __success, 64)
+MANY_SUMS(many_sums_bad, BAD_VALUE, 65)
+
+INDEX_TEST(index_in_part, __success, 64, "r8 >= r7")
+INDEX_TEST(index_in_part_bad, BAD_VALUE, 65, "r8 >= r7")
+INDEX_TEST(index_in_part_gt_bad, BAD_VALUE, 64, "r8 > r7")
+
+/* if (a + b > max) return; use(buf + a + b); The range of the pointer is larger. */
+#define FAR_TEST(name, verdict, use)					\
+SEC("raw_tp")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns]; r6 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r7 = r0;"				\
+	"call %[bpf_ktime_get_ns]; r8 = r0;"				\
+	"r1 = %[ringbuf] ll; r2 = 64; r3 = 0;"				\
+	"call %[bpf_ringbuf_reserve];"					\
+	"if r0 == 0 goto 9f;"						\
+	"r9 = r0;"							\
+	"r6 &= 127; r7 &= 127; r8 &= 127;"				\
+	"r4 = r6; r4 += r7;"						\
+	use								\
+"8:"	"r1 = r9; r2 = 0;"						\
+	"call %[bpf_ringbuf_discard];"					\
+"9:"									\
+	"r0 = 0;"							\
+	"exit;"								\
+	:: __imm(bpf_ktime_get_ns), __imm(bpf_probe_read_kernel),	\
+	   __imm(bpf_map_lookup_elem), __imm(bpf_map_update_elem),	\
+	   __imm(bpf_ringbuf_reserve), __imm(bpf_ringbuf_discard),	\
+	   __imm_addr(hash), __imm_addr(ringbuf), __imm_addr(words) : __clobber_all); \
+}
+
+__noinline __used int read_u64(__u64 *p)
+{
+	return p ? *p & 1 : 0;
+}
+
+#define FAR(max, buf)	"if r4 > " #max " goto 8f;" buf "r1 += r6; r1 += r7;"
+#define READ(size)	"r2 = " size "; r3 = 0; call %[bpf_probe_read_kernel];"
+#define READ_1_TO_8	"r2 = r8; r2 &= 7; r2 += 1; r3 = 0; call %[bpf_probe_read_kernel];"
+#define KEY		"r2 = r1; r1 = %[hash] ll; call %[bpf_map_lookup_elem];"
+#define VALUE								\
+	"r3 = r1; r2 = r10; r2 += -8; r4 = 0; *(u64 *)(r2 + 0) = r4;"	\
+	"r1 = %[hash] ll; call %[bpf_map_update_elem];"
+#define BYTE		"*(u8 *)(r1 + 0) = 0;"
+
+FAR_TEST(far_const_size, __success, FAR(56, WORDS) READ("8"))
+FAR_TEST(far_const_size_bad, BAD_VALUE, FAR(57, WORDS) READ("8"))
+FAR_TEST(far_size, __success, FAR(56, WORDS) READ_1_TO_8)
+FAR_TEST(far_size_bad, BAD_PAIR, FAR(57, WORDS) READ_1_TO_8)
+FAR_TEST(far_key, __success, FAR(56, WORDS) KEY)
+FAR_TEST(far_key_bad, BAD_VALUE, FAR(57, WORDS) KEY)
+FAR_TEST(far_value, __success, FAR(56, WORDS) VALUE)
+FAR_TEST(far_value_bad, BAD_VALUE, FAR(57, WORDS) VALUE)
+FAR_TEST(far_arg, __success, FAR(56, WORDS) "call read_u64;")
+FAR_TEST(far_arg_bad, BAD_VALUE, FAR(57, WORDS) "call read_u64;")
+FAR_TEST(far_stack, __success, FAR(63, STACK) BYTE)
+FAR_TEST(far_stack_bad, __failure __msg("invalid variable-offset write to stack R1"),
+	 FAR(64, STACK) BYTE)
+FAR_TEST(far_ringbuf, __success, FAR(63, "r1 = r9;") BYTE)
+FAR_TEST(far_ringbuf_bad, __failure __msg("invalid access to memory"), FAR(64, "r1 = r9;") BYTE)
+
+#define ORDERED_RINGBUF(max)						\
+	"if r7 > " #max " goto 8f; if r6 > r7 goto 8f;"			\
+	"r1 = r9; r1 += r6; r2 = r7; r2 -= r6; r3 = 0; call %[bpf_probe_read_kernel];"
+FAR_TEST(ordered_ringbuf, __success, ORDERED_RINGBUF(64))
+FAR_TEST(ordered_ringbuf_bad, BAD_PAIR, ORDERED_RINGBUF(65))
+
+/* The range of the pointer is below the end, but it is not 8 bytes below */
+#define WIDE(max)							\
+	"if r6 > 31 goto 8f; if r7 > 31 goto 8f;"			\
+	FAR(max, WORDS) "r5 = 0; *(u64 *)(r1 + 0) = r5;"
+FAR_TEST(far_wide, __success, WIDE(56))
+FAR_TEST(far_wide_bad, BAD_VALUE, WIDE(57))
+
+/* write(buf + off, size - off); The register behind buf + size is still there. */
+#define SPILL(size)							\
+	"*(u64 *)(r10 - 72) = r10;"					\
+	"r6 &= 31; r1 = r10; r1 += -128; r1 += r6; r2 = " #size "; r2 -= r6; r3 = 0;" \
+	"call %[bpf_probe_read_kernel];"				\
+	"r1 = *(u64 *)(r10 - 72); r0 = *(u64 *)(r1 - 72);"
+FAR_TEST(spill_behind_buf, __success, SPILL(56))
+FAR_TEST(spill_behind_buf_bad, __failure __msg("R1 invalid mem access 'scalar'"), SPILL(57))
+
+/* The low bits of a number are not above it: 64 - r6 is 0..64, and r2 gets its low 4 bits */
+#define LOW_BITS_OF_REST(max)						\
+	"if r6 > " #max " goto 9f; r3 = r6; r2 = 64; r2 -= r3; w2 &= 15;" WORDS "r1 += r6;"
+SIZE_TEST(low_bits_of_rest, __success, LOW_BITS_OF_REST(64))
+SIZE_TEST(low_bits_of_rest_bad, BAD_PAIR, LOW_BITS_OF_REST(65))
+
+/* The bytes up to the next multiple of 16 */
+#define PADDING(max)							\
+	"if r6 > " #max " goto 9f; r7 = r6; r7 &= 15; r2 = 16; r2 -= r7;" WORDS "r1 += r6;"
+SIZE_TEST(padding, __success, PADDING(63))
+SIZE_TEST(padding_bad, BAD_PAIR, PADDING(64))
+
+struct buf_lock {
+	char buf[64];
+	struct bpf_spin_lock lock;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct buf_lock);
+} buf_lock SEC(".maps");
+
+struct buf_lock_more {
+	char buf[64];
+	struct bpf_spin_lock lock;
+	char more[188];
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct buf_lock_more);
+} buf_lock_more SEC(".maps");
+
+/*
+ * len = min(size - off, max); read(v->buf + off, len);
+ * The largest off plus the largest len fits in the map value, but it reaches the lock.
+ */
+#define LOCK_TEST(name, verdict, map, size, max)			\
+SEC("tc")								\
+verdict									\
+__naked void name(void)							\
+{									\
+	asm volatile (							\
+	"r1 = 0; *(u32 *)(r10 - 4) = r1; r2 = r10; r2 += -4;"		\
+	"r1 = %[" #map "] ll; call %[bpf_map_lookup_elem];"		\
+	"if r0 == 0 goto 9f; r6 = r0; call %[bpf_get_prandom_u32];"	\
+	"r0 &= 63; r2 = " #size "; r2 -= r0;"				\
+	"if r2 <= " #max " goto 1f; r2 = " #max ";"			\
+"1:"	"r1 = r6; r1 += r0; r3 = 0; call %[bpf_probe_read_kernel];"	\
+"9:"	"r0 = 0; exit;"							\
+	:: __imm(bpf_map_lookup_elem), __imm(bpf_get_prandom_u32),	\
+	   __imm(bpf_probe_read_kernel), __imm_addr(map)		\
+	: __clobber_all);						\
+}
+
+#define BAD_LOCK __failure __msg("bpf_spin_lock cannot be accessed directly by load/store")
+
+LOCK_TEST(lock_behind_buf, __success, buf_lock, 64, 4)
+LOCK_TEST(lock_behind_buf_bad, BAD_LOCK, buf_lock, 65, 4)
+LOCK_TEST(lock_in_value, __success, buf_lock_more, 64, 64)
+LOCK_TEST(lock_in_value_bad, BAD_LOCK, buf_lock_more, 65, 65)
+
+/* Nothing uses the two numbers after the jump, so their distance is no reason for more passes */
+SEC("socket")
+__failure __msg("R1 invalid mem access 'scalar'")
+__log_level(4) __msg("processed {{[0-9]{2} }}insns")
+__naked void unused_after_jump_bad(void)
+{
+	asm volatile (
+	"call %[bpf_get_prandom_u32];"
+	"r6 = r0;"
+	"call %[bpf_get_prandom_u32];"
+	"r7 = r0;"
+	"r1 = 0;"
+	".rept 24;"
+	"r1 += 1;"
+	".endr;"
+	"if r6 >= r7 goto 1f;"
+	"r0 = *(u64 *)(r1 + 0);"
+"1:"
+	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+char _license[] SEC("license") = "GPL";

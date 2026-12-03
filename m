Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327932;
	b=vD/tEdvAKcd6kZg+KU30gu/qBm/FmitZJnBYXLWzt+4Lw7BV+qE14qpijHVMzpJToPOi
	 HC2NTIIr3Nm4QyzGSySEeu3TDoIY4O11xsSQfDOap5g/CjjWxD7ayaXJvkmaHbV/bSEp4
	 Jpcq1/QkICR+B7wNBbIG2lOvgOuo5XNhspal4I49el6xEhy00mEVm1S0DH/5stenYQlk2
	 Fcx+4kf10NFqDlcyvYvV2CI7fUE9YTVL6Wc59Jb1hZFB2EVf4HsW3KapiyMTKa7MD078W
	 +8YSxALie/qWRwG+febuag2uVp9Y5adzXAVXMSDL/13vRVHIvJ6QoUsGFFiuvZjIkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yP4K3b/kUZLhql95SQmvZnODmFc309HA2Zp3G0QT99U=;
	b=h0lbdx+3V+Bu/4qZWM9sToRPkRF4qGBpyuSffTOlxqXqDzcBOty9uW62s7f6mazOyk2e
	 1W+JS396qs4y0FhuP7+0Tw3jEWOsK1n4b+xCNg0VZol4alatxIS416qztjuP5eEiwXbGR
	 mlsUjZwqSm33245uWaPXBoY2Xu2QhPBlPpEjG4EoZCjwujvigqRM8YukPEYuLRzVvV6yy
	 zQkanKmtcxAcKb9+RFrTP4z6W4v4qm3hCGgXlh4edLwdR5CnEL7Qb+5tdeSq+HbUE+Y4e
	 kz7DgUebALjvGGuzj1b/0HfVIqr5KqQ4sP3r8a2EDMpJkSDTN5clD9htiedRQi2QrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbSRqz+v;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0339A606A686
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 19:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0339A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbSRqz+v
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cded3aee68bso113321a12.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 11:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327931; x=1796932731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yP4K3b/kUZLhql95SQmvZnODmFc309HA2Zp3G0QT99U=;
        b=WbSRqz+vlYa3bbaYEPqoDUHy6xbCo2uhMlk8eGGi8LkcerIFNXmrmWiT5BBI3JT8ok
         +7g430apvvN6iD138IFAiz3wB3B1cRDAlxctM4xAekkuDXTnqIvJzL1/8bS0FcAJWXwY
         ik+7SlGJhj/vnOg7Fj5KXvD0L6q39K8f0BnDI4nnOcHBfBiVyGQ8xNiZJFH7Kah2YJ36
         mkuqRER3FDXxp5escjzJeqy6+GZ6l9Tq5yWa0TQudxP2100YEaw9mGa0dWLtC5CNO6rL
         uieM4WEw6r+Ulc29AeehMzxXvcN5NJSUZU55JqbYNi1dNUsrZqP+VtFZQnDMfKlsMCmL
         k8MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327931; x=1796932731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yP4K3b/kUZLhql95SQmvZnODmFc309HA2Zp3G0QT99U=;
        b=LE4cfJBQjrDQJCcIgTjE0gYMOLngxBGHe0v3AYRrcFZ9H+83pfJNhePn5xDNlBH/0r
         +/OJfai+0sF4k36ZrviWlmFQuNoqk7aevG3bVMxE6K3yDG2aTP43dwx5Jnjg/lA0FPy3
         epdLMZ6g90y/NI6u6/SH0mM5sI3ai6E/pVmBPEY3Vc/DYxeR4/UP/9zPP2BJnnkkc5iu
         VfgTRTtfA1pZBiUr9yXCqjigksYkRBqyMSLrAiWKDbUUT9uSteud9YCYpYQTpHkDMbq2
         uRryBn1Yml2RzA2TAhUYPxVjFJVzPPxnC4MLoqy2QWsPxpjqMGmL6DGRe94ySTujfKGF
         /dVA==
X-Gm-Message-State: APuU4Z+UZWVzUFKvY5SUB6twImV3F+qKwCURDKxAeKt//rSjvqz+15Xr
	cMqgTrsG6drLM+8UpotR0WHS+lSWQi0dHDVO5Pal13m+aD1psK27bos7+yovAQ==
X-Gm-Gg: AZFdTZdRqfdVQfWCR8bsPN4F2rvZH72NrCEBib9mTVQ0Hidwq0E74t89T3TrdMPUQFJ
	PgWU0KAr0om70b3g2gTL2GgaJ6IUCgd8Pzs32dxfre6PiX6P/ZWHZX2NyhJSY0GsDWy58SuAM/d
	jbnadIPKAr6vbWSOg6H+haolIENDRGt7pbCRwgAoSqMpVWZaM8CL2WPPPaa/cUUVPHBrxi3L+Pl
	Fq0iQeGizyD2Z1pb8DjN3fHU0lh/xH4Toh7Tzr+ij3Q6pEJkZWS0r5r64EbJa45wFl5QOC+1tNA
	pKA/miufEPNqOL6LcK6jJKsZvmI5dTUPpzpxCX2TBbV6ZGEfCU6AFr7EkKfUV+Uni46mniGdvN6
	ariCXrQCvdZo4BP4kdbGcLTM6KsO+BruQ6hUpFl0c8vMCLRZLeWKNum6dKD6sT8pMz60Rq/XhLU
	0NP/GJ4zM7VOVDB3KbCZMnUdet7C159CCKsFvWwJpsU/9ZS0xYTx9pDCoe+qPr7e1Ys7Vk6Wvk4
	y6mD9yXrKZ9dsmVozU/M3ZDsXNZE1gfoGDf5xfF/BGdoYV9wgEbSXWV0+Ei7+UnwiLh2cap6tln
	xz08OQfgPmafnmrIrrR5iDNr2bqr6DrCE7coHERV9aEl55PPELR9bDlsELCxDzRohR2NtUUUtLs
	omf38j34cZqzoGY5THWt58nqzGDnAtqk61ALFncxPZmZzwXROKAHFz6cbFVSfM5bNSQGpXZuanA
	==
X-Received: by 2002:a05:6a20:6a21:b0:3eb:50c9:b3c6 with SMTP id adf61e73a8af0-413f9dbdf52mr2452015637.22.1796327931007;
        Thu, 03 Dec 2026 11:58:51 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461bcbsm47650a12.3.2026.12.03.11.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:50 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test walks over the stack and joins of map values
Date: Thu,  3 Dec 2026 19:58:23 +0000
Message-ID: <20261203195823.4058490-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
References: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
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

Check that a pointer that moves up does not fill from the slots below it,
that a widened range can still read and write there, and that values of
two maps are joined only if both are plain and have one id.
Make a dynptr of the argument of a global function.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../testing/selftests/bpf/progs/dynptr_fail.c |  19 ++
 .../selftests/bpf/progs/verifier_partition.c  | 248 +++++++++++++++++-
 2 files changed, 266 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/dynptr_fail.c b/tools/testing/selftests/bpf/progs/dynptr_fail.c
index 232886dcfc57..186be986d412 100644
--- a/tools/testing/selftests/bpf/progs/dynptr_fail.c
+++ b/tools/testing/selftests/bpf/progs/dynptr_fail.c
@@ -708,6 +708,25 @@ int dynptr_from_mem_invalid_api(void *ctx)
 	return 0;
 }
 
+__weak int write_through_dynptr(long *p __arg_nonnull)
+{
+	struct bpf_dynptr ptr;
+	long v = 42;
+
+	bpf_dynptr_from_mem(p, sizeof(*p), 0, &ptr);
+	return bpf_dynptr_write(&ptr, 0, &v, sizeof(v), 0);
+}
+
+SEC("?syscall")
+__success __retval(42)
+int dynptr_from_global_func_arg(void *ctx)
+{
+	long x = 0;
+
+	write_through_dynptr(&x);
+	return x;
+}
+
 /* Cannot create dynptr from dynptr data */
 SEC("?raw_tp")
 __failure __msg("Unsupported reg type mem for bpf_dynptr_from_mem data")
diff --git a/tools/testing/selftests/bpf/progs/verifier_partition.c b/tools/testing/selftests/bpf/progs/verifier_partition.c
index dec2cd3dd95a..456684bdb0d9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_partition.c
+++ b/tools/testing/selftests/bpf/progs/verifier_partition.c
@@ -28,7 +28,8 @@ char small[14] SEC(".data.small");
 	__imm_addr(map2k), __imm(bpf_get_prandom_u32),			\
 	__imm(bpf_map_lookup_elem), __imm(bpf_loop), __imm_addr(ringbuf),	\
 	__imm(bpf_ringbuf_reserve), __imm(bpf_ringbuf_discard),		\
-	__imm(bpf_get_current_comm), __imm_addr(small) : __clobber_all)
+	__imm(bpf_get_current_comm), __imm_addr(small),			\
+	__imm(bpf_ringbuf_output) : __clobber_all)
 
 /* r9 = value of map2k */
 #define VALUE_IN_R9							\
@@ -1307,6 +1308,92 @@ __naked void atomic_through_ptr(void)
 	ASM(ONE_OF_TWO_PTRS("r9", "r9") "r2 = 1; lock *(u64 *)(r1 + 8) += r2;" EXIT_AT_9);
 }
 
+/* r6 goes around in fp-264..fp-8. The widened range has fp-272, which nothing reads. */
+SEC("kprobe")
+__description("widen: the cursor of a ring has a dead slot in its range")
+__success INSNS(4)
+__naked void ring_above_dead_slot(void)
+{
+	ASM(VALUE_IN_R9
+	"*(u64 *)(r10 - 272) = 1;"
+	"r1 = r10; r1 += -264; r2 = 256; call %[bpf_get_current_comm];"
+	"r7 = 0; r8 = 0; r6 = r10; r6 += -136;"
+"1:	r1 = *(u32 *)(r6 + 0); r8 += r1; r6 += 4;"
+	"r1 = r10; r1 += -8;"
+	"if r6 < r1 goto +2; r6 = r10; r6 += -264;"
+	"r0 = *(u8 *)(r9 + 18);"
+	"if r0 != 1 goto +2; r6 = r10; r6 += -256;"
+	"if r7 != 1000 goto +2; r6 = r10; r6 += -264;"
+	"r7 += 1;"
+	"r0 = *(u8 *)(r9 + 19);"
+	"if r0 != 0 goto 1b;"
+	"*(u64 *)(r9 + 48) = r8;"
+	EXIT_AT_9);
+}
+
+SEC("tc")
+__description("widen: the cursor of a ring stores above a spilled pointer")
+__success
+__naked void ring_above_spill(void)
+{
+	ASM(VALUE_IN_R9
+	"*(u64 *)(r10 - 72) = r9;"
+	"r7 = r10; r7 += -64;"
+	"r1 = *(u64 *)(r9 + 8);"
+	"if r1 == 0 goto 2f;"
+	"r8 = r10; r6 = r10; r6 += -16;"
+	"goto 3f;"
+"1:	r1 = *(u64 *)(r9 + 8);"
+	"if r1 != 0 goto 3f;"
+"2:	r1 = %[ringbuf] ll; r2 = r7; r3 = 64; r4 = 0; call %[bpf_ringbuf_output];"
+	"r1 = *(u64 *)(r10 - 72);"
+	"r0 = *(u8 *)(r1 + 0);"
+	"exit;"
+"3:	*(u64 *)(r6 + 0) = r1; r6 += 8;"
+	"if r6 < r8 goto 1b;"
+	"r6 = r7;"
+	"goto 1b;"
+	EXIT_AT_9);
+}
+
+/* r6 goes over the words from @first in steps of @step. fp-40 is set on one path only. */
+#define WALK_STACK(first, step)						\
+	VALUE_IN_R9							\
+	"*(u64 *)(r10 - 16) = r9; *(u64 *)(r10 - 24) = r9; *(u64 *)(r10 - 32) = r9;" \
+	RANDOM_BIT							\
+	"if r0 == 0 goto +1;"						\
+	"*(u64 *)(r10 - 40) = r9;"					\
+	"r6 = r10; r6 += " #first "; r7 = 0;"				\
+"1:	r1 = *(u64 *)(r6 + 0);"						\
+	"r0 = *(u8 *)(r1 + 0);"						\
+	"r6 += " #step "; r7 += 1;"					\
+	"if r7 < 3 goto 1b;"						\
+	EXIT_AT_9
+
+SEC("tc")
+__description("fork: a pointer that moves up does not fill from the slots below")
+__success __log_level(2) __msg("from 15 to 16: pruned")
+__naked void walk_stack_up(void)
+{
+	ASM(WALK_STACK(-32, 8));
+}
+
+SEC("tc")
+__description("fork: a pointer that moves down")
+__success
+__naked void walk_stack_down(void)
+{
+	ASM(WALK_STACK(-16, -8));
+}
+
+SEC("tc")
+__description("fork: a pointer that moves down to a slot that is not set")
+__failure __msg("R1 invalid mem access 'scalar'")
+__naked void walk_stack_down_bad(void)
+{
+	ASM(WALK_STACK(-24, -8));
+}
+
 char large[64] SEC(".data.large");
 
 #define SUM_BY_BPF_FOR(off)						\
@@ -1335,6 +1422,165 @@ int index_from_bpf_for_bad(void *ctx)
 	SUM_BY_BPF_FOR(14);
 }
 
+#define HASH(name, flags, value_type)					\
+struct {								\
+	__uint(type, BPF_MAP_TYPE_HASH);				\
+	__uint(map_flags, flags);					\
+	__uint(max_entries, 2);						\
+	__type(key, int);						\
+	__type(value, value_type);					\
+} name SEC(".maps")
+
+struct locked2k {
+	struct bpf_spin_lock lock;
+	char b[2044];
+};
+
+HASH(first2k, 0, struct bytes2k);
+HASH(hash2k, 0, struct bytes2k);
+HASH(rdonly2k, BPF_F_RDONLY_PROG, struct bytes2k);
+HASH(locked2k, 0, struct locked2k);
+HASH(hash8, 0, long);
+
+#define LOOKUP(map)	"r1 = %[" #map "] ll; r2 = r10; r2 += -8; call %[bpf_map_lookup_elem];"
+#define RANDOM_KEY	"call %[bpf_get_prandom_u32]; *(u64 *)(r10 - 8) = r0;"
+
+#define MEM_ASM(map, ...)						\
+	asm volatile (__VA_ARGS__ EXIT_AT_9				\
+	:: __imm_addr(first2k), __imm_addr(hash2k), [other]"i"(&map),	\
+	__imm_addr(map2k),						\
+	__imm(bpf_get_prandom_u32), __imm(bpf_map_lookup_elem),		\
+	__imm(bpf_dynptr_from_mem) : __clobber_all)
+
+/* r0 = value of first2k or of @map */
+#define FIRST_OR(map, ...)						\
+	MEM_ASM(map, RANDOM_KEY						\
+	"if r0 > 9 goto 1f;" LOOKUP(first2k) "goto 2f;"			\
+"1:"	LOOKUP(other)							\
+"2:	if r0 == 0 goto 9f;" __VA_ARGS__)
+
+SEC("tc")
+__description("mem: values of two maps are joined")
+__success __log_level(2) __msg("R0=mem(id={{[0-9]+}},sz=2048)") __not_msg("pass 1")
+__naked void two_maps(void)
+{
+	FIRST_OR(hash2k, "*(u8 *)(r0 + 2047) = 0;");
+}
+
+SEC("tc")
+__description("mem: each trip has a new value")
+__success __log_level(2) __msg("R0=mem(id={{[0-9]+}},sz=2048)") __not_msg("pass 1")
+__naked void two_maps_loop(void)
+{
+	MEM_ASM(hash2k, RANDOM_KEY LOOKUP(first2k)
+"1:	if r0 == 0 goto 9f; *(u8 *)(r0 + 2047) = 0;" LOOKUP(other) MAY_GOTO(1) "goto 1b;");
+}
+
+SEC("tc")
+__description("mem: out of both values")
+__failure __msg("value_size=2048 off=2048 size=1")
+__naked void two_maps_bad(void)
+{
+	FIRST_OR(hash2k, "*(u8 *)(r0 + 2048) = 0;");
+}
+
+SEC("tc")
+__description("mem: dynptr to a value of one of two maps")
+__success __log_level(2) __msg("R0=mem(id={{[0-9]+}},sz=2048)") __not_msg("pass 1")
+__naked void two_maps_dynptr(void)
+{
+	FIRST_OR(hash2k, "r1 = r0; r2 = 2048; r3 = 0; r4 = r10; r4 += -24;"
+		 "call %[bpf_dynptr_from_mem];");
+}
+
+/* Only the maps are kept apart, not the 512 pairs of numbers */
+SEC("tc")
+__description("mem: the offset goes with the map")
+__success INSNS(3)
+__naked void offset_goes_with_map(void)
+{
+	MEM_ASM(hash2k, RANDOM_KEY
+	"if r0 > 9 goto 1f;" LOOKUP(first2k) "r6 = 0; r7 = 1000; goto 2f;"
+"1:"	LOOKUP(other) "r6 = 1000; r7 = 0;"
+"2:	if r0 == 0 goto 9f;"
+	".irp n, 1, 2, 4, 8, 16, 32, 64, 128, 256;"
+	"r3 = *(u8 *)(r0 + \\n);"
+	"if r3 == 0 goto +2; r6 += \\n; goto +1; r7 += \\n;"
+	".endr;"
+	"r0 += r6; r0 += r7; *(u8 *)(r0 + 0) = 0;");
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct bytes2k);
+} array2k SEC(".maps");
+
+SEC("tc")
+__description("mem: the map tells that two pointers have one object")
+__success __log_level(2) __not_msg("pass 1")
+__naked void two_maps_one_value(void)
+{
+	MEM_ASM(array2k, RANDOM_KEY
+	"if r0 > 9 goto 1f;" LOOKUP(map2k) "r6 = r0;" LOOKUP(map2k) "goto 2f;"
+"1:"	LOOKUP(other) "r6 = r0;" LOOKUP(other)
+"2:	if r0 == 0 goto 9f; if r6 == 0 goto 9f;"
+	"r6 += 2048;"
+"3:	*(u8 *)(r0 + 0) = 0; r0 += 1;"
+	"if r0 < r6 goto 3b;");
+}
+
+SEC("tc")
+__description("mem: one value is read-only")
+__failure __msg("write into map forbidden")
+__naked void two_maps_rdonly(void)
+{
+	FIRST_OR(rdonly2k, "*(u8 *)(r0 + 0) = 0;");
+}
+
+SEC("tc")
+__description("mem: one value has a lock")
+__failure __msg("bpf_spin_lock cannot be accessed directly by load/store")
+__naked void two_maps_lock(void)
+{
+	FIRST_OR(locked2k, "*(u8 *)(r0 + 0) = 0;");
+}
+
+/* 1 << 40 states are over the budget of live types. From there on all states meet. */
+#define OVER_BUDGET							\
+	"r6 = r1; r8 = r10;"						\
+	".rept 40;"							\
+	"call %[bpf_get_prandom_u32];"					\
+	"r8 += -8; *(u64 *)(r8 - 8) = 0;"				\
+	"if r0 == 0 goto +1; *(u64 *)(r8 - 8) = r6;"			\
+	".endr;"							\
+	".rept 40; r1 = *(u64 *)(r8 - 8); r8 += 8; .endr;"
+
+SEC("tc")
+__description("mem: the small value comes after the join of two large ones")
+__failure __msg("value_size=8 off=8 size=1")
+__naked void two_sizes_bad(void)
+{
+	MEM_ASM(hash8, OVER_BUDGET RANDOM_KEY
+	"if r0 > 9 goto 1f;" LOOKUP(other) "goto 3f;"
+"1:	if r0 > 99 goto 2f;" LOOKUP(first2k) "goto 3f;"
+"2:"	LOOKUP(hash2k)
+"3:	if r0 == 0 goto 9f; *(u8 *)(r0 + 8) = 0;");
+}
+
+SEC("tc")
+__description("mem: two objects come after the join of two pointers to one object")
+__failure __msg("R0 invalid mem access 'map_value_or_null'")
+__naked void one_object_or_two(void)
+{
+	MEM_ASM(hash2k, OVER_BUDGET RANDOM_KEY
+	"if r0 > 9 goto 1f;" LOOKUP(first2k) "r6 = r0;" LOOKUP(first2k) "goto 3f;"
+"1:	if r0 > 99 goto 2f;" LOOKUP(first2k) "r6 = r0; goto 3f;"
+"2:"	LOOKUP(hash2k) "r6 = r0;"
+"3:	if r6 == 0 goto 9f; *(u8 *)(r0 + 0) = 0;");
+}
+
 static __naked __noinline __used void below_2k(void)
 {
 	asm volatile ("r0 = 0; if r1 >= 2048 goto +1; r0 = 1; exit;");
-- 
2.55.0


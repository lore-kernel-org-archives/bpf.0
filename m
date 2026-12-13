Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201108;
	b=BoyI6WloJj2WQxGLU7rKRMSUV1R0xv5DBEJI1THIcEcNuXi4I4JZL+e3C1Ao/U+1GK4m
	 o3jCggVari2LiYrfNOLGpsABMzWtSJ6gylSryGaFBqa0EKxuSBNXQo6VxsodyqYueOhp1
	 U4yoPGlsKlE6z9Atowlp4f3rmpRHcR7Ec6C41yEpBUEMPhD7s0g/TCuCq5mVDzLtz2kCO
	 3kaX7gYEFawCb+Urkre1XQeimUCMfYHQruoLE2/dX5Bv/FLGqZgmItZuujvXvpPi/neS+
	 Ggbr/FSqfjvINp5v6cbIs/tPuKyu4sA7no3Z6kNGbGgi63X3NL9G+C36YpRfZ/CXMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DWJh9L+2wgMOkSiW3SNBEUhKeYayUcZGlQ63ps4vsas=;
	b=CeVxdQQ+WbGxikn3IIq9hpbDjxrDaQq+V9tfxYPVXIv/guBaK4hz4SdbIJvr/S8c1601
	 uqUMOk7Vm7j4VrOy/eKGHsvanqhV6u0+q43YRoixYp4f+f7aeDAC3AwkZYiMEhtqEfQIz
	 hyOVNus1pAJtxPc7w5CWN+GuRoo5BSwsXMFNXB+0+OPhKKCPBKsAqgB9ey/Q5SEEZseKH
	 s8DSEQvBntg/xnw6lMd5kkRlHzGa/CUsdhmg/be7PuuD8zDzM/a0a2YY1UKNcl7+fcvT5
	 ruljSpj+hoe7yC/K4UOzTZ+EoNNmbxzmWnHVoL+X3GSFFTvTjKyBpczUZ/iJ2dg2qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jt27gMp/";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF0D606A329
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF0D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jt27gMp/
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1a4443407so11463185ad.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201107; x=1797805907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWJh9L+2wgMOkSiW3SNBEUhKeYayUcZGlQ63ps4vsas=;
        b=Jt27gMp/J0+2YtxWw0z7bfOGNH5nd5D9nmXK2k5VW9Jr0cnGBX8HIK9Yvnwl+ZofWQ
         O50fuVo7mJoLdbq6RoJTiP2P7RoB9kQh2hq8wOYHSBLiXsQ+EE8GrTWPrg0ed45/su9j
         xfpVwR0x5Zki+SsmRMYo+oRff1xMKdWDxuu027b/aMSEFMnxNwZ6u7ADli3DJjgPM2iz
         FvQv+p/A3MkVmY4Auqb/cAH8pDwB8LBGXEBO7jUtXL5Oq9cnNOQFSukrGiNpsKUblv5J
         zkCqW+39fpBp/c80OxuvrBKTI5NCyHvDqXCX+PaRAILV27JaYryZlLzbR90e8hiPOtXP
         cHbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201107; x=1797805907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWJh9L+2wgMOkSiW3SNBEUhKeYayUcZGlQ63ps4vsas=;
        b=EwynTyHvVu33LtdFBbrAIur+CZhbTZqGds3mxgw+S30SiI6xRGxWJZ8YjJtShvbN4p
         DFcoERUUhdv9zyVZpIHuFpx4TgyMUsX7Ttl+skurZFgAlCH1lsNZZL0CJ0JnNl3MpWWw
         U7UW+pAa1iXhPPU1ZQ3z4a4zoq5AgxM1LKwvE1fC4tIULjKfQzfsd0fLdL31NnG7W5wH
         Zt9M6pCIqfM2yNx09jd8XdRhK9AP82ZyhSUtY1c093ri/b2QKUfYSIEpNRPwYavRPFD/
         uSYRRdln5+OLbrlE399VxBf5FQf4owY8JBcxdYHhHxh3stfH5+v6tWpkSkSm/7kOe9WW
         WVJQ==
X-Gm-Message-State: AB4q+uG1PyqMjEHtC5yYq8l+lOZZI6h9aSvchnJtLeDkow+BTsRfHNlL
	48fInuro/FHb0JxA5nVfQ7hoB5D1eDeRZSt7eSLofBlS29Fv+ig0p63eM5BH5w==
X-Gm-Gg: AZFdTZeAhM747kKZgMbE4h1Pee1gvycJQATnl7Drjr4b6LWVWjz+HW6kiFKVzMHQIPk
	q9m21LHvkhICDnlrokhv9U6SZojYS+pHxik/bqFOSqULo6LX54VXS0ve4NSBPawi87s1G4yav8D
	vFA+29vFdTcD7ZYo4vqHgglq06IbxY9dQPVNahi5mL15ut/8wrJJdXETgfOUuI8jhGdDkCm4Wr9
	Px2IXz3LO04J0uUzld2KZoCdwZ/bK2Tg3D0CiPU4FqbRl2c37uWZtytZmmAHVk2nHcI1qc44AhV
	DGgjwJd1sk76aYi/wMthehsxWPLhACPT8XLCTXwzNB3a9NP8t6ym6xXxj0vXJoFd6w3oT+od2GD
	fbtJpn0gRgMptssmshuBcEOIbI8nRcc81rhOv33euZdFYJYtnaI6g6QMVbF7uPOouDYy7L5o5Hg
	N57gi0sCjw/EfTjePq0wxaqtZZqGppiJdzQNeZDyQhCUUnYI8pkVkzm2VJfPGFeS1FRw13x5W0L
	nRuSeG3gYklaJ1ytPuMZELeRzt+MesxrXpn3+DrJNY3G7nlu7lyDllwRzE5mCx0quDuhgp5AxsN
	cRsWierqjdbpeFZYHNPwCqmbU0h/lty/hLE8kZoe5IIYbpXiXYVZsZJfBfHTZWU82VmW1EfLjnU
	0s1siGBaLZDq1LZX0no2cdjpRsVgsqjuMrxfdKBxVDaS83hlfi8Nc5hGzd74C50eL0xN7zl2S1C
	8=
X-Received: by 2002:a17:902:e890:b0:2e9:d0fd:639c with SMTP id d9443c01a7336-2f4a9520965mr33515315ad.55.1797201106914;
        Sun, 13 Dec 2026 14:31:46 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm23711515ad.16.2026.12.13.14.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:31:46 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 02/22] resolve_btfids: Scan the functions in threads
Date: Sun, 13 Dec 2026 22:31:06 +0000
Message-ID: <20261213223126.3689016-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

Today the scan decodes only the functions that can get an fmod_ret tag.
The next patches must decode the callers too. With one thread, that makes
the kernel build slower.

Split the work into two steps, and run the first step in threads:

  thread 1: decode f1(), save its errnos --+
  thread 2: decode f2(), save its errnos --+--> write the tags
  ...                                    --+

vmlinux gets one thread for each available CPU, up to 8. A module gets one
thread, because make already builds the modules in parallel. The LLVM
disassembler has state, so each thread has its own disassembler.

The tags do not change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/Makefile       |   2 +-
 tools/bpf/resolve_btfids/fmodret.c      |   9 +-
 tools/bpf/resolve_btfids/fmodret_scan.c | 166 ++++++++++++++----------
 tools/bpf/resolve_btfids/fmodret_scan.h |  49 ++++++-
 tools/bpf/resolve_btfids/text_insn.h    |   1 +
 tools/bpf/resolve_btfids/text_mc.cpp    |  52 +++++---
 6 files changed, 183 insertions(+), 96 deletions(-)

diff --git a/tools/bpf/resolve_btfids/Makefile b/tools/bpf/resolve_btfids/Makefile
index 38b7caa98776..3d8e46f62451 100644
--- a/tools/bpf/resolve_btfids/Makefile
+++ b/tools/bpf/resolve_btfids/Makefile
@@ -77,7 +77,7 @@ HOSTCFLAGS_resolve_btfids += -g \
           $(LIBELF_FLAGS) \
           -Wall -Werror
 
-LIBS = $(LIBELF_LIBS) $(ZLIB_LIBS)
+LIBS = $(LIBELF_LIBS) $(ZLIB_LIBS) -lpthread
 
 # text_mc.cpp reads machine code with LLVM's MC layer. Only --fmodret_scan needs
 # it: don't touch LLVM unless kbuild is going to run the tool with that flag.
diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 401c9b7d3d80..dcf750275c8c 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -290,14 +290,14 @@ static void set_protos(struct scan *scan, const struct image *img, const struct
 		if (!func)
 			continue;
 		t = btf__type_by_id(btf, t->type);
-		nr = place_params(btf, t, scan_arch(scan), regs);
+		nr = place_params(btf, t, scan->flow.arch, regs);
 		for (i = 0; i < nr; i++) {
 			int type = btf__resolve_type(btf, btf_params(t)[i].type);
 
 			if (type > 0 && btf_is_ptr(btf__type_by_id(btf, type)))
 				pointers |= regs[i];
 		}
-		scan_set_proto(scan, func, pointers, !t->type);
+		scan_set_proto(scan, func, pointers, t);
 	}
 }
 
@@ -353,6 +353,11 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 	if (!scan)
 		goto out;
 	set_protos(scan, &img, btf);
+	err = scan_run(scan);
+	if (err) {
+		fprintf(stderr, "FAILED: --fmodret_scan: %s\n", strerror(-err));
+		goto out;
+	}
 	err = -ENOMEM;
 	bpf_funcs = find_bpf_funcs(btf);
 	if (!bpf_funcs)
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 4dd0b8947812..6a40b1b035cb 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -8,7 +8,10 @@
  * takes, and collects the results.
  */
 
+#define _GNU_SOURCE
 #include <errno.h>
+#include <pthread.h>
+#include <sched.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -20,52 +23,32 @@
 
 #define MAX_ERRNO	4095
 #define MAX_SUBFUNCS	3
+/* More gain little, and each takes the address space of a stack and of a malloc arena */
+#define MAX_THREADS	8
 
-/* The function at an address, whatever its names are. See scan_set_proto() */
-struct callee {
-	uint64_t addr;
-	u32 pointers;	/* the registers */
-	bool effect;
-};
-
-struct scan {
-	const struct image *img;
-	uint64_t return_thunk;
-	uint64_t entry_hook;
-	struct callee *callees;		/* one for each of img->funcs, sorted by address */
-	/* The function which is being looked at */
-	struct text_flow flow;
-	size_t max_insns;
-	int64_t *values;
-	size_t nr_values, max_values;
-};
-
-static int cmp_callee(const void *va, const void *vb)
+static int cmp_func(const void *va, const void *vb)
 {
-	const struct callee *a = va, *b = vb;
+	const struct func *a = va, *b = vb;
 
 	return a->addr > b->addr ? 1 : a->addr < b->addr ? -1 : 0;
 }
 
 /* Of two names for ADDR always the same one is found */
-static struct callee *callee_at(const struct scan *s, uint64_t addr)
+struct func *scan_func_at(const struct scan *s, uint64_t addr)
 {
-	const struct callee key = { .addr = addr };
+	const struct func key = { .addr = addr };
 
-	return bsearch(&key, s->callees, s->img->nr_funcs, sizeof(key), cmp_callee);
+	return bsearch(&key, s->funcs, s->img->nr_funcs, sizeof(key), cmp_func);
 }
 
-const struct text_arch *scan_arch(const struct scan *s)
+void scan_set_proto(struct scan *s, const struct image_func *f, unsigned int pointers,
+		    const struct btf_type *proto)
 {
-	return s->flow.arch;
-}
-
-void scan_set_proto(struct scan *s, const struct image_func *f, unsigned int pointers, bool effect)
-{
-	struct callee *callee = callee_at(s, f->addr);
+	struct func *callee = scan_func_at(s, f->addr);
 	unsigned int i;
 
-	callee->effect = effect;
+	callee->sym = f;
+	callee->proto = proto;
 	callee->pointers = 0;
 	for (i = 0; i < s->flow.arch->nr_args; i++)
 		if (pointers & BIT(i))
@@ -85,7 +68,7 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 		return -EINVAL;
 	for (off = 0; off < size; off += flow->insns[flow->nr_insns++].len) {
 		const struct image_reloc *reloc;
-		const struct callee *callee;
+		const struct func *callee;
 		struct text_insn *insn;
 
 		if (flow->nr_insns == s->max_insns) {
@@ -126,8 +109,8 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 		}
 		if (insn->kind != TEXT_CALL)
 			continue;
-		callee = callee_at(s, insn->imm);
-		if (callee && callee->effect)
+		callee = scan_func_at(s, insn->imm);
+		if (callee && returns_void(callee))
 			insn->pointers = callee->pointers;
 	}
 	return 0;
@@ -179,32 +162,28 @@ static bool has_entry_nop(const struct text_flow *flow, uint64_t entry)
 }
 
 /* The return value register may hold V */
-static int add_value(struct scan *s, int64_t v)
+static int add_value(struct func *f, int64_t v)
 {
+	int64_t *values;
 	size_t i;
 
 	if ((int32_t)v < -MAX_ERRNO || (int32_t)v >= 0)
 		return 0;
-	for (i = 0; i < s->nr_values; i++)
-		if (s->values[i] == v)
+	for (i = 0; i < f->nr_values; i++)
+		if (f->values[i] == v)
 			return 0;
-	if (s->nr_values == s->max_values) {
-		size_t max = s->max_values ? 2 * s->max_values : 16;
-		int64_t *values = realloc(s->values, max * sizeof(*values));
-
-		if (!values)
-			return -ENOMEM;
-		s->values = values;
-		s->max_values = max;
-	}
-	s->values[s->nr_values++] = v;
+	values = realloc(f->values, (f->nr_values + 1) * sizeof(*values));
+	if (!values)
+		return -ENOMEM;
+	f->values = values;
+	f->values[f->nr_values++] = v;
 	return 0;
 }
 
-int scan_func(struct scan *s, const struct image_func *f, const int64_t **values, bool *async)
+static int analyze_func(struct scan *s, struct func *f)
 {
 	const struct text_flow *flow = &s->flow;
-	int err = decode_func(s, f);
+	int err = decode_func(s, f->sym);
 	u32 i;
 
 	if (err)
@@ -212,12 +191,10 @@ int scan_func(struct scan *s, const struct image_func *f, const int64_t **values
 	if (!has_entry_nop(flow, f->addr))
 		return 0;
 	s->flow.entry = f->addr;
-	s->flow.args = callee_at(s, f->addr)->pointers;
+	s->flow.args = f->pointers;
 	text_flow_fold(&s->flow);
 	text_flow_solve(&s->flow);
 
-	s->nr_values = 0;
-	*async = false;
 	for (i = 0; i < flow->nr_insns && !err; i++) {
 		const struct text_insn *insn = &flow->insns[i];
 		uint64_t imm[2] = { insn->imm, insn->imm2 };
@@ -227,21 +204,74 @@ int scan_func(struct scan *s, const struct image_func *f, const int64_t **values
 		if (insn->kind != TEXT_MOV_IMM && insn->kind != TEXT_SELECT_IMM)
 			continue;
 		/* -EINPROGRESS of the kernel, not of the build host */
-		*async |= (int32_t)imm[0] == -115 || (int32_t)imm[1] == -115;
+		f->async |= (int32_t)imm[0] == -115 || (int32_t)imm[1] == -115;
 		if (flow->reach[i].path == TEXT_EFFECT_PATH)
 			continue;
 		out = text_flow_out(flow, i);
 		for (n = 0; n < 2 && !err; n++) {
 			if (out.same & BIT(insn->dst))
-				err = add_value(s, imm[n]);
+				err = add_value(f, imm[n]);
 			if (!err && out.zext & BIT(insn->dst))
-				err = add_value(s, (uint32_t)imm[n]);
+				err = add_value(f, (uint32_t)imm[n]);
 			if (!err && out.sext & BIT(insn->dst))
-				err = add_value(s, (int32_t)imm[n]);
+				err = add_value(f, (int32_t)imm[n]);
 		}
 	}
-	*values = s->values;
-	return err ?: s->nr_values;
+	return err;
+}
+
+/* A thread writes only to the functions which it takes, so their order does not matter */
+static void *scan_thread(void *arg)
+{
+	struct scan s = *(struct scan *)arg;
+	size_t i;
+
+	while ((i = __atomic_fetch_add(s.next_func, 1, __ATOMIC_RELAXED)) < s.img->nr_funcs) {
+		struct func *f = &s.funcs[i];
+
+		if (f->proto && !returns_void(f))
+			f->err = analyze_func(&s, f);
+	}
+	free(s.flow.insns);
+	free(s.flow.facts);
+	free(s.flow.reach);
+	return NULL;
+}
+
+int scan_run(struct scan *s)
+{
+	pthread_t threads[MAX_THREADS];
+	int nr_threads = 1, n;
+	size_t next_func = 0;
+	cpu_set_t cpus;
+	struct func *f;
+
+	/* The build waits for vmlinux, while make does the modules in parallel */
+	if (!s->img->relocatable && !sched_getaffinity(0, sizeof(cpus), &cpus))
+		nr_threads = CPU_COUNT(&cpus);
+	s->next_func = &next_func;
+	/* This one is thread 0. If another one does not start it only takes longer */
+	for (n = 1; n < nr_threads && n < MAX_THREADS; n++)
+		if (pthread_create(&threads[n], NULL, scan_thread, s))
+			break;
+	scan_thread(s);
+	while (--n)
+		pthread_join(threads[n], NULL);
+	s->next_func = NULL;
+
+	for_each_func(s, f)
+		if (f->err == -ENOMEM)
+			return f->err;
+	return 0;
+}
+
+int scan_func(struct scan *s, const struct image_func *sym, const int64_t **values, bool *async)
+{
+	const struct func *f = scan_func_at(s, sym->addr);
+
+	*values = f->values;
+	*async = f->async;
+	return f->err ?: (int)f->nr_values;
 }
 
 struct scan *scan_open(const struct image *img)
@@ -262,12 +292,12 @@ struct scan *scan_open(const struct image *img)
 		s->return_thunk = image_symbol(img, s->flow.arch->return_thunk);
 	if (s->flow.arch->entry_hook)
 		s->entry_hook = image_symbol(img, s->flow.arch->entry_hook);
-	s->callees = calloc(img->nr_funcs, sizeof(*s->callees));
-	if (!s->callees)
+	s->funcs = calloc(img->nr_funcs, sizeof(*s->funcs));
+	if (!s->funcs)
 		goto err;
 	for (i = 0; i < img->nr_funcs; i++)
-		s->callees[i].addr = img->funcs[i].addr;
-	qsort(s->callees, img->nr_funcs, sizeof(*s->callees), cmp_callee);
+		s->funcs[i] = (struct func){ .addr = img->funcs[i].addr, .sym = &img->funcs[i] };
+	qsort(s->funcs, img->nr_funcs, sizeof(*s->funcs), cmp_func);
 	return s;
 err:
 	free(s);
@@ -276,12 +306,12 @@ struct scan *scan_open(const struct image *img)
 
 void scan_close(struct scan *s)
 {
+	struct func *f;
+
 	if (!s)
 		return;
-	free(s->flow.insns);
-	free(s->flow.facts);
-	free(s->flow.reach);
-	free(s->callees);
-	free(s->values);
+	for_each_func(s, f)
+		free(f->values);
+	free(s->funcs);
 	free(s);
 }
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index f3ae6e9cc5f3..b648d57e00ad 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -4,23 +4,60 @@
 
 #include <stdint.h>
 
+#include <bpf/btf.h>
+
 #include "image.h"
+#include "text_flow.h"
+
+/* The function at an address, whatever its names are. Its instructions are not kept */
+struct func {
+	uint64_t addr;
+	const struct image_func *sym;
+	/* See scan_set_proto(). PROTO can be NULL, and is valid until BTF changes */
+	const struct btf_type *proto;
+	u32 pointers;	/* the registers */
+	/* See scan_func() */
+	int64_t *values;
+	u32 nr_values;
+	bool async;
+	int err;
+};
+
+/* Each thread works on a copy */
+struct scan {
+	const struct image *img;
+	uint64_t return_thunk;
+	uint64_t entry_hook;
+	struct func *funcs;	/* one for each of img->funcs, sorted by address */
+	size_t *next_func;	/* the first one which no thread has taken */
+	/* The function which is being looked at */
+	struct text_flow flow;
+	size_t max_insns;
+};
+
+#define for_each_func(s, f)	for (f = (s)->funcs; f < (s)->funcs + (s)->img->nr_funcs; f++)
 
-struct scan;
+static inline bool returns_void(const struct func *f)
+{
+	return f->proto && !f->proto->type;
+}
 
 /* Return NULL, after a message, if the code of IMG cannot be read */
 struct scan *scan_open(const struct image *img);
 void scan_close(struct scan *scan);
-const struct text_arch *scan_arch(const struct scan *scan);
+/* Return the function which begins at ADDR, or NULL */
+struct func *scan_func_at(const struct scan *scan, uint64_t addr);
 /*
  * FUNC takes pointers in the argument registers POINTERS: bit N is the one with
- * number N. If EFFECT, a call of it changes the objects which they point to.
+ * number N. If PROTO returns nothing, a call changes the objects which they point to.
  */
 void scan_set_proto(struct scan *scan, const struct image_func *func, unsigned int pointers,
-		    bool effect);
+		    const struct btf_type *proto);
+/* Read the code of the functions, when their prototypes are set. Return 0 or -ENOMEM */
+int scan_run(struct scan *scan);
 /*
- * Find the constants which FUNC returns and whose low 32 bits are an error. Set
- * VALUES to what the return value register holds then, until the next call.
+ * Get the constants which FUNC returns and whose low 32 bits are an error. Set
+ * VALUES to what the return value register holds then.
  * Leave out a constant if each path from the entry to its return has an effect
  * on an object which FUNC gets a pointer to, see text_flow.h.
  * A function which ftrace cannot patch has none: no program can attach to it.
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 561cf152a7a2..70ee74366f29 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -78,6 +78,7 @@ struct text_arch {
 	/*
 	 * Describe the instruction at ADDR, whose bytes are at CODE. At most LEN
 	 * bytes can be read. Return a negative value if it is not an instruction.
+	 * Any thread can call it.
 	 */
 	int (*decode)(const void *code, unsigned int len, u64 addr, struct text_insn *insn);
 };
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index ffb3b6d54b2e..cb55cca07a6e 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -68,21 +68,40 @@ struct Opcode {
 	std::vector<const mc_pattern *> patterns;
 };
 
+/* Only text_arch_init() writes it */
 struct Decoder {
+	const Target *target;
+	MCTargetOptions options;
 	std::unique_ptr<MCRegisterInfo> MRI;
 	std::unique_ptr<MCAsmInfo> MAI;
 	std::unique_ptr<MCInstrInfo> MII;
 	std::unique_ptr<MCSubtargetInfo> STI;
-	std::unique_ptr<MCContext> Ctx;
-	std::unique_ptr<MCDisassembler> Dis;
-	std::unique_ptr<MCInstrAnalysis> MIA;
 	std::vector<Reg> regs;
 	std::vector<Opcode> opcodes;
-	MCInst inst;
 };
 
 Decoder d;
 
+/* These have state, even behind const methods: getInstruction() sets CommentStream */
+struct ThreadState {
+#if LLVM_VERSION_MAJOR >= 23
+	MCContext Ctx{Triple(mc_arch.triple), *d.MAI, *d.MRI, *d.STI};
+#else
+	MCContext Ctx{Triple(mc_arch.triple), d.MAI.get(), d.MRI.get(), d.STI.get()};
+#endif
+	std::unique_ptr<MCDisassembler> Dis{d.target->createMCDisassembler(*d.STI, Ctx)};
+	std::unique_ptr<MCInstrAnalysis> MIA{d.target->createMCInstrAnalysis(d.MII.get())};
+	raw_null_ostream comments;
+	MCInst inst;
+};
+
+ThreadState &thread_state()
+{
+	thread_local ThreadState t;
+
+	return t;
+}
+
 /* MC_TARGET is LLVM's name of the arch, see llvm-mc.sh */
 #define INITIALIZE_(target, what)	LLVMInitialize##target##what()
 #define INITIALIZE(target, what)	INITIALIZE_(target, what)
@@ -94,7 +113,6 @@ raw_ostream &error()
 
 bool create()
 {
-	MCTargetOptions options;
 	std::string message;
 #if LLVM_VERSION_MAJOR >= 22
 	Triple triple(mc_arch.triple);
@@ -112,17 +130,11 @@ bool create()
 		return false;
 	}
 	d.MRI.reset(target->createMCRegInfo(triple));
-	d.MAI.reset(target->createMCAsmInfo(*d.MRI, triple, options));
+	d.MAI.reset(target->createMCAsmInfo(*d.MRI, triple, d.options));
 	d.MII.reset(target->createMCInstrInfo());
 	d.STI.reset(target->createMCSubtargetInfo(triple, "", mc_arch.features));
-#if LLVM_VERSION_MAJOR >= 23
-	d.Ctx.reset(new MCContext(triple, *d.MAI, *d.MRI, *d.STI));
-#else
-	d.Ctx.reset(new MCContext(Triple(mc_arch.triple), d.MAI.get(), d.MRI.get(), d.STI.get()));
-#endif
-	d.Dis.reset(target->createMCDisassembler(*d.STI, *d.Ctx));
-	d.MIA.reset(target->createMCInstrAnalysis(d.MII.get()));
-	return d.Dis && d.MIA;
+	d.target = target;
+	return thread_state().Dis && thread_state().MIA;
 }
 
 /* Call FN(LLVM register, index) for each of the NAMES */
@@ -302,7 +314,7 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 void control_flow(const MCInst &inst, const Opcode &o, u64 addr, text_insn *ti)
 {
 	const MCInstrDesc &desc = d.MII->get(inst.getOpcode());
-	const MCInstrAnalysis &MIA = *d.MIA;
+	const MCInstrAnalysis &MIA = *thread_state().MIA;
 	u64 target;
 
 	if (o.is_return)
@@ -353,14 +365,15 @@ u32 uses_of(const MCInst &inst, const Opcode &o)
 
 int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 {
-	MCInst &inst = d.inst;
+	ThreadState &t = thread_state();
+	MCInst &inst = t.inst;
 	uint64_t size = 0;
 
 	inst = MCInst();
 	*ti = text_insn{};
 	/* After SoftFail the MCInst is valid: LLVM has it for "ldtr w8, [x8]" */
-	if (d.Dis->getInstruction(inst, size, ArrayRef<uint8_t>((const uint8_t *)code, len), addr,
-				  nulls()) == MCDisassembler::Fail)
+	if (t.Dis->getInstruction(inst, size, ArrayRef<uint8_t>((const uint8_t *)code, len), addr,
+				  t.comments) == MCDisassembler::Fail)
 		return -1;
 	ti->len = size;
 
@@ -413,7 +426,8 @@ bool run_tests()
 		    (!want.uses || (ti.uses == want.uses && ti.load == want.load)) &&
 		    ti.defs == want.defs && ti.imm == want.imm && ti.imm2 == want.imm2)
 			continue;
-		print(error() << test->code << " is " << d.MII->getName(d.inst.getOpcode()) << ", length "
+		print(error() << test->code << " is "
+			      << d.MII->getName(thread_state().inst.getOpcode()) << ", length "
 			      << (int)ti.len << ", ", ti);
 		print(errs() << "\n\texpected: ", want);
 		errs() << "\n";
-- 
2.55.0


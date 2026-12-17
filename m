Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527265;
	b=kQagp/9nP6mw8ntHbuldkftVzVtNDGEC2VNbfRoYtb2YCQkxPKRcASSLyMwcA6qV8nnI
	 4D0jDdvR5PAcIqRbS8/1OamL027M+dvgp+QEU+e26rjeshWwGForwnxYnzPY9Snd9Q0Po
	 FZYx6fxbcoPuPV3B0TSLg7Wwj7eOr3VTXAPC0BDjeiuIsZZMDO08iHX7MimnVTiZRlRKr
	 pWavWNNTGKCtZ5vm4W/YXJhbXwQ+7l9Ty1atcKAtcUOhvUUuW3hvFuXpVQmf4rCKxhrZN
	 uBkS8J1QkO6vP2KdXt12mHLHjuSJ/u2WuBitLpcyMoVGQTRUDh9a1Jaovua1j8VUE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=QLYxNRhkQq44qHULKC9DJCKU6LTv0l8O7SSlxr3pHus=;
	b=Rx6+z24Xq62ypJy4wHWCdNvTavhcCb73vHzQvlgxJn+1aygw9GGj23w9tbWwoH48w2EV
	 k4PmVmPdjQQt0ApXNO9JWT3y95nD1/uUvVn6D88VyidlLXUqAi0Lwi7opNIeJ5NLzCfFl
	 XpIdH3/nmMWMPkMV0/8pROrAuuemoz3dqafj/7JGW3c4RXrDncjFjSo2t1eeaOMGtmNuW
	 m2grxPBaw0NUPlJ+EiH7oS8UW4gzvIH/ShiGYi5W/FC/J1nRQ2Asv1qnW0ubC/fgyf+pZ
	 eueFxLHlvd536b9yiKglsc0dOUSFFaokJR88sG7vgHGc9BgVpL+hNst+rkjCdEAtQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lHG/cxCB";
	arc=none smtp.remote-ip=74.125.227.11
Received: from mail-vs2-f11.google.com (mail-vs2-f11.google.com [74.125.227.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB96606A6A7
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB96606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHG/cxCB
Received: by mail-vs2-f11.google.com with SMTP id ada2fe7eead31-7c88b82215aso959186137.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527263; x=1798132063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLYxNRhkQq44qHULKC9DJCKU6LTv0l8O7SSlxr3pHus=;
        b=lHG/cxCBsmiVbuxGqgkzMSxI0hFjMg/ScUzX6wFGkpm0KgLHjVoevLVsj5pInUWT7D
         SUe6/342F9QstSxIfLCO1EtLiSf6I9509WAekHvjHcI+8tD1pkPeeUlZoFUhxFhvcy0Z
         TNj/+Hsj0lwJA9lB1vb/ONO4GGUaNhd1yN5NqDO7rNgqBFORixyM2U1aBvSDufztsP9h
         WROj7sqokD/A62hilv/VHBuy2kaFYs5gWd/VaRhTVqrnfnO0/Tx33Bvnaj2PUELVwwkx
         YnxyIF50ux/KAu2NNpo8OKtWEyEmPm+zEDHyKzQV/vSZf9bHhDyZo8j+KeNzefMOihpb
         //eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527263; x=1798132063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLYxNRhkQq44qHULKC9DJCKU6LTv0l8O7SSlxr3pHus=;
        b=Yn49zKXJ60rD5LGpsc/sJge+b5vPOhnkFo40vSo7VS/OwgJaD8RguEbde4H+hz3wpT
         CGJpvKhwpqSsIzNEewtM0wTQsMpukeKsqJkIf3So3btPYc2atovtKvHFqzvyHx+OOlQ+
         DvHMHeH/4tz6Hqpun8TrM+Omsp0bUFdoycNJ0Q3Twgnk/mdHLoCpePUsLKT8A9FFnoNZ
         GHEJW9F4M3TmnmTchIn6IMIOby+Nbamdn0weTiYtrS1OG91OVJflqqVNkNlx8n56mQ6W
         nHOSvyl0VxMgG3GPBi41e+jNezCSK5j0SKPDC2luydSAlHDsnzP8GxHW9d/zLhQsWJYE
         AMJw==
X-Gm-Message-State: AB4q+uHAHloF2ynRSz99JgJ9e6qQZQ2UOv93qpWxTw7j9KdxauAFWEan
	yOtVdT2Oykb5TUtKuq8AEkvtK0FWBgpKIpt0w//iMLYzzIPw9MGVVw1soVRYpQz+e5o=
X-Gm-Gg: AZFdTZdzKLrAKMsZrT9xeP1W6V4iCq8ocQygnwhmn/on8Wav6IxDfKtJkPscXMrFdkO
	pXeFNeL8PAuk9JiF45CfwaKmVM4UN5pw176Ubu3VDOfIisE6LVVCzrzNavj4Av/IvVU4RBsa16x
	VM1PduBA/zKmL2KE0uaNW6CYNYyFI/3+OFg9umII8ZicQyDTEu+4Yt1HKIox/75Ba5Kc54UfDiy
	kYOH1ePA9UVDQhJ2ZaIWiB9F6zmKtP3ytUU24i28syYBTtCESEz1G0kHEmF5GA53rNLMPZCSudq
	859FEEHDns4duYtufrvlFYkpaoaGsjoLhYs9QoYWCfu3DDYGNAqVhCCRtYfUvo1Jv/W2TWSLIN4
	U+wlHjEzijPPo3i7pA1wHpkcBq3g0fPqrbERmLEuTDmhW+LaNhdid2l7WHZWSaam3Dqi6i0yrRO
	b1QEJNXQ3umc94lW7uyvSClSUlkQBL8PeH3a1XsCmWe9SegTlOLKdkfgOAE45UP26CnzEeskNnX
	NA21qStyzDoPaPQiNxhdqUK7Ag9zt7hQsOD042rPYf3htRbFYiXK1qrHWx3FSlRPtMEMSj3LmsN
	0jHhIY1SwvA8rqdub9PCr1cgYn3jC3iPTK8b9QIPNDgsqyLXaQhBFpuEn0MjktjpyCu+RgPGVJh
	HESzi8RjHOA93UNsueJai9JAcTfaFlS5CeLIilHI+6H3ucMuwScG4snU7NA==
X-Received: by 2002:a05:6102:3fa1:b0:7db:846f:6cb8 with SMTP id ada2fe7eead31-7dd6c3ae88amr1265097137.37.1797527263012;
        Thu, 17 Dec 2026 09:07:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:46::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm47861206d6.4.2026.12.17.09.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:42 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 35/36] selftests/bpf: Test typed arena objects
Date: Thu, 17 Dec 2026 18:06:37 +0100
Message-ID: <327eeffb9fc0fa1599387562ed8bd1f25b4ec185.1797527076.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=33384; h=from:subject:message-id; bh=QukxS6jdOpJO0tmgdW4+tGfYMtOXCVlZi+IzRx6FkPs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTPPMnZ05D2+2GD+uWR/48uwf1rzfGgwmOw70TnY9YXNc dtKajlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEykr4Lhr7TM5m/TXpZfeLwravZVZu mIFnXFLfcKeDySF8/SfXAxQ5jhr/DS5WrX9YO3vDPhO7zI6M/Cnf5/S0U0rm3mesryZKbGD3YA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The verifier tests check how a program uses a typed arena object:
 - scalar fields are read and written at constant offsets up to the last
   byte of the struct, not in the padding of the slot, and atomics work
 - an access, an atomic or an exchange in an object without a page cancels
   the program, and the report names the struct
 - a pointer member loads as a scalar, so a walk tests each link and
   casts it
 - helpers that take memory and bpf_obj_drop() do not take a typed
   arena pointer, and one load instruction cannot be used for both a
   typed arena object and an allocated object
 - kptrs move in and out with bpf_kptr_xchg() and the exchange
   instruction, are
   not accessed directly, and take only pointers of their type
 - the allocation kfunc gets the typed arena of its type, fails at an
   allocated chunk and past the end of the region, takes one type per
   call, and a free takes effect only after the program

The run-time tests follow objects across program runs:
 - lifecycle: an object is zeroed, keeps what is written into it, and after
   its free its kptr is dropped, an access cancels the program and its
   chunk can be allocated again
 - a cancelled program releases what it holds, after its own access, the
   inlined kptr exchange and a helper call
 - an allocation that meets scratch memory fails, frees the whole chunks
   in front of the chunk with the scratch page again, and keeps the pages
   of that chunk in front of the scratch page; that chunk is never
   allocated
 - a free names a chunk by any object in it
 - an object larger than a page gets a whole chunk, and its free drops a
   kptr in its last page
 - two loads of one object have separate typed arenas in one map
 - the map's teardown drops the kptrs of objects and of scratch memory

The frees and the teardown run in a worker after a grace period, so the
tests poll for what they change: the memory of the map, the reference
count of the test module's object, or an allocation at the freed chunk.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../selftests/bpf/prog_tests/typed_arena.c    | 294 +++++++++++
 .../testing/selftests/bpf/progs/typed_arena.c | 212 ++++++++
 .../bpf/progs/verifier_typed_arena.c          | 475 ++++++++++++++++++
 3 files changed, 981 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/typed_arena.c b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
index 96d63df10764..32430c1dda57 100644
--- a/tools/testing/selftests/bpf/prog_tests/typed_arena.c
+++ b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
@@ -177,10 +177,304 @@ static void test_registration(void)
 	typed_arena__destroy(skel);
 }
 
+/* Run @prog once and return what it returned. */
+static int run(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	int err;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
+	if (!ASSERT_OK(err, bpf_program__name(prog)))
+		return -1;
+	return opts.retval;
+}
+
+/* The reference count of the test module's object */
+static long ref_cnt(struct typed_arena *skel)
+{
+	if (!ASSERT_OK(run(skel->progs.read_ref_cnt), "read_ref_cnt"))
+		return -1;
+	return skel->bss->ref_cnt;
+}
+
+/*
+ * The free worker and the teardown of a map run after a grace period, and
+ * callbacks run asynchronously. Wait up to five seconds for @cond to hold.
+ */
+#define poll_until(cond) ({						\
+	bool __ok;							\
+	int __i;							\
+									\
+	for (__i = 0; !(__ok = (cond)) && __i < 500; __i++)		\
+		usleep(10000);						\
+	__ok;								\
+})
+
+/*
+ * An object is zeroed when it is allocated and keeps what a program writes
+ * until it is freed. The free unmaps it and drops its kptrs, and then its
+ * chunk can be allocated again.
+ */
+static void test_lifecycle(void)
+{
+	long ps = getpagesize(), base, refs;
+	struct typed_arena *skel;
+	int fd;
+
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	fd = bpf_map__fd(skel->maps.arena);
+	base = map_memlock(fd);
+	refs = ref_cnt(skel);
+
+	if (!ASSERT_OK(run(skel->progs.alloc_any), "alloc_any"))
+		goto out;
+	ASSERT_EQ(map_memlock(fd), base + ps, "page_mapped");
+	skel->bss->value = 1;
+	ASSERT_OK(run(skel->progs.read_value), "read_value");
+	ASSERT_EQ(skel->bss->value, 0, "zeroed");
+	skel->bss->value = 42;
+	ASSERT_OK(run(skel->progs.write_value), "write_value");
+	skel->bss->value = 0;
+	ASSERT_OK(run(skel->progs.read_value), "read_value");
+	ASSERT_EQ(skel->bss->value, 42, "kept_between_runs");
+	ASSERT_OK(run(skel->progs.stash_ref), "stash_ref");
+	ASSERT_EQ(ref_cnt(skel), refs + 1, "ref_stashed");
+
+	/* The worker unmaps the page, then drops the kptr and frees the page. */
+	ASSERT_OK(run(skel->progs.free_at), "free_at");
+	ASSERT_TRUE(poll_until(ref_cnt(skel) == refs), "ref_dropped");
+	ASSERT_EQ(map_memlock(fd), base, "page_freed");
+	ASSERT_EQ(run(skel->progs.read_value), -ECANCELED, "freed_object_cancels");
+
+	/* Last, the worker gives the chunk back. */
+	ASSERT_TRUE(poll_until(run(skel->progs.alloc_at) == 0), "allocated_again");
+	skel->bss->value = 1;
+	ASSERT_OK(run(skel->progs.read_value), "read_value");
+	ASSERT_EQ(skel->bss->value, 0, "zeroed_again");
+out:
+	typed_arena__destroy(skel);
+}
+
+/*
+ * A program that is cancelled releases the references it holds: after its
+ * own access, after the exchange that bpf_kptr_xchg() is inlined to, and when
+ * a helper returns.
+ */
+static void test_cancel_releases_refs(void)
+{
+	struct typed_arena *skel;
+	long refs;
+
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	refs = ref_cnt(skel);
+	/* Nothing is allocated there. */
+	skel->bss->addr = (void *)(7L * getpagesize());
+
+	ASSERT_EQ(run(skel->progs.store_holding_ref), -ECANCELED, "store_cancelled");
+	ASSERT_EQ(ref_cnt(skel), refs, "store_released");
+	ASSERT_EQ(run(skel->progs.stash_ref), -ECANCELED, "xchg_cancelled");
+	ASSERT_EQ(ref_cnt(skel), refs, "xchg_released");
+	ASSERT_EQ(run(skel->progs.helper_holding_ref), -ECANCELED, "helper_cancelled");
+	ASSERT_EQ(ref_cnt(skel), refs, "helper_released");
+	typed_arena__destroy(skel);
+}
+
+/* The sizes of struct obj and struct big_obj in progs/typed_arena.c */
+#define OBJ_SIZE 32
+#define BIG_OBJ_SIZE 65536
+
+/*
+ * Kernel code that faults in a typed arena gets scratch memory there, which
+ * stays until the typed arena goes away, so its chunk is never allocated. An
+ * allocation that meets scratch memory fails. The whole chunks that it mapped
+ * in front of the scratch chunk are freed again, and the pages of the scratch
+ * chunk in front of the scratch page stay.
+ */
+static void test_alloc_meets_scratch(void)
+{
+	long ps = getpagesize(), chunk_pages, base;
+	struct typed_arena *skel;
+	int fd;
+
+	chunk_pages = BIG_OBJ_SIZE > ps ? BIG_OBJ_SIZE / ps : 1;
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	fd = bpf_map__fd(skel->maps.arena);
+	base = map_memlock(fd);
+
+	/* The last page of the second chunk */
+	skel->bss->addr = (void *)BIG_OBJ_SIZE;
+	ASSERT_EQ(run(skel->progs.big_helper_touch_tail), -ECANCELED, "helper_cancelled");
+	/* Two chunks anywhere: the first two, up to the scratch page */
+	skel->data->page_cnt = 2 * chunk_pages;
+	ASSERT_EQ(run(skel->progs.big_alloc), 1, "alloc_failed");
+	ASSERT_TRUE(poll_until(map_memlock(fd) == base + (chunk_pages - 1) * ps),
+		    "front_of_scratch_kept");
+
+	skel->data->page_cnt = 1;
+	skel->bss->addr = NULL;
+	ASSERT_TRUE(poll_until(run(skel->progs.big_alloc_at) == 0), "first_chunk_given_back");
+	if (!ASSERT_OK(run(skel->progs.big_alloc), "alloc_anywhere"))
+		goto out;
+	ASSERT_EQ((unsigned long)skel->bss->addr % (1ULL << 32), 2 * BIG_OBJ_SIZE,
+		  "scratch_chunk_skipped");
+out:
+	typed_arena__destroy(skel);
+}
+
+/*
+ * A free names a chunk by any object in it and frees whole chunks: one page
+ * from the second object of a two-chunk allocation frees the first chunk.
+ */
+static void test_free_from_second_object(void)
+{
+	struct typed_arena *skel;
+	long ps = getpagesize();
+	void *obj;
+
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->data->page_cnt = 2;
+	if (!ASSERT_OK(run(skel->progs.alloc_any), "alloc_any"))
+		goto out;
+	obj = skel->bss->addr;
+
+	skel->data->page_cnt = 1;
+	skel->bss->addr = obj + OBJ_SIZE;
+	ASSERT_OK(run(skel->progs.free_at), "free_at");
+	skel->bss->addr = obj;
+	ASSERT_TRUE(poll_until(run(skel->progs.alloc_at) == 0), "first_chunk_freed");
+	skel->bss->addr = obj + ps;
+	ASSERT_EQ(run(skel->progs.alloc_at), 1, "second_chunk_allocated");
+out:
+	typed_arena__destroy(skel);
+}
+
+/*
+ * An object larger than a page has a chunk of several pages. An allocation of
+ * one page gets the whole chunk, a free of one page frees it, and a kptr in
+ * its last page is dropped then.
+ */
+static void test_multi_page_object(void)
+{
+	long ps = getpagesize(), chunk_pages, base, refs;
+	struct typed_arena *skel;
+	int fd;
+
+	chunk_pages = BIG_OBJ_SIZE > ps ? BIG_OBJ_SIZE / ps : 1;
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	fd = bpf_map__fd(skel->maps.arena);
+	base = map_memlock(fd);
+	refs = ref_cnt(skel);
+
+	if (!ASSERT_OK(run(skel->progs.big_alloc), "big_alloc"))
+		goto out;
+	ASSERT_EQ(map_memlock(fd), base + chunk_pages * ps, "whole_chunk");
+	ASSERT_OK(run(skel->progs.big_write_ends), "big_write_ends");
+	ASSERT_OK(run(skel->progs.big_stash_tail), "big_stash_tail");
+	ASSERT_EQ(ref_cnt(skel), refs + 1, "ref_stashed");
+
+	ASSERT_OK(run(skel->progs.big_free), "big_free");
+	ASSERT_TRUE(poll_until(ref_cnt(skel) == refs), "ref_dropped");
+	ASSERT_EQ(map_memlock(fd), base, "chunk_freed");
+out:
+	typed_arena__destroy(skel);
+}
+
+/*
+ * A typed arena belongs to the BTF of the program that registered it. Two
+ * loads of one object that share an arena map have two BTFs, so an address
+ * names an object of a different typed arena in each.
+ */
+static void test_typed_arena_per_btf(void)
+{
+	struct typed_arena *skel1, *skel2 = NULL;
+
+	skel1 = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel1, "open_and_load1"))
+		return;
+	skel2 = typed_arena__open();
+	if (!ASSERT_OK_PTR(skel2, "open2"))
+		goto out;
+	if (!ASSERT_OK(bpf_map__reuse_fd(skel2->maps.arena, bpf_map__fd(skel1->maps.arena)),
+		       "reuse_fd") ||
+	    !ASSERT_OK(typed_arena__load(skel2), "load2"))
+		goto out;
+
+	if (!ASSERT_OK(run(skel1->progs.alloc_any), "alloc_any"))
+		goto out;
+	skel1->bss->value = 7;
+	ASSERT_OK(run(skel1->progs.write_value), "write_value");
+	skel2->bss->addr = skel1->bss->addr;
+	ASSERT_EQ(run(skel2->progs.read_value), -ECANCELED, "not_allocated_in_second");
+	ASSERT_OK(run(skel1->progs.read_value), "read_value");
+	ASSERT_EQ(skel1->bss->value, 7, "allocated_in_first");
+out:
+	typed_arena__destroy(skel2);
+	typed_arena__destroy(skel1);
+}
+
+/*
+ * When the map goes away, the kptrs in allocated objects and in scratch memory
+ * are dropped. Every unallocated page in this typed arena maps the same scratch
+ * page, so a kptr stored through a second such page replaces the first.
+ */
+static void test_teardown_drops_kptrs(void)
+{
+	long ps = getpagesize(), refs;
+	struct typed_arena *skel;
+
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	refs = ref_cnt(skel);
+	if (!ASSERT_OK(run(skel->progs.alloc_any), "alloc_any"))
+		goto out;
+	ASSERT_OK(run(skel->progs.stash_ref), "stash_in_object");
+
+	skel->bss->addr = (void *)(3 * ps);
+	ASSERT_EQ(run(skel->progs.helper_touch), -ECANCELED, "scratch_mapped");
+	ASSERT_OK(run(skel->progs.stash_ref), "stash_in_scratch");
+	skel->bss->addr = (void *)(4 * ps);
+	ASSERT_EQ(run(skel->progs.helper_touch), -ECANCELED, "scratch_mapped_again");
+	ASSERT_OK(run(skel->progs.stash_ref), "stash_in_scratch_again");
+	ASSERT_EQ(ref_cnt(skel), refs + 2, "one_ref_in_scratch");
+	typed_arena__destroy(skel);
+
+	skel = typed_arena__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	ASSERT_TRUE(poll_until(ref_cnt(skel) == refs), "refs_dropped");
+out:
+	typed_arena__destroy(skel);
+}
+
 void serial_test_typed_arena(void)
 {
 	if (!typed_arena_setup())
 		return;
 	if (test__start_subtest("registration"))
 		test_registration();
+	if (test__start_subtest("lifecycle"))
+		test_lifecycle();
+	if (test__start_subtest("cancel_releases_refs"))
+		test_cancel_releases_refs();
+	if (test__start_subtest("alloc_meets_scratch"))
+		test_alloc_meets_scratch();
+	if (test__start_subtest("free_from_second_object"))
+		test_free_from_second_object();
+	if (test__start_subtest("multi_page_object"))
+		test_multi_page_object();
+	if (test__start_subtest("typed_arena_per_btf"))
+		test_typed_arena_per_btf();
+	if (test__start_subtest("teardown_drops_kptrs"))
+		test_teardown_drops_kptrs();
 }
diff --git a/tools/testing/selftests/bpf/progs/typed_arena.c b/tools/testing/selftests/bpf/progs/typed_arena.c
index 57ae9cf71df7..10e256b5e6e1 100644
--- a/tools/testing/selftests/bpf/progs/typed_arena.c
+++ b/tools/testing/selftests/bpf/progs/typed_arena.c
@@ -49,4 +49,216 @@ int cast_then_fail(void *ctx)
 	return o->ref != NULL;
 }
 
+#define CLOCK_MONOTONIC 1
+#define TYPE_ID(T) bpf_core_type_id_local(T)
+
+/* The number of pages to allocate or free */
+__u32 page_cnt = 1;
+/* What read_value() read, and what write_value() writes */
+__u64 value;
+/* See read_ref_cnt() */
+__u64 ref_cnt;
+
+SEC("typed_arena")
+int alloc_any(void *ctx)
+{
+	struct obj *o;
+
+	o = bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct obj), NULL, page_cnt, NUMA_NO_NODE);
+	if (!o)
+		return 1;
+	addr = o;
+	return 0;
+}
+
+/* Allocate the chunk of addr. Return 0 if that worked, 1 if not. */
+SEC("typed_arena")
+int alloc_at(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	return !bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct obj), o, page_cnt, NUMA_NO_NODE);
+}
+
+SEC("typed_arena")
+int free_at(void *ctx)
+{
+	bpf_typed_arena_free_pages(&arena, bpf_arena_type_cast(addr, struct obj), page_cnt);
+	return 0;
+}
+
+SEC("typed_arena")
+int read_value(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	value = o->value;
+	return 0;
+}
+
+SEC("typed_arena")
+int write_value(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	o->value = value;
+	return 0;
+}
+
+/* Put a new reference to the test module's object in the kptr of the object at addr. */
+SEC("typed_arena")
+int stash_ref(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+	struct obj *o;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	o = bpf_arena_type_cast(addr, struct obj);
+	p = bpf_kptr_xchg(&o->ref, p);
+	if (p)
+		bpf_kfunc_call_test_release(p);
+	return 0;
+}
+
+/* The reference count of the test module's object, less the reference taken here */
+SEC("typed_arena")
+int read_ref_cnt(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	ref_cnt = p->cnt.refs.counter - 1;
+	bpf_kfunc_call_test_release(p);
+	return 0;
+}
+
+/* A helper touches the object at addr. */
+SEC("typed_arena")
+int helper_touch(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	return bpf_timer_init(&o->timer, &arena, CLOCK_MONOTONIC);
+}
+
+SEC("typed_arena")
+int store_holding_ref(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+	struct obj *o;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	o = bpf_arena_type_cast(addr, struct obj);
+	o->value = value;
+	bpf_kfunc_call_test_release(p);
+	return 0;
+}
+
+SEC("typed_arena")
+int helper_holding_ref(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+	struct obj *o;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	o = bpf_arena_type_cast(addr, struct obj);
+	bpf_timer_init(&o->timer, &arena, CLOCK_MONOTONIC);
+	bpf_kfunc_call_test_release(p);
+	return 0;
+}
+
+/* 64 KiB, a chunk of several pages, with a timer and a kptr in its last page */
+struct big_obj {
+	struct prog_test_ref_kfunc __kptr *ref;
+	__u64 value;
+	char pad[65536 - 24 - sizeof(struct bpf_timer)];
+	struct bpf_timer timer;
+	struct prog_test_ref_kfunc __kptr *tail;
+};
+
+struct bpf_spin_lock alloc_lock __hidden SEC(".data.alloc_lock");
+
+/* Allocate page_cnt pages anywhere, under a BPF spin lock, where the kfunc must not sleep. */
+SEC("typed_arena")
+int big_alloc(void *ctx)
+{
+	struct big_obj *o;
+
+	bpf_spin_lock(&alloc_lock);
+	o = bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct big_obj), NULL, page_cnt,
+					NUMA_NO_NODE);
+	bpf_spin_unlock(&alloc_lock);
+	if (!o)
+		return 1;
+	addr = o;
+	return 0;
+}
+
+/* Allocate the chunk of addr. Return 0 if that worked, 1 if not. */
+SEC("typed_arena")
+int big_alloc_at(void *ctx)
+{
+	struct big_obj *o = bpf_arena_type_cast(addr, struct big_obj);
+
+	return !bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct big_obj), o, page_cnt,
+					    NUMA_NO_NODE);
+}
+
+SEC("typed_arena")
+int big_free(void *ctx)
+{
+	bpf_typed_arena_free_pages(&arena, bpf_arena_type_cast(addr, struct big_obj), page_cnt);
+	return 0;
+}
+
+/* Write the first and the last scalar byte of the object at addr and read them back. */
+SEC("typed_arena")
+int big_write_ends(void *ctx)
+{
+	struct big_obj *o = bpf_arena_type_cast(addr, struct big_obj);
+
+	o->value = 1;
+	o->pad[sizeof(o->pad) - 1] = 2;
+	barrier_var(o);
+	return o->value != 1 || o->pad[sizeof(o->pad) - 1] != 2;
+}
+
+SEC("typed_arena")
+int big_stash_tail(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+	struct big_obj *o;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	o = bpf_arena_type_cast(addr, struct big_obj);
+	p = bpf_kptr_xchg(&o->tail, p);
+	if (p)
+		bpf_kfunc_call_test_release(p);
+	return 0;
+}
+
+/* A helper touches the last page of the object at addr. */
+SEC("typed_arena")
+int big_helper_touch_tail(void *ctx)
+{
+	struct big_obj *o = bpf_arena_type_cast(addr, struct big_obj);
+
+	return bpf_timer_init(&o->timer, &arena, CLOCK_MONOTONIC);
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
index 4244fbbba510..045a1fd0a71e 100644
--- a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
@@ -303,4 +303,479 @@ int cast_rejects_oversized(void *ctx)
 	return obj->pad[0];
 }
 
+SEC("typed_arena")
+__description("a program reads and writes the scalar fields of an object, up to its last byte")
+__success __retval(0)
+int access_scalar_field(void *ctx)
+{
+	struct typed_obj *obj = alloc_obj(struct typed_obj);
+	volatile __u8 *last;
+
+	if (!obj)
+		return 1;
+	obj->value = 7;
+	barrier();
+	if (obj->value != 7)
+		return 2;
+	last = (void *)obj + sizeof(*obj) - 1;
+	*last = 9;
+	return *last != 9;
+}
+
+SEC("typed_arena")
+__description("atomic operations work on a scalar field")
+__success __retval(7)
+int access_atomic(void *ctx)
+{
+	struct typed_obj *obj = alloc_obj(struct typed_obj);
+
+	if (!obj)
+		return 1;
+	obj->value = 1;
+	__sync_fetch_and_add(&obj->value, 2);
+	if (__sync_fetch_and_or(&obj->value, 4) != 3)
+		return 2;
+	return obj->value;
+}
+
+SEC("typed_arena")
+__description("an access to an object without a page cancels the program")
+__success __retval(-ECANCELED)
+__stderr("ERROR: Arena WRITE access to struct typed_obj at unmapped offset 0x{{[0-9a-f]+}}. The program is unwound")
+int access_without_page(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+
+	obj->value = 7;
+	return 0;
+}
+
+SEC("typed_arena")
+__description("an atomic operation on an object without a page cancels the program")
+__success __retval(-ECANCELED)
+int access_atomic_without_page(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+
+	return __sync_fetch_and_or(&obj->value, 4);
+}
+
+SEC("typed_arena")
+__description("the slot padding after the struct is not part of the object")
+__failure __msg("access beyond struct other_obj at off 24 size 1")
+int access_past_struct(void *ctx)
+{
+	struct other_obj *obj = bpf_arena_type_cast(addr, struct other_obj);
+
+	return *((__u8 *)obj + sizeof(*obj));
+}
+
+SEC("typed_arena")
+__description("an access to an object needs a constant offset")
+__failure __msg("variable offset access to struct typed_obj in a typed arena")
+int access_variable_offset(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+	void *p;
+
+	p = (void *)obj + (bpf_get_prandom_u32() & 8);
+	return *(__u64 *)p;
+}
+
+/* 24 bytes, in 32-byte slots, with a link to another node */
+struct node_obj {
+	struct task_struct __kptr *task;
+	struct node_obj *next;
+	__u64 value;
+};
+
+SEC("typed_arena")
+__description("a pointer member of an object loads as a scalar")
+__failure __msg("invalid mem access 'scalar'")
+int ptr_member_loads_scalar(void *ctx)
+{
+	struct node_obj *node = bpf_arena_type_cast(addr, struct node_obj);
+
+	return node->next->value;
+}
+
+SEC("typed_arena")
+__description("objects linked by pointer members are walked by testing each link and casting it")
+__success __retval(3)
+int ptr_member_walk(void *ctx)
+{
+	struct node_obj *first, *second, *node, *next;
+	__u64 sum = 0;
+	int i;
+
+	first = alloc_obj(struct node_obj);
+	second = alloc_obj(struct node_obj);
+	if (!first || !second)
+		return -1;
+	first->value = 1;
+	first->next = second;
+	second->value = 2;
+	second->next = NULL;
+
+	node = first;
+	for (i = 0; i < 3; i++) {
+		sum += node->value;
+		next = node->next;
+		if (!next)
+			break;
+		node = bpf_arena_type_cast(next, struct node_obj);
+	}
+	return sum;
+}
+
+/* 32-byte slot with a link that has no struct type */
+struct void_link_obj {
+	struct task_struct __kptr *task;
+	void *link;
+	__u64 value;
+};
+
+SEC("typed_arena")
+__description("a void pointer member loads as a scalar, which casts to an object")
+__success __retval(0)
+int void_member_cast(void *ctx)
+{
+	struct void_link_obj *obj, *next;
+
+	obj = bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct void_link_obj), NULL, 1,
+					  NUMA_NO_NODE);
+	if (!obj)
+		return 1;
+	obj->value = 3;
+	obj->link = obj;
+	barrier();
+	next = bpf_arena_type_cast(obj->link, struct void_link_obj);
+	return next->value - 3;
+}
+
+SEC("typed_arena")
+__description("a helper does not take a typed arena pointer as memory")
+__failure __msg("R1 type=typed_arena_ptr_ expected=")
+int helper_rejects_typed_pointer(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+	__u64 src = 0;
+
+	bpf_probe_read_kernel(&obj->value, sizeof(obj->value), &src);
+	return 0;
+}
+
+SEC("typed_arena")
+__description("bpf_obj_drop() does not take a typed arena object")
+__failure __msg("R1 type=typed_arena_ptr_ expected=ptr_, percpu_ptr_")
+int obj_drop_rejects_typed_pointer(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+
+	bpf_obj_drop(obj);
+	return 0;
+}
+
+/*
+ * A load from a typed arena object becomes an access to arena, which can fault,
+ * and a load from an allocated object does not. One insn cannot be both.
+ */
+SEC("typed_arena")
+__description("one load cannot serve a typed arena object and an allocated object")
+__failure __msg("same insn cannot be used with different pointers")
+int load_typed_or_allocated(void *ctx)
+{
+	struct node_obj *node, *allocated;
+
+	allocated = bpf_obj_new(struct node_obj);
+	if (!allocated)
+		return 1;
+	node = bpf_arena_type_cast(addr, struct node_obj);
+	asm volatile("call %[bpf_get_prandom_u32];"
+		     "if r0 == 0 goto 1f;"
+		     "r1 = %[node];"
+		     "goto 2f;"
+		     "1: r1 = %[allocated];"
+		     "2: r2 = *(u64 *)(r1 + 16);"
+		     :: [node] "r"(node), [allocated] "r"(allocated), __imm(bpf_get_prandom_u32)
+		     : "r0", "r1", "r2", "r3", "r4", "r5", "memory");
+	bpf_obj_drop(allocated);
+	return 0;
+}
+
+struct local_node {
+	__u64 value;
+};
+
+struct kptr_obj {
+	struct task_struct __kptr *task;
+	struct local_node __kptr *node;
+	__u64 value;
+};
+
+SEC("typed_arena")
+__description("a task moves into a kptr with bpf_kptr_xchg() and out with the atomic exchange")
+__success __retval(0)
+int kptr_xchg(void *ctx)
+{
+	struct task_struct *task;
+	struct kptr_obj *obj;
+
+	obj = alloc_obj(struct kptr_obj);
+	if (!obj)
+		return 1;
+	task = bpf_task_acquire(bpf_get_current_task_btf());
+	if (!task)
+		return 2;
+	/* The object is new, so the field held NULL. */
+	task = bpf_kptr_xchg(&obj->task, task);
+	if (task) {
+		bpf_task_release(task);
+		return 3;
+	}
+	task = __sync_lock_test_and_set(&obj->task, NULL);
+	if (!task)
+		return 4;
+	bpf_task_release(task);
+	return 0;
+}
+
+/* bpf_kptr_xchg() is inlined to the atomic exchange, an access like any other. */
+SEC("typed_arena")
+__description("an exchange in an object without a page cancels the program before it is made")
+__success __retval(-ECANCELED)
+__stderr("ERROR: Arena WRITE access to struct kptr_obj at unmapped offset 0x{{[0-9a-f]+}}. The program is unwound")
+int kptr_xchg_without_page(void *ctx)
+{
+	struct kptr_obj *obj = bpf_arena_type_cast(addr, struct kptr_obj);
+	struct task_struct *task;
+
+	task = bpf_task_acquire(bpf_get_current_task_btf());
+	if (!task)
+		return 2;
+	task = bpf_kptr_xchg(&obj->task, task);
+	if (task)
+		bpf_task_release(task);
+	return 0;
+}
+
+/*
+ * Whether the program still holds the task in keep depends on own, so the landing pad of the
+ * exchange would need a hidden slot for it. The exchange can fault before it takes task, which a
+ * hidden slot cleared in front of the call would lose. So the function gets no hidden slots for
+ * references.
+ */
+SEC("typed_arena")
+__description("an exchange that can fault leaves its function without hidden slots for references")
+__failure __msg("landing pad of arena access at {{[0-9]+}}: conflict: a resource is held on some paths only")
+int kptr_xchg_own(void *ctx)
+{
+	struct kptr_obj *obj = bpf_arena_type_cast(addr, struct kptr_obj);
+	struct task_struct *cur = bpf_get_current_task_btf(), *task, *keep;
+	__u64 own = bpf_get_prandom_u32() & 1;
+
+	keep = own ? bpf_task_acquire(cur) : cur;
+	if (!keep)
+		return 1;
+	task = bpf_task_acquire(cur);
+	if (task) {
+		task = bpf_kptr_xchg(&obj->task, task);
+		if (task)
+			bpf_task_release(task);
+	}
+	if (own)
+		bpf_task_release(keep);
+	return 0;
+}
+
+struct kptr_value {
+	struct task_struct __kptr *task;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct kptr_value);
+} kptr_map SEC(".maps");
+
+/*
+ * Inlined, the exchange in a typed arena object is an access that can fault, and the exchange in
+ * a map value is not. One insn cannot be both.
+ */
+SEC("typed_arena")
+__description("a call cannot take a typed arena object on some paths only")
+__failure __msg("same call cannot be used with and without arena pointer")
+int kptr_xchg_arena_or_map(void *ctx)
+{
+	struct kptr_obj *obj = bpf_arena_type_cast(addr, struct kptr_obj);
+	struct task_struct *task, **dst;
+	struct kptr_value *v;
+	int key = 0;
+
+	v = bpf_map_lookup_elem(&kptr_map, &key);
+	if (!v)
+		return 1;
+	task = bpf_task_acquire(bpf_get_current_task_btf());
+	if (!task)
+		return 2;
+	dst = bpf_get_prandom_u32() & 1 ? &obj->task : &v->task;
+	task = bpf_kptr_xchg(dst, task);
+	if (task)
+		bpf_task_release(task);
+	return 0;
+}
+
+/* The object goes away with the map, and the kernel drops the node then. */
+SEC("typed_arena")
+__description("an object can keep a kptr to an object of bpf_obj_new()")
+__success __retval(0)
+int kptr_local_object(void *ctx)
+{
+	struct local_node *node;
+	struct kptr_obj *obj;
+
+	obj = alloc_obj(struct kptr_obj);
+	if (!obj)
+		return 1;
+	node = bpf_obj_new(struct local_node);
+	if (!node)
+		return 2;
+	node = bpf_kptr_xchg(&obj->node, node);
+	if (node)
+		bpf_obj_drop(node);
+	return 0;
+}
+
+SEC("typed_arena")
+__description("a kptr is not written directly")
+__failure __msg("direct access to kptr is disallowed")
+int kptr_write_directly(void *ctx)
+{
+	struct kptr_obj *obj = bpf_arena_type_cast(addr, struct kptr_obj);
+
+	obj->task = NULL;
+	return 0;
+}
+
+SEC("typed_arena")
+__description("an exchange checks the pointer against the type of the kptr")
+__failure __msg("invalid kptr access, R2 type=ptr_local_node expected=ptr_task_struct")
+int kptr_xchg_wrong_type(void *ctx)
+{
+	struct kptr_obj *obj = bpf_arena_type_cast(addr, struct kptr_obj);
+	struct local_node *node;
+
+	node = bpf_obj_new(struct local_node);
+	if (!node)
+		return 2;
+	node = bpf_kptr_xchg(&obj->task, node);
+	if (node)
+		bpf_obj_drop(node);
+	return 0;
+}
+
+SEC("typed_arena")
+__description("the allocation kfunc gets the typed arena in place of the type ID")
+__success __retval(0)
+__xlated("r2 = 0x{{[0-9a-f]+[0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]}}")
+__xlated("call kernel-function")
+int pages_alloc(void *ctx)
+{
+	struct typed_obj *obj = alloc_obj(struct typed_obj);
+
+	if (!obj)
+		return 1;
+	obj->value = 5;
+	barrier();
+	return obj->value != 5;
+}
+
+SEC("typed_arena")
+__description("an allocation at an allocated chunk fails")
+__success __retval(0)
+int pages_alloc_at_allocated_chunk(void *ctx)
+{
+	struct typed_obj *obj, *second;
+
+	obj = bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), NULL, 2, NUMA_NO_NODE);
+	if (!obj)
+		return 1;
+	if (bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), obj, 1, NUMA_NO_NODE))
+		return 2;
+	second = bpf_arena_type_cast((void *)obj + __PAGE_SIZE, struct typed_obj);
+	if (bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), second, 1, NUMA_NO_NODE))
+		return 3;
+	return 0;
+}
+
+SEC("typed_arena")
+__description("an allocation must fit in the 4 GiB region")
+__success __retval(0)
+int pages_alloc_past_region_end(void *ctx)
+{
+	struct typed_obj *last, *obj;
+
+	last = bpf_arena_type_cast(0x100000000ULL - __PAGE_SIZE, struct typed_obj);
+	if (bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), last, 2, NUMA_NO_NODE))
+		return 1;
+	obj = bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), last, 1, NUMA_NO_NODE);
+	return obj != last;
+}
+
+/*
+ * The free worker waits for the programs that run, so a freed object stays
+ * until the program ends, and no allocation takes its chunk before then.
+ */
+SEC("typed_arena")
+__description("a freed object stays usable until the program ends")
+__success __retval(0)
+int pages_free_is_deferred(void *ctx)
+{
+	struct typed_obj *obj = alloc_obj(struct typed_obj);
+
+	if (!obj)
+		return 1;
+	obj->value = 7;
+	bpf_typed_arena_free_pages(&arena, obj, 1);
+	barrier();
+	if (obj->value != 7)
+		return 2;
+	if (bpf_typed_arena_alloc_pages(&arena, TYPE_ID(struct typed_obj), obj, 1, NUMA_NO_NODE))
+		return 3;
+	return 0;
+}
+
+SEC("typed_arena")
+__description("the allocation kfunc needs a struct with special fields")
+__failure __msg("kfunc bpf_typed_arena_alloc_pages needs a struct with special fields, plain_obj has none")
+int pages_alloc_plain_struct(void *ctx)
+{
+	return alloc_obj(struct plain_obj) == NULL;
+}
+
+/* The verifier puts the typed arena of the type into the call, once for all paths. */
+SEC("typed_arena")
+__description("one call of the allocation kfunc takes one type")
+__failure __msg("same call cannot be used with different types")
+int pages_alloc_one_type_per_call(void *ctx)
+{
+	asm volatile("r6 = %[typed];"
+		     "r7 = %[other];"
+		     "call %[bpf_get_prandom_u32];"
+		     "r2 = r6;"
+		     "if r0 == 0 goto 1f;"
+		     "r2 = r7;"
+		     "1: r1 = %[arena] ll;"
+		     "r3 = 0;"
+		     "r4 = 1;"
+		     "r5 = -1;"
+		     "call %[bpf_typed_arena_alloc_pages];"
+		     :: [typed] "r"(TYPE_ID(struct typed_obj)), [other] "r"(TYPE_ID(struct other_obj)),
+			__imm_addr(arena), __imm(bpf_get_prandom_u32),
+			__imm(bpf_typed_arena_alloc_pages)
+		     : "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7", "memory");
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.1-Meta


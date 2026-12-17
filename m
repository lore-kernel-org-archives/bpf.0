Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527266;
	b=EGtCSl/wt4ZCtzDq1kcCaKoTXGHWotTbnp7wPqpKT3s1su4IsLHtFvuOnhEs91o64YSI
	 21pNBajbup2TWNig3yite5/QyIeiRwZUiCafaQtFg1O7JP9squyvHX1bE4e9ZySp3fjqO
	 uK28JynfSLGRnVE8C2XXCD4IdIASwzEVZ/HE73FWzSZzV8sBnkmWN6935hIt1cvJlnMxZ
	 hSgu09oUQXRA/kNy7wNVWfpmZROct/fUJjp841Y2EYhkcI0oLU9pmQ2HaqpDhXVmoZd+7
	 okhI9lB0t83ojAPbvAaFhSIZ8x4ZpoxgxiT0jHKvRcB3TCKtuCOU76y9RY3YEiz3pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=14GkfLYdw0fRoCDivwOeh2ZHSkUCKeU8cn+8zJj/VkU=;
	b=YCl2JRhSqa4mRXqeUh1USWvmHR0h5pEvDze4WgEODMMMHwRAltkoai6fhhWDxN2ACjGA
	 PpkO1cFY1/72KHwzQ7UzB7B7PdRoVgkZAmH7c6GQ+aJAszMqkStx9nnVFrcB43sg5dhmD
	 VOngqrnAqSTfSv6raiveMIljwVxKZUokghvJfAhdEIEM+N837dZMXr6TJz/u1gDajNFu2
	 OPUG1ztl7hweUWhCt/ooySV5gldrjJ1S/JY/E7StoxEBvzil96NCEweAhzPey0Ga5REME
	 IanfMiD3+qOwS6cWdiWJ6HAXv+EeaYSI+8Rf7xO1EYDrqT2VfThaaF9k7ObuJpZoDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtQp+kLT;
	arc=none smtp.remote-ip=74.125.230.199
Received: from mail-qk2-f7.google.com (mail-qk2-f7.google.com [74.125.230.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2944606A6AA
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2944606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtQp+kLT
Received: by mail-qk2-f7.google.com with SMTP id d75a77b69052e-55e7363a7a3so5687441cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527265; x=1798132065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14GkfLYdw0fRoCDivwOeh2ZHSkUCKeU8cn+8zJj/VkU=;
        b=KtQp+kLTDU6xeligtZw2qNKEK8H6PyIOvRWYBNIR3Un+KhhKQNghySY62IyA6ib8s6
         DbSW1INW8bpvC2tsLSknO9jb2DiJsXDxZCkSlUnSl5GKd0BRYu5Ws1A8EuGzHSWkBY+q
         iySP/i4dx40nkHwpnWODqfC04xQUoTnRdMqabozL9ExGtQxxcRlVMiziUXZZbM4DVB2G
         cYEiddF7aMqf0trNzLEULE2FOth69pVRp1qfImDag1ypujNxzeTCk5XUfd+DuxYmVTZp
         0Msbnh+Bcm7aeZI6LNyd8Ik4J1Xu0ufh4AhV3qZtzbjYw5rlq6swQTGk5OBIVJnyhvx+
         n+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527265; x=1798132065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=14GkfLYdw0fRoCDivwOeh2ZHSkUCKeU8cn+8zJj/VkU=;
        b=l1PlL83phYb8Pv/F+/vlpQV/B5iVAinrKKmPR/Ce087zuLr38Tm2B4zYOrcJ4oqnVa
         LePntG4bXxPbGtik/NrQlsl6HBJzU2OMlCq2AFCt0je6komRDDR39qZIPC8eRS9vcy5A
         JVe5aGz7SiLAHNNK8uvmFVR4j4OYi3BeRjxOSV0VaFMttFJVxgIMew4rBjRn0VpBabc+
         /lJ9bWdU0OX9YEUC6WCFHBtAavJC32EcnNUPJz0Po0uT7U+HIZfZEZMSmIhd6LrxJQOG
         /qEwIHYDh8Ttr6yAXjq11IYa9bCtqJT9K0txPzgN2FzDlfFEBKSpsO8+XWJAFLfRJySs
         YZmA==
X-Gm-Message-State: AB4q+uEKPu0bZgHAmognI/4Xmsk2gn0YRt3Eipo4fP5UfT0VwfONj9FL
	a+Yny03q6IUYvcMHeSnXqQUbHcSM8EOff73BM73MaXGpjCUbu/HEjyQzG7eceRDuj9k=
X-Gm-Gg: AZFdTZd/NxQcswtZlKPK4U8Pk+a3EL2pG5NqXssEk/9FQ9eOwuccS1j8IQVRnjrhojy
	mRzCCjxF4qubo79/aDYZmueXQ3KlHtt9PKuuqKIaM8qZ6R+klG2yU71cKnJD2d6mle0ANGpNnSj
	n4Ew/c4e7s3/Ixh2Fpcy+oNvh8N4WGmyZCDCH3u4wCdFkrTCWR1MghzD3a2WUIi180DKDexDy3c
	M8Pga/7PlDzj2F87Cs8IsVQ77PcosckSrkHHLBoP4bnz7Fhyw+FnQKHdbdqGHZKHOMAoVBXcupR
	uGsctqUQ4heI7yRmfTgEo1wBG4IWBi9GOLigbgKguUbECEq3fZhsd+RNoPoXEfYGCGdRx35aDa9
	o5f3vhX8GAbKU1eSceB8QP9EFCF70o5njSzw70mm6bCyKGf3YF14ZmAbw8Uwri9dTJN8Nx9yuot
	rjyjElEi0pWcbYkUZw2Ap/cCGcTsDnG9IK4XE78Fjp/akEIpYYgGiausqZpy0ZkduRRQqFUf5jg
	jAE/M/t7WLPKAm91qerYvX8Ea5cvTvePlvR7UZUrFvP/k4ILN7jpAx0gv/nPn3wd0VuohoVR8ac
	R3P0AgyFVScXBpMUtcJyGPHVgHWsbUaZHN245yxKklnk3cNg0Bv4aPTwKrH6ivvAHt3TPI/35Js
	43iekz+umhCIPdLTmKBmJWGSdMkj9bNnxA6Ri+wz4P93wnxkMnS5hAIFO
X-Received: by 2002:a05:622a:44e:b0:560:2dfc:148b with SMTP id d75a77b69052e-56050a074f3mr44229931cf.46.1797527264648;
        Thu, 17 Dec 2026 09:07:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dffdsm49928501cf.14.2026.12.17.09.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:44 -0800 (PST)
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
Subject: [PATCH bpf-next v1 36/36] selftests/bpf: Test async fields in typed arenas
Date: Thu, 17 Dec 2026 18:06:38 +0100
Message-ID: <7a922405a0576bc769aeafe932cbcf0cc50b6eeb.1797527076.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17195; h=from:subject:message-id; bh=4/S8Z/eZ7+b61QONInUpM/0cuNSap6RlAy53VX8NU4I=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTLPSpiD1TOYN7uCp9xRuhOXPzGCOW7VJkOHcaR1W5eR/ P7g6SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJH7rgz/PTrK9mqlTuyP2770zFTHj7 +dQq1lWVfZC8f/a46aWaP4hOF/2Tm7Jd/qxL7ULdt5aD7nMt3ftxh07hT7/gyfdCqBfVYWAwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The verifier tests check that a helper that faults in an object without a
page cancels the program when it returns, that an async field must not
cross a page, that a workqueue takes the arena as its map, and that its
callback gets the object and cannot write its special fields directly.

The run-time tests check:
 - timer, workqueue and task work callbacks get the arena, a NULL key and
   the object
 - a timer that a helper set up in scratch memory never gets a callback:
   the chunk keeps its scratch memory when a free covers it, so it is never
   allocated, and a callback cannot be set through another object that maps
   the same scratch page
 - a free cancels the timer of its object
 - a workqueue callback can free its own object and still read it
 - dropping the last user reference cancels the callbacks of all objects

All but the first then wait for the arena to go away. A callback left
behind would keep it: the callback keeps its program, and the program
keeps the arena. The callbacks, the free worker and the teardown run
asynchronously, so the tests poll for them. The scratch test frees the
chunk with the scratch page together with an allocated one, whose
allocation shows when the free is done.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../selftests/bpf/prog_tests/typed_arena.c    | 182 ++++++++++++++++
 .../selftests/bpf/progs/typed_arena_async.c   | 200 ++++++++++++++++++
 .../bpf/progs/verifier_typed_arena.c          |  72 +++++++
 3 files changed, 454 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/typed_arena_async.c

diff --git a/tools/testing/selftests/bpf/prog_tests/typed_arena.c b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
index 32430c1dda57..fe90b2b9c584 100644
--- a/tools/testing/selftests/bpf/prog_tests/typed_arena.c
+++ b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
@@ -6,6 +6,7 @@
 
 #include "typed_arena.h"
 #include "typed_arena.skel.h"
+#include "typed_arena_async.skel.h"
 
 /*
  * bpf_arena_type_cast() in bpf_experimental.h leaves -1 - N in imm, and the
@@ -457,6 +458,177 @@ static void test_teardown_drops_kptrs(void)
 	typed_arena__destroy(skel);
 }
 
+/* Wait for the map with @map_id to go away. Opening it would add a user reference. */
+static void check_arena_released(__u32 map_id)
+{
+	__u32 id = 0;
+	int err;
+
+	ASSERT_TRUE(poll_until((err = bpf_map_get_next_id(map_id - 1, &id)) == -ENOENT ||
+			       (!err && id != map_id)), "arena_released");
+}
+
+static __u32 map_id(struct bpf_map *map)
+{
+	struct bpf_map_info info = {};
+	__u32 len = sizeof(info);
+
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(map), &info, &len), "map_info"))
+		return 0;
+	return info.id;
+}
+
+/* Timer, workqueue and task work callbacks get the arena, a NULL key and the object. */
+static void test_async_callbacks(void)
+{
+	struct typed_arena_async *skel;
+
+	skel = typed_arena_async__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->timer_key = skel->bss->wq_key = skel->bss->tw_key = ~0ULL;
+	if (!ASSERT_OK(run(skel->progs.init_callbacks), "init_callbacks") ||
+	    !ASSERT_OK(run(skel->progs.start_callbacks), "start_callbacks"))
+		goto out;
+	poll_until(READ_ONCE(skel->bss->timer_fired) && READ_ONCE(skel->bss->wq_fired) &&
+		   READ_ONCE(skel->bss->tw_fired));
+	ASSERT_EQ(skel->bss->timer_fired, 1, "timer_fired");
+	ASSERT_EQ(skel->bss->wq_fired, 1, "wq_fired");
+	ASSERT_EQ(skel->bss->tw_fired, 1, "tw_fired");
+	ASSERT_EQ(skel->bss->timer_key, 0, "timer_key");
+	ASSERT_EQ(skel->bss->wq_key, 0, "wq_key");
+	ASSERT_EQ(skel->bss->tw_key, 0, "tw_key");
+out:
+	typed_arena_async__destroy(skel);
+}
+
+/*
+ * A helper that faults at an unallocated object x sets up its timer in scratch
+ * memory. The chunk of x keeps the scratch memory, even when a free covers it,
+ * so x is never allocated, and the timer never gets a callback, not even
+ * through an unallocated object y that maps the same scratch page. A callback
+ * would keep its program, and the program the arena.
+ */
+static void test_async_scratch(void)
+{
+	long ps = getpagesize();
+	void *x = (void *)ps, *z = (void *)(2 * ps), *y = (void *)(3 * ps);
+	struct typed_arena_async *skel;
+	__u32 id;
+
+	skel = typed_arena_async__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	id = map_id(skel->maps.arena);
+	skel->bss->addr = x;
+	ASSERT_EQ(run(skel->progs.timer_init_at), -ECANCELED, "timer_in_scratch");
+	ASSERT_EQ(run(skel->progs.alloc_at), 1, "x_not_allocated");
+
+	/* Free x together with z, whose allocation shows when the free is done. */
+	skel->bss->addr = z;
+	if (!ASSERT_OK(run(skel->progs.alloc_at), "alloc_z"))
+		goto out;
+	skel->bss->addr = x;
+	skel->data->page_cnt = 2;
+	ASSERT_OK(run(skel->progs.free_at), "free_x_and_z");
+	skel->data->page_cnt = 1;
+	skel->bss->addr = z;
+	ASSERT_TRUE(poll_until(run(skel->progs.alloc_at) == 0), "z_freed");
+	skel->bss->addr = x;
+	ASSERT_EQ(run(skel->progs.alloc_at), 1, "x_still_not_allocated");
+
+	skel->bss->addr = y;
+	ASSERT_EQ(run(skel->progs.set_callback_at), -ECANCELED, "scratch_at_y");
+	ASSERT_EQ(run(skel->progs.set_callback_at), -ENOENT, "no_callback");
+out:
+	typed_arena_async__destroy(skel);
+	check_arena_released(id);
+}
+
+/*
+ * A free cancels the timer of the object. Otherwise the timer would keep its
+ * program, and the program the arena.
+ */
+static void test_async_free_cancels_timer(void)
+{
+	struct typed_arena_async *skel;
+	long base;
+	__u32 id;
+	int fd;
+
+	skel = typed_arena_async__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	id = map_id(skel->maps.arena);
+	fd = bpf_map__fd(skel->maps.arena);
+	base = map_memlock(fd);
+	if (!ASSERT_OK(run(skel->progs.init_callbacks), "init_callbacks") ||
+	    !ASSERT_OK(run(skel->progs.free_with_pending_timer), "free_with_pending_timer"))
+		goto out;
+	/* Wait for the free: from then on, only it can cancel the timer. */
+	ASSERT_TRUE(poll_until(map_memlock(fd) == base), "freed");
+out:
+	typed_arena_async__destroy(skel);
+	check_arena_released(id);
+}
+
+/* A workqueue callback can free its own object and still read it. */
+static void test_async_free_in_callback(void)
+{
+	struct typed_arena_async *skel;
+	__u32 id;
+
+	skel = typed_arena_async__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	id = map_id(skel->maps.arena);
+	if (!ASSERT_OK(run(skel->progs.init_callbacks), "init_callbacks") ||
+	    !ASSERT_OK(run(skel->progs.free_in_wq_callback), "free_in_wq_callback"))
+		goto out;
+	poll_until(READ_ONCE(skel->bss->wq_fired));
+	ASSERT_EQ(skel->bss->wq_fired, 1, "read_after_free");
+out:
+	typed_arena_async__destroy(skel);
+	check_arena_released(id);
+}
+
+/*
+ * A callback keeps its program, and the program keeps the arena. When the last
+ * user reference to the arena goes away, the callbacks of all objects are
+ * cancelled, as in other maps, so that the arena can go away.
+ */
+static void test_async_uref(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct typed_arena_async *skel;
+	int prog_fd, map_fd, err;
+	__u32 id;
+
+	skel = typed_arena_async__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	id = map_id(skel->maps.arena);
+	if (!ASSERT_OK(run(skel->progs.init_callbacks), "init_callbacks") ||
+	    !ASSERT_OK(run(skel->progs.arm_timer), "arm_timer")) {
+		typed_arena_async__destroy(skel);
+		return;
+	}
+	/* A program keeps the arena, without a user reference. */
+	prog_fd = dup(bpf_program__fd(skel->progs.timer_after_uref));
+	typed_arena_async__destroy(skel);
+	if (!ASSERT_OK_FD(prog_fd, "dup_prog"))
+		return;
+	map_fd = bpf_map_get_fd_by_id(id);
+	if (ASSERT_OK_FD(map_fd, "new_uref")) {
+		err = bpf_prog_test_run_opts(prog_fd, &opts);
+		if (ASSERT_OK(err, "timer_after_uref"))
+			ASSERT_OK((int)opts.retval, "timer_after_uref_ret");
+		close(map_fd);
+	}
+	close(prog_fd);
+	check_arena_released(id);
+}
+
 void serial_test_typed_arena(void)
 {
 	if (!typed_arena_setup())
@@ -477,4 +649,14 @@ void serial_test_typed_arena(void)
 		test_typed_arena_per_btf();
 	if (test__start_subtest("teardown_drops_kptrs"))
 		test_teardown_drops_kptrs();
+	if (test__start_subtest("async_callbacks"))
+		test_async_callbacks();
+	if (test__start_subtest("async_scratch"))
+		test_async_scratch();
+	if (test__start_subtest("async_free_cancels_timer"))
+		test_async_free_cancels_timer();
+	if (test__start_subtest("async_free_in_callback"))
+		test_async_free_in_callback();
+	if (test__start_subtest("async_uref"))
+		test_async_uref();
 }
diff --git a/tools/testing/selftests/bpf/progs/typed_arena_async.c b/tools/testing/selftests/bpf/progs/typed_arena_async.c
new file mode 100644
index 000000000000..41b631b752ad
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/typed_arena_async.c
@@ -0,0 +1,200 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <vmlinux.h>
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_experimental.h"
+#include "bpf_arena_common.h"
+
+#define CLOCK_MONOTONIC 1
+#define ONE_HOUR_NS (3600ULL * 1000000000)
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 2);
+#ifdef __TARGET_ARCH_arm64
+	__ulong(map_extra, 1ULL << 32);
+#else
+	__ulong(map_extra, 1ULL << 44);
+#endif
+} arena SEC(".maps");
+
+struct async_obj {
+	__u64 cookie;
+	struct bpf_timer timer;
+	struct bpf_wq wq;
+	struct bpf_task_work tw;
+};
+
+#define SLOT_SIZE 64
+_Static_assert(sizeof(struct async_obj) > SLOT_SIZE / 2 && sizeof(struct async_obj) <= SLOT_SIZE,
+	       "struct async_obj takes 64-byte slots");
+
+#define TYPE_ID bpf_core_type_id_local(struct async_obj)
+
+/* The object that init_callbacks() sets up */
+void *obj_addr;
+/* Each callback sets its counter to 1, or to -1 if it got the wrong arguments. */
+int timer_fired, wq_fired, tw_fired;
+/* The key that each callback got */
+__u64 timer_key, wq_key, tw_key;
+
+static bool valid_args(void *map, struct async_obj *obj)
+{
+	return map == &arena && obj == obj_addr && obj->cookie == 42;
+}
+
+static int timer_cb(void *map, int *key, struct async_obj *obj)
+{
+	timer_key = (__u64)key;
+	timer_fired = valid_args(map, obj) ? 1 : -1;
+	return 0;
+}
+
+static int wq_cb(void *map, int *key, void *obj)
+{
+	wq_key = (__u64)key;
+	wq_fired = valid_args(map, obj) ? 1 : -1;
+	return 0;
+}
+
+static int tw_cb(struct bpf_map *map, void *key, void *obj)
+{
+	tw_key = (__u64)key;
+	tw_fired = valid_args(map, obj) ? 1 : -1;
+	return 0;
+}
+
+/*
+ * Allocate the first chunk and set up the timer and the workqueue of its
+ * second object. A callback that gets the start of the chunk instead fails
+ * valid_args().
+ */
+SEC("typed_arena")
+int init_callbacks(void *ctx)
+{
+	struct async_obj *first, *obj;
+
+	first = bpf_arena_type_cast(0, struct async_obj);
+	first = bpf_typed_arena_alloc_pages(&arena, TYPE_ID, first, 1, NUMA_NO_NODE);
+	if (!first)
+		return 1;
+	obj = bpf_arena_type_cast((void *)first + SLOT_SIZE, struct async_obj);
+	obj_addr = obj;
+	obj->cookie = 42;
+	if (bpf_timer_init(&obj->timer, &arena, CLOCK_MONOTONIC) ||
+	    bpf_timer_set_callback(&obj->timer, timer_cb))
+		return 2;
+	if (bpf_wq_init(&obj->wq, &arena, 0) || bpf_wq_set_callback(&obj->wq, wq_cb, 0))
+		return 3;
+	return 0;
+}
+
+SEC("typed_arena")
+int start_callbacks(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(obj_addr, struct async_obj);
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	if (bpf_timer_start(&obj->timer, 0, 0))
+		return 1;
+	if (bpf_wq_start(&obj->wq, 0))
+		return 2;
+	return bpf_task_work_schedule_signal(task, &obj->tw, &arena, tw_cb);
+}
+
+/* An object of the scratch test, set by user space. Any value names an object. */
+void *addr;
+__u32 page_cnt = 1;
+
+SEC("typed_arena")
+int timer_init_at(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(addr, struct async_obj);
+
+	return bpf_timer_init(&obj->timer, &arena, CLOCK_MONOTONIC);
+}
+
+SEC("typed_arena")
+int set_callback_at(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(addr, struct async_obj);
+
+	return bpf_timer_set_callback(&obj->timer, timer_cb);
+}
+
+/* Allocate the chunk of addr. Return 0 if that worked, 1 if not. */
+SEC("typed_arena")
+int alloc_at(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(addr, struct async_obj);
+
+	return !bpf_typed_arena_alloc_pages(&arena, TYPE_ID, obj, page_cnt, NUMA_NO_NODE);
+}
+
+SEC("typed_arena")
+int free_at(void *ctx)
+{
+	bpf_typed_arena_free_pages(&arena, bpf_arena_type_cast(addr, struct async_obj), page_cnt);
+	return 0;
+}
+
+SEC("typed_arena")
+int free_with_pending_timer(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(obj_addr, struct async_obj);
+
+	if (bpf_timer_start(&obj->timer, ONE_HOUR_NS, 0))
+		return 1;
+	bpf_typed_arena_free_pages(&arena, obj, 1);
+	return 0;
+}
+
+static int free_cb(void *map, int *key, void *value)
+{
+	struct async_obj *obj = value;
+
+	bpf_typed_arena_free_pages(&arena, obj, 1);
+	wq_fired = obj->cookie == 42 ? 1 : -1;
+	return 0;
+}
+
+SEC("typed_arena")
+int free_in_wq_callback(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(obj_addr, struct async_obj);
+
+	if (bpf_wq_set_callback(&obj->wq, free_cb, 0))
+		return 1;
+	return bpf_wq_start(&obj->wq, 0);
+}
+
+SEC("typed_arena")
+int arm_timer(void *ctx)
+{
+	struct async_obj *obj = bpf_arena_type_cast(obj_addr, struct async_obj);
+
+	return bpf_timer_start(&obj->timer, ONE_HOUR_NS, 0);
+}
+
+/*
+ * Run after the last user reference went away and a new one was taken: the
+ * timer of the object is gone, and the first object of the chunk can have one.
+ */
+SEC("typed_arena")
+int timer_after_uref(void *ctx)
+{
+	struct async_obj *first = bpf_arena_type_cast(0, struct async_obj);
+	struct async_obj *obj = bpf_arena_type_cast(obj_addr, struct async_obj);
+
+	if (bpf_timer_start(&obj->timer, ONE_HOUR_NS, 0) != -EINVAL)
+		return 1;
+	if (bpf_timer_init(&first->timer, &arena, CLOCK_MONOTONIC))
+		return 2;
+	if (bpf_timer_set_callback(&first->timer, timer_cb))
+		return 3;
+	return bpf_timer_start(&first->timer, ONE_HOUR_NS, 0);
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
index 045a1fd0a71e..908a57a3f792 100644
--- a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
@@ -778,4 +778,76 @@ int pages_alloc_one_type_per_call(void *ctx)
 	return 0;
 }
 
+/* 24 bytes, in 32-byte slots */
+struct timer_obj {
+	struct bpf_timer timer;
+	__u64 value;
+};
+
+SEC("typed_arena")
+__description("a helper that faults in an object without a page works on scratch memory, and the program is cancelled when it returns")
+__success __retval(-ECANCELED)
+__stderr("ERROR: Arena {{READ|WRITE}} access to struct timer_obj at unmapped offset 0x{{[0-9a-f]+}}. The program is unwound")
+int helper_without_page(void *ctx)
+{
+	struct timer_obj *obj = bpf_arena_type_cast(addr, struct timer_obj);
+
+	/* CLOCK_MONOTONIC */
+	return bpf_timer_init(&obj->timer, &arena, 1);
+}
+
+struct split_timer {
+	char pad[__PAGE_SIZE - 8];
+	struct bpf_timer timer;
+};
+
+SEC("typed_arena")
+__description("a timer must not cross a page boundary")
+__failure __msg("bpf_timer in struct split_timer crosses a page boundary")
+int cast_rejects_split_timer(void *ctx)
+{
+	struct split_timer *obj = bpf_arena_type_cast(addr, struct split_timer);
+
+	return obj->pad[0];
+}
+
+struct wq_obj {
+	struct bpf_wq wq;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} not_an_arena SEC(".maps");
+
+SEC("typed_arena")
+__description("a workqueue in a typed arena object takes the arena as its map")
+__failure __msg("doesn't match map pointer")
+int wq_wrong_map(void *ctx)
+{
+	struct wq_obj *obj = bpf_arena_type_cast(addr, struct wq_obj);
+
+	return bpf_wq_init(&obj->wq, &not_an_arena, 0);
+}
+
+static int wq_write_field(void *map, int *key, void *value)
+{
+	struct wq_obj *obj = value;
+
+	*(__u64 *)&obj->wq = 0;
+	return 0;
+}
+
+SEC("typed_arena")
+__description("a workqueue callback gets the object and cannot write its special fields directly")
+__failure __msg("direct access to bpf_wq is disallowed")
+int wq_callback_writes_field(void *ctx)
+{
+	struct wq_obj *obj = bpf_arena_type_cast(addr, struct wq_obj);
+
+	return bpf_wq_set_callback(&obj->wq, wq_write_field, 0);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.1-Meta


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100023;
	b=c38E2MddSLqLonOZ0BgKDkffdK+ZhcIMlMskvxNxqQKuzl8DDHuE44R9EiYfLUCNBweh
	 9E81r5hCB7Mj3ADQ+RPfowjrIjO0xk9mR2GOCtemdH6IijfuX/Lfgt3CLYIf/5B/X+oWV
	 C3ksh4Fh1308vdTS3HO6tjlrO408zcfDZKv5IGJrA4971ghoia2BR9yewygri6UX4/q4V
	 GQomkM4DfaMD5wuzWlTY0GXI3tW7Snz2vgdoKaqg7cIxJrtuFtW2sxh+t/yduZHQPzhXZ
	 f0PM71j1GsEKbIoNNEOTJJk8VhIYQRfVIuZ80YGrP5FXjVOP/NY/ptHdlYGLQQvvkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=2oehRXXJDTol6SZy3GyovpKTnJq0ezfckqd/9G3Zlzg=;
	b=LOYuimU4+GH/dI+lIUMEZator1Jms5QR2iIONAQnRoS9n3SrxMwG7/TOnCaudnNLl/hI
	 xjBWEWlB0CZEZIFUwcw3jm6YacItXYMvtldct9csGFLnf+nn3vhwb8ETWVU2x5elX5CFY
	 2SkkbTciM68SD7Gn16m/QBzOevv1iD35aKy8enDaiPQL5NPLThhR1+0pEuogsOsLywK4z
	 WG4V5rWMRdTaJ7+BBhn/84BO7uMbqLZKgDysvEPmJ/kOiDGxCTfmnBaYfl+Dzke1DqCPa
	 I9mlIXXLXRctI0S0sVywEoMI/6iCPJfs4cAmjKkPBpk2JVBo3k7IL5nyAPy0wEJ/s9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiwNlX2C;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE07606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiwNlX2C
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so2091637a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100022; x=1796704822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oehRXXJDTol6SZy3GyovpKTnJq0ezfckqd/9G3Zlzg=;
        b=YiwNlX2Cmt5TwPFjgoMfX5OXEUaEF8i7aA4NOeFRqAP8y8SRcUdDkC7uK0yMJqqUGU
         TaPMWG7b2E113osTdF+w+WPqBNrTvS9vo56LLo2RBJPuqJdGdbzge1IIL4dCXIDSjvY1
         Uer9rfkNemq0e9qBr1CY2XuwfzBYeaHMIc2oBD4yOqx4eLc+BYxiXtpAqvDYu43JaAvk
         lR7bKYK0m3nH7MA+dCUqKum23VTzhh5cecZFvZw8jZrugMQBMGW+rDsOtRbP2B3EmxfA
         b3+Orx2qDLBsranWdpga7+WWeZ6TIiBDbO5Ojd6lYDL2O8UbaUCuUYwmlp6jFpNEcWNt
         kjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100022; x=1796704822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oehRXXJDTol6SZy3GyovpKTnJq0ezfckqd/9G3Zlzg=;
        b=Y9AzAWxnyUrEGrc9BdG6Na7NhPjoeqPFV53xC4NzMLe40c0gn2hGRYtExSZ7GvYio7
         aO8ctNC2zql3A347hq489JplEaGi4IfzMbXJ+p4sxUt2AfEN3hNrIvcKbMS8SJbYUNyx
         SWnHvFiBbJDze0MvSSH7UFJ4M1BS47Ecqk/xz7ge17vNRXiUOg+b4GuI5fOKJtHvo8Oz
         fvu2g8B9dCHOC9aZE6xSfuUXP1UWiI8sPtarxaw5Ra8jmZhzIPXMLZXxFGTk+Gtw9NSR
         j3t7SfZGSxRBeodpTsHjv6IaJ6RBRQhmw8Sgilc+RTwFi8nPXaYUnuFhjR3GG73VFnEy
         8xHw==
X-Gm-Message-State: APuU4Z/v44C35Xl0OHJZLXMrDan+YQMm06gvgJRi/ZbibdOm0ZmuebGG
	Hqmo35ZQ76rdQy92byWJgBePzaEv4LwFnw731Lb4Jeq7dNAEx8lbD/xJOylCNMlkB24=
X-Gm-Gg: AZFdTZcNPPwYd/WYFjB2zdN9fOgIEREaW69FPGz0WpRlW8LXSnwx8HzBGalVqPnWOaZ
	yvpUcnaGt7XyTaRTo6slZO7LoDm6JdP0fniKaCVzYnhjs4qDUxWoEymwjFNi1+6oiEaajN9gR9n
	qfYlxw/hh8czSKzrBFgQ9IrG24ahjo543A8ZhHfh72/jwUB39TUCiczCjzuJWcGbXEuf3/mPh+/
	1yf3wD9VUdrO7gXPJh8ucsKZYttk1UlU6YxvNICCftLKduHt/vcVlj9KHpvLudk82wZNIEBSKOA
	L3b6NlJs5yrQr88lC5DrLQCmjsOf1jlUeKseKUwOeUhNtqXMlcthQ0viAlKlCISVqKIXa+5iZvu
	RevsXTRp5l6lBCZRhpSPmpeiDQ6/K83ew7QaWNHPm+XnC8DjkcOJsjo4R215G50KEgRvGJcOA9p
	JOQ8BWAz3Kpt7bViB1cxvDLmolJc7HSfFAuEhW+2pTu/Ao6QkoE5pFZfsnhefdVsSX5564cGUma
	UFewf3EpP2ART7Ki3hRoEoWmsxWuR80bgsgsUA/2wofxF5it9ZhpH7k23tN7GXs7On+vFtDQl1j
	37bfKK5yaaqd0DxpJcTfBIHulmCMa0RGwAvIleolF+/sRvxY+jt6teey9O7KXKv4K2Ch7noMMXP
	koWZSywPlUvd+H1zbZ7etsuoSjnPwq7PQT0I=
X-Received: by 2002:a05:6820:230b:b0:71a:f1c6:181 with SMTP id 006d021491bc7-71b3920f4cfmr24047362eaf.5.1796100021799;
        Mon, 30 Nov 2026 20:40:21 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:7::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm24351932a34.23.2026.11.30.20.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:21 -0800 (PST)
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
Subject: [PATCH bpf-next v1 09/73] bpf: Give the helpers that call a callback an unwind label
Date: Tue,  1 Dec 2026 05:38:36 +0100
Message-ID: <1aa23dbc977dc34b2bdc9f114d9d67b38f47948e.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=15523; h=from:subject:message-id; bh=p4r7HI43OGgjV4/WGGVVTrxLKZGf2/LZZqffi17yAfU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb45BmELu3tWl60O3TS1Zmnqh4J3x07o66WLzu+cfr2Y1 jj3cUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgInc+8zwP9SXcdMVvVjRHXezeLhSi/ en7un/3bKH6ec07/1f9E5n/2VkWG0Q3taoUW38smvxpcOWN9Wnsztt1Y56/VPpRaHTYQ0tNgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the verifier rejects a callback of a helper when the callback
can unwind, because no helper has an unwind label.

Give the four helpers that call a callback an unwind label, and add them
to helper_has_cb_pad(). From here on the verifier accepts a callback of
theirs that unwinds when unwind_goto follows the call. Each helper calls
its callback with bpf_call_cb(). At its label it releases what it holds
while the callback runs, calls bpf_unwind_leave() and returns the R0 of
the callback:

- bpf_loop() holds nothing.
- bpf_for_each_map_elem() calls the map operation map_for_each_callback,
  which calls the callback. The three functions that implement the
  operation get the label. The one of the array holds nothing. Those of
  the hash and the rhash maps run the callback in an RCU section and
  leave it at the label.
- bpf_find_vma() runs the callback under the mmap lock and in an RCU
  section. At the label it leaves the RCU section, drops the lock and
  puts the mm of another task, as it does after a return.
- bpf_user_ringbuf_drain() runs the callback with the busy bit set and
  with a sample that it has peeked. At the label it consumes the sample
  and counts it, because the wakeup at the end is sent for samples that
  were consumed. Then it leaves the loop the way the error paths do,
  which clears the busy bit and sends the wakeup.

bpf_for_each_map_elem() itself needs a label only for a map that the
verifier does not know. When the verifier knows the map, it replaces the
call of the helper with a call of the operation, and the operation leaves
from its label to the unwind_goto after that call. Otherwise the helper
calls the operation, which calls the callback: two C frames. So the
helper calls the operation the way it would call a callback, with an
unwind label of its own, which the operation leaves to. The operation is
not a bpf_callback_t, so the helper uses __bpf_call_cb(), which takes the
type for the kCFI check of the call.

On a kernel without unwind labels (BPF_HAS_CB_PADS is 0) the helper keeps
the plain call through the pointer of the operation. The fallback of
__bpf_call_cb() calls through the type of a callback, and the kCFI check
would trap on that.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arraymap.c                         | 12 +++++--
 kernel/bpf/bpf_iter.c                         | 34 +++++++++++++++++--
 kernel/bpf/hashtab.c                          | 28 ++++++++++-----
 kernel/bpf/ringbuf.c                          | 24 +++++++++++--
 kernel/bpf/task_iter.c                        | 22 ++++++++++--
 kernel/bpf/verifier.c                         | 12 +++++--
 .../selftests/bpf/progs/verifier_unwind.c     |  1 +
 7 files changed, 112 insertions(+), 21 deletions(-)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index 508706d0c360..15e9a18b4ec6 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2016,2017 Facebook
  */
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/btf.h>
 #include <linux/err.h>
 #include <linux/slab.h>
@@ -800,7 +801,7 @@ static const struct bpf_iter_seq_info iter_seq_info = {
 	.seq_priv_size		= sizeof(struct bpf_iter_seq_array_map_info),
 };
 
-static long bpf_for_each_array_elem(struct bpf_map *map, bpf_callback_t callback_fn,
+static noinline notrace long bpf_for_each_array_elem(struct bpf_map *map, bpf_callback_t callback_fn,
 				    void *callback_ctx, u64 flags)
 {
 	u32 i, key, num_elems = 0;
@@ -823,15 +824,20 @@ static long bpf_for_each_array_elem(struct bpf_map *map, bpf_callback_t callback
 			val = array_map_elem_ptr(array, i);
 		num_elems++;
 		key = i;
-		ret = callback_fn((u64)(long)map, (u64)(long)&key,
-				  (u64)(long)val, (u64)(long)callback_ctx, 0);
+		bpf_call_cb(callback_fn, map, &key, val, callback_ctx, 0, ret, unwound);
 		/* return value: 0 - continue, 1 - stop and return */
 		if (ret)
 			break;
 	}
 
 	return num_elems;
+
+unwound:
+	/* The callback left with unwind_exit: nothing to drop here */
+	bpf_unwind_leave();
+	return ret;
 }
+NOKPROBE_SYMBOL(bpf_for_each_array_elem);
 
 static u64 array_map_mem_usage(const struct bpf_map *map)
 {
diff --git a/kernel/bpf/bpf_iter.c b/kernel/bpf/bpf_iter.c
index 2bb110e0867d..57e1800a5741 100644
--- a/kernel/bpf/bpf_iter.c
+++ b/kernel/bpf/bpf_iter.c
@@ -5,6 +5,7 @@
 #include <linux/anon_inodes.h>
 #include <linux/filter.h>
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/bpf_verifier.h>
 #include <linux/rcupdate_trace.h>
 
@@ -748,11 +749,32 @@ int bpf_iter_run_prog(struct bpf_prog *prog, void *ctx)
 	return ret == 0 ? 0 : -EAGAIN;
 }
 
-BPF_CALL_4(bpf_for_each_map_elem, struct bpf_map *, map, void *, callback_fn,
+/*
+ * A map_for_each_callback function has an unwind label of its own and leaves from it the way a
+ * callback does. So the helper calls it like a callback, with the kCFI check for its own type.
+ * When the verifier knows the map, the program calls the function directly.
+ */
+BPF_CB_PAD_TYPE(__bpf_for_each_op, typeof(*((struct bpf_map_ops *)0)->map_for_each_callback));
+
+BPF_CALL_x(4, noinline notrace, bpf_for_each_map_elem, struct bpf_map *, map, void *, callback_fn,
 	   void *, callback_ctx, u64, flags)
 {
+#if BPF_HAS_CB_PADS
+	u64 ret;
+
+	__bpf_call_cb(__bpf_for_each_op, map->ops->map_for_each_callback, map, callback_fn,
+		      callback_ctx, flags, 0, ret, unwound);
+	return ret;
+
+unwound:
+	bpf_unwind_leave();
+	return ret;
+#else
+	/* The fallback of __bpf_call_cb() calls through bpf_callback_t, and kCFI would trap */
 	return map->ops->map_for_each_callback(map, callback_fn, callback_ctx, flags);
+#endif
 }
+NOKPROBE_SYMBOL(bpf_for_each_map_elem);
 
 const struct bpf_func_proto bpf_for_each_map_elem_proto = {
 	.func		= bpf_for_each_map_elem,
@@ -764,7 +786,7 @@ const struct bpf_func_proto bpf_for_each_map_elem_proto = {
 	.arg4_type	= ARG_ANYTHING,
 };
 
-BPF_CALL_4(bpf_loop, u32, nr_loops, void *, callback_fn, void *, callback_ctx,
+BPF_CALL_x(4, noinline notrace, bpf_loop, u32, nr_loops, void *, callback_fn, void *, callback_ctx,
 	   u64, flags)
 {
 	bpf_callback_t callback = (bpf_callback_t)callback_fn;
@@ -781,14 +803,20 @@ BPF_CALL_4(bpf_loop, u32, nr_loops, void *, callback_fn, void *, callback_ctx,
 		return -E2BIG;
 
 	for (i = 0; i < nr_loops; i++) {
-		ret = callback((u64)i, (u64)(long)callback_ctx, 0, 0, 0);
+		bpf_call_cb(callback, i, callback_ctx, 0, 0, 0, ret, unwound);
 		/* return value: 0 - continue, 1 - stop and return */
 		if (ret)
 			return i + 1;
 	}
 
 	return i;
+
+unwound:
+	/* The callback left with unwind_exit: the loop is over, and so is the helper */
+	bpf_unwind_leave();
+	return ret;
 }
+NOKPROBE_SYMBOL(bpf_loop);
 
 const struct bpf_func_proto bpf_loop_proto = {
 	.func		= bpf_loop,
diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index b8491105430a..690f5ad80cc8 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2016 Facebook
  */
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/btf.h>
 #include <linux/jhash.h>
 #include <linux/filter.h>
@@ -2517,7 +2518,7 @@ static const struct bpf_iter_seq_info iter_seq_info = {
 	.seq_priv_size		= sizeof(struct bpf_iter_seq_hash_map_info),
 };
 
-static long bpf_for_each_hash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
+static noinline notrace long bpf_for_each_hash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
 				   void *callback_ctx, u64 flags)
 {
 	struct bpf_htab *htab = container_of(map, struct bpf_htab, map);
@@ -2556,8 +2557,7 @@ static long bpf_for_each_hash_elem(struct bpf_map *map, bpf_callback_t callback_
 				val = htab_elem_value(elem, map->key_size);
 			}
 			num_elems++;
-			ret = callback_fn((u64)(long)map, (u64)(long)key,
-					  (u64)(long)val, (u64)(long)callback_ctx, 0);
+			bpf_call_cb(callback_fn, map, key, val, callback_ctx, 0, ret, unwound);
 			/* return value: 0 - continue, 1 - stop and return */
 			if (ret) {
 				rcu_read_unlock();
@@ -2568,7 +2568,14 @@ static long bpf_for_each_hash_elem(struct bpf_map *map, bpf_callback_t callback_
 	}
 out:
 	return num_elems;
+
+unwound:
+	/* The callback left with unwind_exit, inside the RCU section of the bucket */
+	rcu_read_unlock();
+	bpf_unwind_leave();
+	return ret;
 }
+NOKPROBE_SYMBOL(bpf_for_each_hash_elem);
 
 static u64 htab_map_mem_usage(const struct bpf_map *map)
 {
@@ -3422,7 +3429,7 @@ static void rhtab_map_seq_show_elem(struct bpf_map *map, void *key, struct seq_f
 	seq_putc(m, '\n');
 }
 
-static long bpf_each_rhash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
+static noinline notrace long bpf_each_rhash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
 				void *callback_ctx, u64 flags)
 {
 	struct bpf_rhtab *rhtab = container_of(map, struct bpf_rhtab, map);
@@ -3446,10 +3453,8 @@ static long bpf_each_rhash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
 		if (IS_ERR(elem))
 			break;
 		num_elems++;
-		ret = callback_fn((u64)(long)map,
-				  (u64)(long)elem->data,
-				  (u64)(long)rhtab_elem_value(elem, map->key_size),
-				  (u64)(long)callback_ctx, 0);
+		bpf_call_cb(callback_fn, map, elem->data, rhtab_elem_value(elem, map->key_size),
+			    callback_ctx, 0, ret, unwound);
 		if (ret)
 			break;
 
@@ -3458,7 +3463,14 @@ static long bpf_each_rhash_elem(struct bpf_map *map, bpf_callback_t callback_fn,
 	rcu_read_unlock();
 
 	return num_elems;
+
+unwound:
+	/* The callback left with unwind_exit, under RCU */
+	rcu_read_unlock();
+	bpf_unwind_leave();
+	return ret;
 }
+NOKPROBE_SYMBOL(bpf_each_rhash_elem);
 
 static u64 rhtab_map_mem_usage(const struct bpf_map *map)
 {
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 447863ece26a..4aa7c78a6b6e 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/btf.h>
 #include <linux/err.h>
 #include <linux/irq_work.h>
@@ -814,13 +815,14 @@ static void __bpf_user_ringbuf_sample_release(struct bpf_ringbuf *rb, size_t siz
 	smp_store_release(&rb->consumer_pos, consumer_pos + rounded_size);
 }
 
-BPF_CALL_4(bpf_user_ringbuf_drain, struct bpf_map *, map,
+BPF_CALL_x(4, noinline notrace, bpf_user_ringbuf_drain, struct bpf_map *, map,
 	   void *, callback_fn, void *, callback_ctx, u64, flags)
 {
 	struct bpf_ringbuf *rb;
 	long samples, discarded_samples = 0, ret = 0;
 	bpf_callback_t callback = (bpf_callback_t)callback_fn;
 	u64 wakeup_flags = BPF_RB_NO_WAKEUP | BPF_RB_FORCE_WAKEUP;
+	bool unwound = false;
 	int busy = 0;
 
 	if (unlikely(flags & ~wakeup_flags))
@@ -852,8 +854,23 @@ BPF_CALL_4(bpf_user_ringbuf_drain, struct bpf_map *, map,
 		}
 
 		bpf_dynptr_init(&dynptr, sample, BPF_DYNPTR_TYPE_LOCAL, 0, size);
-		ret = callback((uintptr_t)&dynptr, (uintptr_t)callback_ctx, 0, 0, 0);
+		bpf_call_cb(callback, &dynptr, callback_ctx, 0, 0, 0, ret, unwound_at);
+		if (0) {
+unwound_at:
+			/*
+			 * The callback left with unwind_exit. The sample is
+			 * consumed and counted like after a return, so that
+			 * the wakeup below is sent for it, and the helper
+			 * leaves through the door below, as the error paths
+			 * do, with the r0 of the callback.
+			 */
+			unwound = true;
+		}
 		__bpf_user_ringbuf_sample_release(rb, size, flags);
+		if (unwound) {
+			samples++;
+			goto schedule_work_return;
+		}
 	}
 	ret = samples - discarded_samples;
 
@@ -867,8 +884,11 @@ BPF_CALL_4(bpf_user_ringbuf_drain, struct bpf_map *, map,
 		irq_work_queue(&rb->work);
 	else if (!(flags & BPF_RB_NO_WAKEUP) && samples > 0)
 		irq_work_queue(&rb->work);
+	if (unwound)
+		bpf_unwind_leave();
 	return ret;
 }
+NOKPROBE_SYMBOL(bpf_user_ringbuf_drain);
 
 const struct bpf_func_proto bpf_user_ringbuf_drain_proto = {
 	.func		= bpf_user_ringbuf_drain,
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..3480f6d9f648 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -6,6 +6,7 @@
 #include <linux/pid_namespace.h>
 #include <linux/fs.h>
 #include <linux/filter.h>
+#include <linux/bpf_unwind.h>
 #include <linux/bpf_mem_alloc.h>
 #include <linux/btf_ids.h>
 #include <linux/mm_types.h>
@@ -754,7 +755,7 @@ static struct bpf_iter_reg task_vma_reg_info = {
 	.show_fdinfo		= bpf_iter_task_show_fdinfo,
 };
 
-BPF_CALL_5(bpf_find_vma, struct task_struct *, task, u64, start,
+BPF_CALL_x(5, noinline notrace, bpf_find_vma, struct task_struct *, task, u64, start,
 	   bpf_callback_t, callback_fn, void *, callback_ctx, u64, flags)
 {
 	struct mmap_unlock_irq_work *work;
@@ -762,6 +763,7 @@ BPF_CALL_5(bpf_find_vma, struct task_struct *, task, u64, start,
 	bool __maybe_unused mmput_needed = false;
 	struct mm_struct *mm;
 	int ret = -ENOENT;
+	u64 r0;
 
 	if (flags)
 		return -EINVAL;
@@ -815,8 +817,7 @@ BPF_CALL_5(bpf_find_vma, struct task_struct *, task, u64, start,
 		 * verifier checks it as an RCU read-side critical section.
 		 */
 		rcu_read_lock();
-		callback_fn((u64)(long)task, (u64)(long)vma,
-			    (u64)(long)callback_ctx, 0, 0);
+		bpf_call_cb(callback_fn, task, vma, callback_ctx, 0, 0, r0, unwound);
 		rcu_read_unlock();
 		ret = 0;
 	}
@@ -827,7 +828,22 @@ BPF_CALL_5(bpf_find_vma, struct task_struct *, task, u64, start,
 		mmput_async(mm);
 #endif
 	return ret;
+
+unwound:
+	/*
+	 * The callback left with unwind_exit, under the mmap lock and in the
+	 * RCU section. The way out is the same as after a return.
+	 */
+	rcu_read_unlock();
+	bpf_mmap_unlock_mm(work, mm);
+#ifdef CONFIG_MMU
+	if (mmput_needed)
+		mmput_async(mm);
+#endif
+	bpf_unwind_leave();
+	return r0;
 }
+NOKPROBE_SYMBOL(bpf_find_vma);
 
 const struct bpf_func_proto bpf_find_vma_proto = {
 	.func		= bpf_find_vma,
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 4b65f537668c..ca8e6fad617d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11453,10 +11453,18 @@ static void leave_callback(struct bpf_func_state *caller)
 		leave_loops(caller, caller->loop_stack_cnt - 1);
 }
 
-/* The helper calls its callback with a pad, see bpf_call_cb(). None yet. */
+/* The helper has an unwind label for its callback (a "pad" in identifiers), see bpf_call_cb() */
 static bool helper_has_cb_pad(enum bpf_func_id func_id)
 {
-	return false;
+	switch (func_id) {
+	case BPF_FUNC_loop:
+	case BPF_FUNC_for_each_map_elem:
+	case BPF_FUNC_find_vma:
+	case BPF_FUNC_user_ringbuf_drain:
+		return true;
+	default:
+		return false;
+	}
 }
 
 /* The kfunc calls its callback with a pad. None yet. */
diff --git a/tools/testing/selftests/bpf/progs/verifier_unwind.c b/tools/testing/selftests/bpf/progs/verifier_unwind.c
index 6fd8e56485ed..668e1d1b94b4 100644
--- a/tools/testing/selftests/bpf/progs/verifier_unwind.c
+++ b/tools/testing/selftests/bpf/progs/verifier_unwind.c
@@ -924,6 +924,7 @@ static unsigned long cb_unwinds(void)
 	);
 }
 
+/* bpf_loop() has a pad for it, so what's missing is the one after the call */
 SEC("tc")
 __description("unwind: callback unwinds")
 __arch_x86_64
-- 
2.53.1-Meta


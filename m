Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385312;
	b=jx/KbS//rNgonbtt1N+2aRphYtIMpl1Xk4woTCCOjm5BQ02g+nv9nkimRXBbZx4SRlf0
	 6EGNZilaLux+/Vj8Eg+Lcd4ch+5Fxa82JkoWHhw/fQpTrUCjuh4zCaR5krUoMh/aYgLAF
	 U3mmZJ1A+/nebvT0XCxFTXLidJutiLM3zAA2hGYt9R2M1H6gBEOi+PViBMldA7Ko7CBRu
	 +lXHhMmbR77sBGUuSNTuTO2DLC4D86Ap5ErT8TIV5icdKUC03wPy/Fq0ykw5ptrO883ry
	 27GdgYewHHUOnRNjX7VFpF5kxDueJp7iWPldo1NIo8sZhUQF5qXADyQKCXsqg+K/pCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=e0NOUT/f2Ddsgu3GQIqpRBT1GiDJQU0SvviBUs7ob10=;
	b=nGRUKyS6Z+sUkbJlRPnzJUX3dBF/7Wnkl90y6vZ/dfh7+Xgq3sVBL+hwoNGszUz3KjFF
	 PFwNiMFHGokdDa342hPCPYUWekSDqhpGsaf3TbT+oJxE7wFFFAlqiQ8y1c9U89suSDSFW
	 DwgiQIoRUjDvFRIysx//vClj7gazyVQtYGvZXn1gueHYkISWh6M05/ooaAsvRR1JV7X+r
	 MBmI+9tyeJh8bRf/eLeREu5UleKkT2C5sH1ZxXkYofEFOZsg2gF1/N9xtOVaeRHUzLBlu
	 +OJpYeDF6eibrNU12WbLIL/FbifibF9kd4jPhE9bfuMUTRkP3Wbz/K9FpVmXqSjeguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365B2606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94cb337e59fso132118785a.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:41:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385311; x=1797990111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0NOUT/f2Ddsgu3GQIqpRBT1GiDJQU0SvviBUs7ob10=;
        b=mLvwMuOJbt6lQeLueF5Urmc9mloDPHQOEumKibQf/kfR+PCig1RmjufvWyUwf0fubZ
         Dq5c8ysOd07iZksp3u4idCElPHG28j3j0f2QB/64HiRKozByl3HTeLKzY15C/fi2iDpp
         nAvn6Be+8n+zoXA8QKHap534kJ/ILFiwTwrClqLtTp+7bMO3ZB2brVHwzU+InLLo4xC3
         MnIM1LqHxEuEZmZnSTSY0Xrixy/tFvwTkK3dzddpESiUlFp7QY2B34rVsdWc+AenxMrZ
         9BciKH2Sa7vAjr7Kc/KW4e99QuAJPjoJWKSkfPruU9G/fBT/DmUeO+YyLS1U93MZ07qY
         0gzw==
X-Forwarded-Encrypted: i=1; AL+hErHiqAKIuIhO7gEiWRYcxDVZ0hb5DdkMEBOhJF5BAbRDtlw39ogexTfB8mRin8gdHjSmqvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnGvthtRfAR7I2D2yDowgOqotIWMmSmQ/3TPw4J2xa5ZzA7HlQ
	JZRQzVtfNnn8SXdG76LxZghylrbPP0KOXtjEhgTNjOX2qwJp/W2C8LJ0
X-Gm-Gg: AZFdTZev8WxRCmP+6jVWXWpNdVQAhYTJSXPafwD0QXXf5bpJ56WGgp4+xe1knj0lqYk
	kjSoiEilWVPR7JM3TXgGNlXgmftu/G/4gAQYAjtvEAe5UfyNzEDJkxkjLMuraEDrJgN1t4QFrVC
	SVL3dbsolgFsOa6+Ss2H0ghL6kZ2qUXe6fcIwxBQrrbuA4ArlUV+JSN1FBxOqMJLpOyNd7qiq/T
	JzeFRRiwQIpDTlS3JatWTMSiW6hANmFrk+yw40qjogWlOijBcvrbvBCBe6wDxz85j7X/5HrZJaI
	KwgkIec629TAswkbw34yp7YrCqh4L9KzJtn8L3QAOGmAB2V+jDSEOJ/MZ+UP1lwjUVJ43hNBoL5
	VFmHiMYY3wohMvCKvpmp80VQ1+AwuLykQriXS0bSUbvIJE1Ez1+DTzLJ4MgKs3yjUDyoM4hFQPp
	EI1Voga7p4DEck5pfueiV7Qk9n21hfNBTc8VEMA01vpvgldt5Jsz9quPr7OAVYPjh3IclyVnHL1
	cjMPnu1HnvlcxWzxUzU/aHTNz/t3+JcQu+XCq7uUqpJvymirmI9hoMiw7Wkbh3RvR/kmGFs6UDP
	MHMf+9AjvCAiceS6T5oay/uQX7/eJkL77fMzFcObgH2pBcNdkzhrR35YVb9uVzmWCI1KScDyZC2
	GiQH+h7rnbaWEUiUx+tfwIG87Aih14BazniU4NVzHtWsfmwY8FftzskWcUHfYpvnE/TsYePYfnQ
	==
X-Received: by 2002:a05:620a:7082:b0:94a:68ac:6232 with SMTP id af79cd13be357-94d7bce0343mr98426985a.1.1797385311184;
        Tue, 15 Dec 2026 17:41:51 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26d6c1sm75230185a.38.2026.12.15.17.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:50 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:09 -0500
Subject: [PATCH bpf-next v4 2/5] libbpf: ringbuf: Prevent missed wakeups
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-2-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6840; i=tamird@kernel.org;
 h=from:subject:message-id; bh=Sl4gl0oX8UiEzapaj0OIELW6TeWEX3bL9ZsN+8yubb0=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/w7Z2nzK3Cs/mJ8+cuxaaYCEVp9jb7/V8+bvPnLy
 mu7VDZt7pjIwiDGxWAppsiSKHpob3rq7T2yme+Ow8xhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6BjrGDFycAjDVP2MZGTbzsKhy/XFi3t1h0H2YaQ57pLTwoydbQlUtGR2cdnPpRTMyfDG6Iml
 085iY+YyeXYu6fqyMbzQuFFsuefao7vfdn+zteAA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

The ring buffer consumer lacked portable ordering between publishing
its position and checking the producer's. Both sides could therefore
miss each other's updates: the consumer could wait despite a queued
record while the producer skipped its wakeup notification.

Use compiler atomics and __atomic_thread_fence(__ATOMIC_SEQ_CST) to
order the shared-memory accesses. The generic tools barrier fallback
can be a compiler barrier and cannot supply portable StoreLoad ordering.

On arm64, the old tools helpers used STLR/LDAR, which ordered a release
store before a subsequent acquire load. Compiler acquire loads can use
LDAPR on RCpc targets without providing that extra ordering. The full
fence makes the handshake independent of the selected acquire
instruction.

Fence after publishing progress and before checking for more records.
Also fence before bounded and callback-error returns, so a later
invocation completes the handshake. Retry a busy record once after the
fence; its producer could otherwise commit it and skip notification
based on the old consumer position.

Document that bounded consumers and callbacks that terminate consumption
must drain before waiting again.

Fixes: bf99c936f947 ("libbpf: Add BPF ring buffer support")
Reported-by: Andrew Werner <awerner32@gmail.com>
Link: https://github.com/aya-rs/aya/commit/e2cf734490bc188bcedb1eac92d23d81123e42cd
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260614015716.945AF1F000E9@smtp.kernel.org/
Reviewed-by: Eduard Zingerman <eddyz87@gmail.com>
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/lib/bpf/libbpf.h  | 23 +++++++++++++++++++++++
 tools/lib/bpf/ringbuf.c | 36 +++++++++++++++++++++++-------------
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..f629011776d8 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1543,6 +1543,11 @@ struct ring;
 struct user_ring_buffer;
 
 /* Callback-based consumption is unsupported for BPF_F_RB_OVERWRITE maps. */
+/*
+ * A negative return stops consumption; non-negative values continue. Stopping
+ * can leave records queued without a new readiness notification. Before
+ * waiting for readiness again, consume until no records remain.
+ */
 typedef int (*ring_buffer_sample_fn)(void *ctx, void *data, size_t size);
 
 struct ring_buffer_opts {
@@ -1559,6 +1564,20 @@ LIBBPF_API int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 				ring_buffer_sample_fn sample_cb, void *ctx);
 LIBBPF_API int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms);
 LIBBPF_API int ring_buffer__consume(struct ring_buffer *rb);
+
+/**
+ * @brief **ring_buffer__consume_n()** consumes up to a requested number of
+ * records from a ring buffer manager without event polling.
+ *
+ * @param rb A ring buffer manager object.
+ * @param n Maximum number of records to consume.
+ * @return The number of records consumed, or a negative error code on failure.
+ *
+ * Reaching the requested bound does not establish that every ring is empty.
+ * Records can remain queued without a new readiness notification. Before
+ * calling ring_buffer__poll() or waiting on ring_buffer__epoll_fd(), call
+ * ring_buffer__consume() until it returns 0.
+ */
 LIBBPF_API int ring_buffer__consume_n(struct ring_buffer *rb, size_t n);
 LIBBPF_API int ring_buffer__epoll_fd(const struct ring_buffer *rb);
 
@@ -1641,6 +1660,10 @@ LIBBPF_API int ring__consume(struct ring *r);
  * @param r A ringbuffer object.
  * @param n Maximum number of records to consume.
  * @return The number of records consumed, or a negative error code on failure.
+ *
+ * Reaching the requested bound does not establish that the ring is empty.
+ * Records can remain queued without a new readiness notification. Before
+ * waiting on ring__map_fd(), call ring__consume() until it returns 0.
  */
 LIBBPF_API int ring__consume_n(struct ring *r, size_t n);
 
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 78fcb3df243f..4b4e73b50c30 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -270,17 +270,17 @@ static int64_t ringbuf_process_ring(struct ring *r, size_t n)
 	if (n == 0)
 		return 0;
 
-	cons_pos = smp_load_acquire(r->consumer_pos);
-	do {
+	cons_pos = __atomic_load_n(r->consumer_pos, __ATOMIC_ACQUIRE);
+	for (;;) {
 		got_new_data = false;
-		prod_pos = smp_load_acquire(r->producer_pos);
+		prod_pos = __atomic_load_n(r->producer_pos, __ATOMIC_ACQUIRE);
 		while (prod_pos - cons_pos > 0) {
 			len_ptr = r->data + (cons_pos & r->mask);
-			len = smp_load_acquire(len_ptr);
+			len = __atomic_load_n(len_ptr, __ATOMIC_ACQUIRE);
 
-			/* sample not committed yet, bail out for now */
+			/* Retry a busy record once after publishing prior records. */
 			if (len & BPF_RINGBUF_BUSY_BIT)
-				goto done;
+				break;
 
 			got_new_data = true;
 			cons_pos += roundup_len(len);
@@ -290,20 +290,30 @@ static int64_t ringbuf_process_ring(struct ring *r, size_t n)
 				err = r->sample_cb(r->ctx, sample, len);
 				if (err < 0) {
 					/* update consumer pos and bail out */
-					smp_store_release(r->consumer_pos,
-							  cons_pos);
+					__atomic_store_n(r->consumer_pos, cons_pos,
+							 __ATOMIC_RELEASE);
+					__atomic_thread_fence(__ATOMIC_SEQ_CST);
 					return err;
 				}
 				cnt++;
 			}
 
-			smp_store_release(r->consumer_pos, cons_pos);
+			__atomic_store_n(r->consumer_pos, cons_pos, __ATOMIC_RELEASE);
 
 			if (cnt >= n)
 				goto done;
 		}
-	} while (got_new_data);
+		if (!got_new_data)
+			return cnt;
+
+		/*
+		 * Order the published consumer position before the next
+		 * producer-position load, whether below or in a later invocation.
+		 */
+		__atomic_thread_fence(__ATOMIC_SEQ_CST);
+	}
 done:
+	__atomic_thread_fence(__ATOMIC_SEQ_CST);
 	return cnt;
 }
 
@@ -412,8 +422,8 @@ struct ring *ring_buffer__ring(struct ring_buffer *rb, unsigned int idx)
 
 unsigned long ring__consumer_pos(const struct ring *r)
 {
-	/* Synchronizes with smp_store_release() in ringbuf_process_ring(). */
-	return smp_load_acquire(r->consumer_pos);
+	/* Synchronizes with the release store in ringbuf_process_ring(). */
+	return __atomic_load_n(r->consumer_pos, __ATOMIC_ACQUIRE);
 }
 
 unsigned long ring__producer_pos(const struct ring *r)
@@ -421,7 +431,7 @@ unsigned long ring__producer_pos(const struct ring *r)
 	/* Synchronizes with smp_store_release() in __bpf_ringbuf_reserve() in
 	 * the kernel.
 	 */
-	return smp_load_acquire(r->producer_pos);
+	return __atomic_load_n(r->producer_pos, __ATOMIC_ACQUIRE);
 }
 
 size_t ring__avail_data_size(const struct ring *r)

-- 
2.56.1


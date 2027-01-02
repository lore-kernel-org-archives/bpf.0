Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871103;
	b=EfF8H3TKxCZR8+R4fZ/w7W72kvY+43Sldmj54hDWWnCOlPG0X6t8/JeF7ABx/UZ0guit
	 Sdv+PcKHiBihsSg0raIQtD3/aRISGQaudgz8ZPMmWU/ISz93lWvullcfC3g32uIUg9+3L
	 5/Ose3ydzMwlTaGvfgg6MObLTO5VskpiJCr6QgC6t8jV1jT8F/8HLyo13PGP+eBRZVMoR
	 14lGBcuv2DC+G7WfszTChHedv8qkUumbs8egwiTaL+zKsUiesvJqyQ/dg4VRm8M63d5JU
	 WmKXGu/ZJo7LVMGwXbbhfSYCPUS+WK0ive3qhQXxJwZH9Q+WirTNUmXJzn5QqCgryBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RU2y0lMPMNWRGiR69G9vQlQP7Riwrlp4RHD7ni39Hk8=;
	b=bT/EoqL6a9lRdWYG5A4L7WsRfQ/CdCSG4+hgvP1GdG9/wKLTFYYk4S7qjagXJdv0glSS
	 x60efL4B7VKV6SUxG6PRPJaaHHqBu688pN3RpJm1GNskYSFv38b/gWClq73KksrIZDGxN
	 Dyavbx0ei7nciVi3dL8yyS9Oody4HSZlz4ev2gaxwR38ewZzvvnOz5btwG7eVp6DhccMn
	 qyWeWISm7k3xPHPEPBdyY1EScbwX1STlt+ReyuJTfWxygY18XuOrY1S8QOQ/0Tlg7F1YG
	 JZ5PJyLf1VwYFLEeY0F3ODtLJ/rHGpimtUMc/F8S/5JONb8H0oAbH0eu2BLNxAh6/5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOXJGNxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39725606A693;
	Sat,  2 Jan 2027 06:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOXJGNxJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871102;
	b=IojF8HiQDZ6sYpOv0IdYfcgssqaVoQz4M+87eeVnyg93760raEOzH4tDMkusCaZITSb7
	 Ne8Uw5kawRi/fmzd0+RA/u+KKKWod+P9r9BgK3e6osKbHHaiUoMg3WMOThdgvWYw/aiCw
	 8ATaXDXRzyw7bP4FwxTEYSN/TKf86VCBbxlOGVOAYwStSdp/iYKOK/X79Ned/AxFqZkAy
	 IhVfIZanVyOGG7FWCCVzKMfjwZR4WAD7tG8NJjDFUOiuHB4lSITZeAyCcHZlrmHGveJKA
	 MtiQdDrY4YDB6UUFy5EU0jh3JAtzU34kIzTWSVuGGhjKdVUx+z9Nb2Q2o51xq9xlqxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=RU2y0lMPMNWRGiR69G9vQlQP7Riwrlp4RHD7ni39Hk8=;
	b=X5TMShtpgrf6/CmpDp95V27mKZKKSiXXLUSO/1IWsKoGa9eJnFmxZSVmCLWOe7e9E7gY
	 5VqF7Q8s/5aNTtWkXjmte3Eij9KObQL6P8xrMTMjCZmq/ve0Owgzv7YvCPDjXTIP3L/zo
	 0f+78F1jO43gSyzIa87j98Bj9J/eatWSpLG3anIqhF9as87wVVu6p1SZP8nqte1XhlUio
	 RC013Fev3ZpPetOehGyfN7v+SVHizJfTGuzVkMDSaaqB5RHoVQebagbSvdmk0nofkzNKG
	 RCPioLpyFCGcOC8N8ZfqTjhVffe3+cvza6TWxr0ydH71Ww0po1fazsbFwYkFkVOABFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AB241F000C4;
	Sat,  2 Jan 2027 06:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871102;
	bh=RU2y0lMPMNWRGiR69G9vQlQP7Riwrlp4RHD7ni39Hk8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NOXJGNxJOWFILpaB6Qc0psTvQtJLWZeg9oOIM6BmqE3lMnWnAa7oXNyEXQHosekac
	 2HYYd9uPN6mesiI31sGXNIEKfIcuavYSLpMQgTfXcGFHBYQZcjwepQPxqyAf0oOr9x
	 /VcmYiAIlRbGbgWJNOuMga7XNXeZrNmQZWTDQ+frQ+A63KAsrKtZV90ka7vYOYWGCP
	 GgXPo40PlmIN2FGljASChtOP2TFao5XXsFN2cr4hBzItojZtu4n+SipJqXsgRBuUBh
	 qw7iwO7VlTQNJzz3tqpEYEagCSCl19nMKj8ifYwpRxWp7unRhisra9RIP5C3bSBRUy
	 moSR7riFxQ5vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7F8559499;
	Sat,  2 Jan 2027 06:25:01 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:25:02 -0600
Subject: [PATCH RFC bpf-next] bpf: ringbuf: advance pending_pos lazily in
 __bpf_ringbuf_reserve()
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
Message-Id: <20270102-bpf-ringbuf-lazy-pending-v1-1-610c058c12d7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAD2YOGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwMj3aSCNN2izLz0pNI03ZzEqkrdgtS8FCBf19zUzDw5zcLEJC3RQAm
 ovaAoNS2zAmx0tFKQmzNIDKQ5L7WiRCm2thYA8jUSgXsAAAA=
To: andrii@kernel.org, ast@kernel.org, daniel@iogearbox.net
Cc: bpf@vger.kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, 
 yonghong.song@linux.dev, linux-kernel@vger.kernel.org, song@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871101; l=5941;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=WbfEg84VK7RDuKvJshUs9GPhZP9E3j/wuW+CdLuxQyA=;
 b=V3WVhGqDoVtCgE3/GtEkqSeFwnse7oBwooF+Tpwm7QSounmWgClsOi7u6imLqc/jcgxjkWEyI
 Fpx+kxOdZGzBCuFE+7m3uO/sapMVCMTE3Dicd6GLbk9d7x2ZIt1flav
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 8bit

From: Fedor Truntsev <ftruncev@gmail.com>

To defend against forged userspace consumer_pos values overwriting
uncommitted BUSY records (CVE-2024-41009), __bpf_ringbuf_reserve()
currently walks every record between pending_pos and producer_pos inside
the IRQ-disabled global rb->spinlock on every single reservation:

1. In multi-producer workloads, pending_pos points to a record committed
   recently by another CPU, causing a remote cacheline miss on hdr->len
   while holding rb->spinlock with IRQs disabled.
2. If one producer stalls between reserve and submit while other CPUs
   fill the ring buffer, pending_pos freezes behind it; once that
   producer commits, the next reserver must scan up to ringbuf_size / 16
   headers inside the IRQ-disabled spinlock (O(N) latency cliff).
3. Full non-overwrite ring buffers scan pending_pos before rejecting on
   new_prod_pos - cons_pos > rb->mask.

Tighten the record length check to len > rb->mask (since len == mask + 1
can never satisfy new_prod_pos - pos <= rb->mask), fast-reject full
non-overwrite ring buffers on consumer_pos first, and advance
pending_pos lazily only when unlikely(new_prod_pos - pend_pos >
rb->mask).

Invariants preserved:
- CVE-2024-41009 safety: no reservation succeeds while
  new_prod_pos - pend_pos > rb->mask, so a forged consumer_pos can never
  overwrite any uncommitted BUSY record.
- Header validity: since len <= rb->mask, (prod_pos - pend_pos) + len >
  rb->mask strictly implies pend_pos < prod_pos, so pend_pos always
  points to an initialized, unoverwritten record header and the loop
  terminates no later than pend_pos == prod_pos.
- Overwrite mode: the existing overwrite_pos loop is kept intact because
  a failed large reservation can advance pending_pos past overwrite_pos
  before a subsequent smaller reservation succeeds.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
Sending as RFC during the merge window; will resend non-RFC once
bpf-next reopens after v7.5-rc1.
---
 kernel/bpf/ringbuf.c | 68 ++++++++++++++++++++++------------------------------
 1 file changed, 29 insertions(+), 39 deletions(-)

diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index f3c16a464..eed86584e 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -429,32 +429,6 @@ bpf_ringbuf_restore_from_rec(struct bpf_ringbuf_hdr *hdr)
 	return (void*)((addr & PAGE_MASK) - off);
 }
 
-static bool bpf_ringbuf_has_space(const struct bpf_ringbuf *rb,
-				  unsigned long new_prod_pos,
-				  unsigned long cons_pos,
-				  unsigned long pend_pos)
-{
-	/*
-	 * No space if oldest not yet committed record until the newest
-	 * record span more than (ringbuf_size - 1).
-	 */
-	if (new_prod_pos - pend_pos > rb->mask)
-		return false;
-
-	/* Ok, we have space in overwrite mode */
-	if (unlikely(rb->overwrite_mode))
-		return true;
-
-	/*
-	 * No space if producer position advances more than (ringbuf_size - 1)
-	 * ahead of consumer position when not in overwrite mode.
-	 */
-	if (new_prod_pos - cons_pos > rb->mask)
-		return false;
-
-	return true;
-}
-
 static u32 bpf_ringbuf_round_up_hdr_len(u32 hdr_len)
 {
 	hdr_len &= ~BPF_RINGBUF_DISCARD_BIT;
@@ -471,7 +445,7 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbuf *rb, u64 size)
 		return NULL;
 
 	len = round_up(size + BPF_RINGBUF_HDR_SZ, 8);
-	if (len > ringbuf_total_data_sz(rb))
+	if (len > rb->mask)
 		return NULL;
 
 	cons_pos = smp_load_acquire(&rb->consumer_pos);
@@ -479,24 +453,40 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbuf *rb, u64 size)
 	if (raw_res_spin_lock_irqsave(&rb->spinlock, flags))
 		return NULL;
 
-	pend_pos = rb->pending_pos;
 	prod_pos = rb->producer_pos;
 	new_prod_pos = prod_pos + len;
 
-	while (prod_pos - pend_pos > 0) {
-		hdr = (void *)rb->data + (pend_pos & rb->mask);
-		hdr_len = READ_ONCE(hdr->len);
-		if (hdr_len & BPF_RINGBUF_BUSY_BIT)
-			break;
-		pend_pos += bpf_ringbuf_round_up_hdr_len(hdr_len);
-	}
-	rb->pending_pos = pend_pos;
-
-	if (!bpf_ringbuf_has_space(rb, new_prod_pos, cons_pos, pend_pos)) {
+	/*
+	 * No space if producer position advances more than (ringbuf_size - 1)
+	 * ahead of consumer position when not in overwrite mode.
+	 */
+	if (!rb->overwrite_mode && new_prod_pos - cons_pos > rb->mask) {
 		raw_res_spin_unlock_irqrestore(&rb->spinlock, flags);
 		return NULL;
 	}
 
+	/*
+	 * Lazily advance pending_pos only when the new reservation would wrap
+	 * past the oldest potentially uncommitted record. Because len <= rb->mask,
+	 * new_prod_pos - pend_pos > rb->mask implies pend_pos < prod_pos, so
+	 * pend_pos always addresses an existing record header.
+	 */
+	pend_pos = rb->pending_pos;
+	if (unlikely(new_prod_pos - pend_pos > rb->mask)) {
+		do {
+			hdr = (void *)rb->data + (pend_pos & rb->mask);
+			hdr_len = READ_ONCE(hdr->len);
+			if (hdr_len & BPF_RINGBUF_BUSY_BIT) {
+				rb->pending_pos = pend_pos;
+				raw_res_spin_unlock_irqrestore(&rb->spinlock,
+							       flags);
+				return NULL;
+			}
+			pend_pos += bpf_ringbuf_round_up_hdr_len(hdr_len);
+		} while (new_prod_pos - pend_pos > rb->mask);
+		rb->pending_pos = pend_pos;
+	}
+
 	/*
 	 * In overwrite mode, advance overwrite_pos when the ring buffer is full.
 	 * The key points are to stay on record boundaries and consume enough records
@@ -508,7 +498,7 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbuf *rb, u64 size)
 			hdr = (void *)rb->data + (over_pos & rb->mask);
 			hdr_len = READ_ONCE(hdr->len);
 			/*
-			 * The bpf_ringbuf_has_space() check above ensures we won’t
+			 * The pending_pos check above ensures we won't
 			 * step over a record currently being worked on by another
 			 * producer.
 			 */

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-bpf-ringbuf-lazy-pending-7567cf844fa0

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>



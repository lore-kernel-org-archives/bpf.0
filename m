Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349945;
	b=hsYhpsESlBFwfpXSoks+onA1Uw6FhFFJiYot09uo/dAaqYcLqQsak6Ji2PqbaQssZ/gS
	 FMC6gK0dnfluyBtAkbgTzzborSAq0Umzn0j2cztkUrtyilptGZ2QDQLFXQWPVYtSWjIEG
	 Dw4m6RUr8QX6J4Z2ND4Ls8mtyUjEdXhkxQp3Ky/c53/Smw/SoNJyBJFT735GaeE9FrSQn
	 GoO/4NqI6auBXw6330lzfMIqrMwztllxA+iX8PEhN3gs1HUnD4oY9hl2+1UANIXVFR81c
	 4XhmopqB0U2C+8j7SmWJ0/oYKp/EOolsAhdYGnBSJL13kBZ1yUGJ3BUa5xpVCDyRxqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
	b=w/fKrnCiW0/eiIOkl+/n1ROkzfEu+JjtiYpd5z0bxGPbC6lgn/aQx4UZWxFP88Xz7fF2
	 m+BwpYRBubY+lT+F1zllSuWgnw7MszbBa6lyHWA+CBII5TVwU0+7cW6odWwe4ye9ylqr0
	 HURJpBwXZXRQ1CiZ41YQ2XUNKTsiwmNEoG+fHvR88jqvp3JCQcU4J+sHrougqvoPrQiAr
	 sAuBlA/ebU2tK9kOx/SkjeRa507CG5yTiA+Q0p+boUpkPSZlF7AEPgH+lWnDcBrrKp9eg
	 VG7Yo71m3WzH2xHTnPLsMaL3KW990CrwxN6VfN51uoQwCWfyL6ngvJ02YDbrIHsFhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5kSfi8r;
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CC3606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5kSfi8r
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-9369a6afaf8so57671685a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349944; x=1797954744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
        b=v5kSfi8rMQVqYEJrvFoFMhIRv4Bx3YEuVTExdIVGEDcH8AQ0cOo3qdKgRJdofA4SWL
         Xy/sxyRQN/J5cN2nDNIqpP9DktBxCZ16y790NDY1bsJt2hJYPehUttUgtQq8FnuJhteX
         tCGl5ZuXMbW31Bns/NYMfzxEoE2jz1/pfI+g9eF3UnLYU7oL0sGflSP6+uUFm2yGlQby
         bUH3Vp+AcI8/+zipJkimLKtjy0wWcN2pU1X3ScLUtmQ7FLkU3RMnxaY6/D3N6oBUdYlH
         TfP1AZoS2lgywG/he3c32e4CuAJd0XcFa67gWOp6K+8MIfamhh+nQqJ1/kLUdJDGDUKf
         caIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349944; x=1797954744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
        b=EIl/LKoCWwBkPhQkF01Cz+11YmAo5arP/u2pVaKuHVcb2WzkAX2ElR8+eghYjnPzDP
         HAUjfbLnbBx19BTp+sP4UT/SDoJ5OYkxO/aBHPF3GpSRjo8mYCdKclaaVKV2EKyHpA56
         3FphBZAyYEPpbK7FKN+LjQp1ueB1b6nYQMk1iooOs4uB1NZWgZUuocP/eAML8JMFKixN
         APC41auQtBR2SXBzIMQFTKRHaqlirQyUlYxxDXQhPO1dusvcR2t4wGrzfIkbpbgrhYYu
         ExfiDcaUfzPP2io3fRXi3uUtXQxGxo1lHRqrhrfKPTY54SCPoKwbY0Y0zQj/47BtXEqt
         g1oA==
X-Gm-Message-State: AB4q+uH5Jqv235LYtK2kTtCvF0mR6A552zfbPCrC0JUuTPAqMrUViFpU
	SYDFKNjhavkhyvGVYZI1KydSMPF1yB3AeAbXrLPe+4jGG4WWvJUpnYQetVyVdze3wvQ=
X-Gm-Gg: AZFdTZd1fqGn7b3l74AZdgLV8OPM2LxCwpoomzL/0Jw+zMrZrAt9/8cL3DOLgW8wqKr
	HRuj8fsCAVZqvuiwdqd7vJCb7R9XVoh4N+NPpJ3G21zXP0kHSdT0d5ewYv/eL7gvciNJjOW+Y00
	/QgWJek3HtFI4oOjsaP7QZw79BvKbDI9d/GzUUupShes9Yr2YgTxV9x0Duvaj06mho6OWrQrgXX
	pv9WQbc+JMnsIbwm2ou0bkx1YUpB9iYBM8Q39PQJhmMMLgo89naGI04nk7W3GS2xETruy9v5UzO
	0EcD7cshUKJRMHneCVa8dnEFYyBSs9jHdacHwBA6HXP0WSHz6JMDEfL584k00kkFOdrjGm7ZgI9
	tYCKOdhamVnJqmfvRH34HVUurzWDOXg3if6dZXHlixALFcBZuP26sZBc7RwHK5fcPtgWNk1N4sm
	rOAF7R66wnf0O0ZdhyeRQY6fpqJkyZr78AyM1JzdWTc53RKTW0AvRbHrpFU+j2wSxMIZLyEb7/6
	ApKjeD/ougRvgdpYtyUI41cY/IFLJOM5FYLTZO+44e6U79L35HohjcHBjIvvXjG2xkxrhXfQKgt
	X89Yl1YIkkezREDzyIef8WnJcTqTDW29AT1CKNvQsLjEGVbdS5Xms3v/V+i4kULN44uB72v3pQP
	6LlX8jlD49h6ABCXLS71GhrhhVS1e/v665mic
X-Received: by 2002:a05:620a:2991:b0:94c:901c:85cb with SMTP id af79cd13be357-94c901c89a8mr1459343185a.17.1797349944049;
        Tue, 15 Dec 2026 07:52:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f23355sm143786285a.28.2026.12.15.07.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:23 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 02/10] bpf: Keep an overwritable ring buffer readable while it is overwritten
Date: Tue, 15 Dec 2026 16:52:10 +0100
Message-ID: <2d5debed1c61ffa013f87e0abe779e288347a041.1797349889.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3904; h=from:subject:message-id; bh=zLYfXqiKhMGNW5glZCGcaDMaf/Z21hAaW5xrNy33ZRg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiSkwQSdYwejUx/t7xSPeiS1ZGzL1YURt0bMDnX///nAR uT23o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABNx6GZk2PnEoWfuxCVTrhncdiq6qJ YdHRXq1rNo+uH3zQ3z3lk8W8LwV8JiXuOXZd3sG5ZIGq6eHvBO1iRa9o6VXQWP8n29xrJePgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

ringbuf_map_poll_kern() reports the ring as readable when
ringbuf_avail_data_sz() is not zero, which in overwrite mode is

        over_pos = smp_load_acquire(&rb->overwrite_pos);
        prod_pos = smp_load_acquire(&rb->producer_pos);
        return min(prod_pos - cons_pos, prod_pos - over_pos);

__bpf_ringbuf_reserve() stores overwrite_pos before it publishes
producer_pos. When the new record overwrites every record in the ring, it
moves overwrite_pos up to the old producer_pos. A poll between the two
stores computes prod_pos - over_pos == 0 and finds the ring empty, although
the consumer is behind the producer.

A consumer that polls at that moment goes back to sleep on unread
records, and the commit of the new record does not wake it up, because
bpf_ringbuf_commit() only wakes up the consumer for a record that starts
at the offset of the consumer position in the ring. With a ring of 4096
bytes and records that take 2048:

  consumer                            producers
  consumed up to 0, epoll_wait()
                                      reserve and commit R1 at 0;
                                      consumer_pos is 0: wake up
                                      reserve R2:
                                        overwrite_pos = 2048
  woken up, poll looks again:
    over_pos 2048, prod_pos 2048,
    nothing to read, sleep
                                        producer_pos = 4096
                                      commit R2, at 2048;
                                      consumer_pos is 0: no wakeup

The consumer sleeps until a record starts at offset 0 again, which is the
next one here.

There is something to read whenever the consumer position is behind the
producer position, in either mode. Compare those two and leave
overwrite_pos out of it. bpf_ringbuf_query(BPF_RB_AVAIL_DATA) is
unchanged.

bpf_ringbuf_commit() needs no change. With this fix a consumer that waits
in poll() sleeps only when it has caught up with the producer. The next
record then starts at the consumer position, and its commit wakes the
consumer up.

The missed wakeup follows from the code and was not reproduced, but the
empty poll was. A user space loop that polled an overwritable ring, while a
program overwrote it with records of more than half its size, occasionally
found the ring empty. With this change it never did.

Fixes: feeaf1346f80 ("bpf: Add overwrite mode for BPF ring buffer")
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Reviewed-by: Tamir Duberstein <tamird@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/ringbuf.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index d03d7e7790b1..a12d8d022d57 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -337,12 +337,20 @@ static u32 ringbuf_total_data_sz(const struct bpf_ringbuf *rb)
 static __poll_t ringbuf_map_poll_kern(struct bpf_map *map, struct file *filp,
 				      struct poll_table_struct *pts)
 {
-	struct bpf_ringbuf_map *rb_map;
+	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
+	unsigned long cons_pos, prod_pos;
 
-	rb_map = container_of(map, struct bpf_ringbuf_map, map);
-	poll_wait(filp, &rb_map->rb->waitq, pts);
+	poll_wait(filp, &rb->waitq, pts);
 
-	if (ringbuf_avail_data_sz(rb_map->rb))
+	/*
+	 * In overwrite mode ringbuf_avail_data_sz() can return 0 for a ring
+	 * with unread records: a reservation can move overwrite_pos up to
+	 * producer_pos before it updates producer_pos. Check if the consumer
+	 * is behind the producer instead.
+	 */
+	cons_pos = smp_load_acquire(&rb->consumer_pos);
+	prod_pos = smp_load_acquire(&rb->producer_pos);
+	if (prod_pos != cons_pos)
 		return EPOLLIN | EPOLLRDNORM;
 	return 0;
 }
-- 
2.53.1-Meta


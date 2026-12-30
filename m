Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646440;
	b=A9MNTdM/2z6//Mf9PZbQvbJOEZBPptjZ4rmahsvnRPXpWsZvu+F2pAT0Alu98kOhEffc
	 TCV4Fyjlfc/NSJ6f65iXGxUxwLQWrjg7b5lKjSUo4MNRSSeLJWG/ccLqHDF8sT5J6qAcR
	 RwFVV8v8j33h06q/TsZbdD6rRgoSNGtvERA/pp9fxIYlWlu7NMwZRXyWpkqlyd6h+vJpw
	 ZfDVJGn2fc+8O+HePNYWbUjZQMxeuTk3h/Td3aWBJHpcUlkTq4MdsRrDBXAORGAD3y1sU
	 vN4k52OZlDiathRsYxiCqR9cDM+I7lcHu29127L78Dt9XHm3WxOEKFydLyf60ydlCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
	b=x1quCS/EDkdy+1vZFu2EHVruoMc5wZvR6FYYyrzFTGZl+Ks7gTJ0wptd9u2XkYCEWA+8
	 o2Y/fIWbsOHcPomqz16UL2exM4OiaMaRQvCU5St2qpgwxM638lz6zrcKwOzo7uVMkqybL
	 wHFZkr9RLJ9NAV6qI4lleC4Xf5o1AyPFOKuq4YlqD3fD7gBK4XvAB7FRanYKkHDrsmXpp
	 7S4TgLyyVOwf0L8o4riyGmezE9IumdFHrHm8KeXWhE6Uhlx0+vXKj13P3XSwlmJQNJAj4
	 e0jJ9dIo7L9T+hajhxOJOls9HaDGbtFeeQlrp6rfy/tuXOB/02f5IHsrNqQsSTu0vJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNQ51CW1;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC80606A684
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC80606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNQ51CW1
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so2820898eaf.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646439; x=1799251239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
        b=ZNQ51CW1qe243YNvCQ+LtZtQz/19/f2E6lIgbOAU7eLn8T7LkI5YlqhavF/UZQ4JJw
         7s1jbljsOip/rnj96l3jVyo0rZ3JqQWC/828H+9DC7Nvh0UVOBDR/oiNUei+DGYiGfzQ
         F+uFJalaMnT/hDzclLxHWZV6oN8CC0HW9PnSp8qp5s+m71EtgPARZ2LQb1KU9NPQ09r+
         yJlETFgWe3CBOyruqmLAsz8g3menCHGGSjp8rDyAvwtyCU9pSokyGQJw0i2RWTsmhu4x
         uc3n7SI2KOO1oylvxnTjYweKi14xkZOJ4yXKZCFT9PS6ZTlDEnJo+wwc68n/6LmSyJWS
         o0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646439; x=1799251239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSjGMIvLP3T6kF0BH61DVVeUr7nfy1xeDfH3f7PQiXk=;
        b=tsitGLN2qm+tEwexel4UHeYPOtTMKC+pBKBmFJTdHitSJ90F9REkkVxu3lPZLrHbig
         39tzrFxEqFYr30S6UKKk7tojto5sKHoeB880b9gn0/EAfd5ufcdW1Bx19iWOKHFlT+Ht
         Q5879PLJIWfh5bYn/PpZ++MuPg3KGvuqRwu/Wn5CG82iy/42m+z3xgQU8MKAw9DwC5e6
         VKlzq2rduWFiVYY3xCwyTF9+ShwOZhduKKlgVrfcFf2X9ShpM6tabafK7KPw33eUjbvl
         p9oYu6GUkcBVrb8vQHBGVTu6LX6sjBxi702IF1YQjXOdEKcQQeqv8R1rkzWhGaX7gdcF
         SYkQ==
X-Gm-Message-State: AB4q+uHtydyC4963nWrn33IRjBRW0pO+ag91KegpcVj5MvFGb2bVfFRd
	muKB/7XBQ78AMLsC5we5n+c+VbAFJkDTfE7MorkxNB+K5mCZ8BM9LDRFKk6hrcvD7vU=
X-Gm-Gg: AZFdTZezXUa6UYgWv5u6sYuj65kPVLgqYsF6sRf3HXWXHoaaf6jHXfTZ6eMLETZRVn7
	ODKG5+hVQot62ssv1MKTrjvF0+QHL0pb70BkGHhY0Javh9fU9AGp+J6xo3Surdnb+VVqCqc6n3z
	1UbMxEj0Sof+uvjhe3zmnhoI98l8V6D/P7FfkwW8WzinCwZ4KLKe1TRv3EK4jRPCdYZTJmeejO6
	pFg59WD785j47Wc5baT9KI1RpVZCAdX32kEcNNgf1rhrq+eK1uc2SrsLbnGOTeOXf2rUh6nRvCC
	p3DKXSL9HdInGchxrZVrx1DA2grH4xmbDQjKPF4ZpiWuVpHJogrnKblLQD2neDQTauVp1CujpsO
	ntWGKZs8OlIRyyivu5OkuHF6C3+BCW5tTLOSEI0g5LP1Ay2jj9qBP02OP1Dwl0ZC+NpJbomrpvz
	FaQm8tRlI4styxspBOUW0JerQESuT7hyHHqbBWfnRt8wad7kaZxBs8aX7xhdN2f28DavNZm9gz1
	fInIIlApZnJmozZ4GSJjKBrLf0SjUQINlWt9LePq7vzB1MSkkecMjX0sW4T9MI6xxKthgfLhwQN
	nFDrcz1v9PFntQ0bBo3V++RoC3vOw0QoMTYmiNpcigMl0iOTIdYD5gIGYpXmNPu2JTGglyKzTTo
	u9aU6q8lzWvACkqNHMJD5yrznIbDQUlckngTNU1tqmjpDGl0zL/EKuyv8uA764uioHFIk1AqAQn
	bqLEo=
X-Received: by 2002:a05:6820:1c97:b0:759:20bf:8f1c with SMTP id 006d021491bc7-75920ed743amr4374518eaf.62.1798646439209;
        Wed, 30 Dec 2026 08:00:39 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm32296841a34.23.2026.12.30.08.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:38 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 02/10] bpf: Keep an overwritable ring buffer readable while it is overwritten
Date: Wed, 30 Dec 2026 17:00:23 +0100
Message-ID: <d39ff622eaa10ada9bfb0a180e3a5ec6a97e4de5.1798645332.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3904; h=from:subject:message-id; bh=zLYfXqiKhMGNW5glZCGcaDMaf/Z21hAaW5xrNy33ZRg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULfTw4uNbtnxStmybn5lxujnrHf/35/tNxK9qVi1v2XTm onJzRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACZyyJuRYVpdbWrD6qW3tMObDnupnF h7nZOx7Lf7ivmnNJi6n15/mc7IMMcv4e5XzmsPDf/zzcx78yw3OjF4/V33I1/lXN3WfStvYwIA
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


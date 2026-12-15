Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349944;
	b=TPxc7j0iplZtWBK3H2dHTZSH36uMhmSmVF1npNjoLrUwdRn/tkJ7Iwr6orB/8jS95otP
	 VA84176SmtGODH8WhN9Mmv8JCHQGoS+pHgwi9Z0ngHSZDcTzvn2OJ5FPOz04A9RUNHtkl
	 7tgndB9jHkBQgBytEvJMJFK0aa0JhzSNYjRUps0/pdN752zjbybt+GichtnCn4Z0nkuU9
	 AMMYj2rTAf40ljbVKbo4mK8ijTQB+8MA9TKmFOO/PSUaU7zuSnJFzXS3Yy6U6hGSpekdV
	 N0JU2ue5wDamXQ2A5uTexXblDwz2SAn7PsQmycz7sL1f40gzUm+lCPiGj9nNnztwIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
	b=wnFOrdFG4queg23KYm6eEaauybpXSFXgXCum9qIaZZjMSJ5lzfyhGwO1RNXJqMUc+4kC
	 840qIYODsZNZ8Jqm7xTFvInbcKKtun54jH42YDmwEbjHQ+o9xfsD2y7ZWPU/cj5Isuc8k
	 c5nasm58zjwUpsO4aDTNyO2Nhtw24kQcoUuYTW4smCbRVWY0EeYTiRLmBJ4VFEAKAqpSy
	 vxbF7z1bqv47Hzllk5QmZ62m3LMk2n0YyqRl2zInRJTtZYjwHBtkfYrb3zhNGEZXbuyWA
	 yaSe0wVe0Fx8MAvawyobf30Do/BLs7bpE2RR9hSA7xMEz5EB42NzIPntZZcUuq2WWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pI9php;
	arc=none smtp.remote-ip=74.125.230.139
Received: from mail-qv2-f11.google.com (mail-qv2-f11.google.com [74.125.230.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B6E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pI9php
Received: by mail-qv2-f11.google.com with SMTP id 6a1803df08f44-91c32f51b76so5055526d6.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349943; x=1797954743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
        b=r4pI9php1oP9+7UaIv+SVw9HyI+dOwcjw//2S9AL2BmE28h/MsCagQNFRJ1OhUBlhZ
         4YdhnMTl0vYyjsuucWJGCnnpmrDuM9+2+41kdvEyjbBGtPUM0CeI/YqmOGLvIvznBt5H
         WrSvqquVbA4F+RyOXtrwMfa9VDpWkbttbZIV3XJW0p7SSa+KOzy9T7/VKCsYPduTcpva
         416OFmWF0MOFOGPdVpHCQwv3Rri/X+6E2rlusL2iyAbynJodgYfwnmNAIfWBiooNgOcd
         c/2tPl9QCxnj0vrTtGElKIUZACSuVvk8VakC0ZnZKitQbfHrAnWW6nVfDMDaHb5UJJea
         i3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349943; x=1797954743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
        b=thODJ07w0IqR9omCUEmGAO1G7ktBrTaN96pn5TjZqop76So3clx2Yw/r4Elq6XQMA3
         5r09zWD4Csx539hc37ADXGmLFcuhGiFT94p2aU8Aa2m3TiZDgyT8NlompMbaMPuf/Zl/
         dCnLzoZ2XK9qF5Q4Wzo0RAVguqXd7HHIpADSqAAvEFCssC4e6Mjb5T01eZ2rfaTFQdMS
         L9C0ebKBDD4/pnIid9r/G84mP9CW5egYcuuDkJEdBhwcjcaxr6cPJ9J9wariogcT3Dq+
         8SOR9h6Mi16s8I7lkW8IT8h9/irRmKTgStiJk74PGcvfm/OYhJhSbrBHAY3aV3sHJ5r2
         b77w==
X-Gm-Message-State: AB4q+uHs2O/fbRbPkledfhYODcBLeY8tmouSP5VRaM2Dk2WPSizjeysd
	elccVEfVB6ghYSTHW5/idBMnh6c8pgGKPspy1fVwZL5ul7nAkwj7bmvFap5/UkLS96k=
X-Gm-Gg: AZFdTZfxp46N6mFJwxnAtmkCbiYjMBNZpnhljzcfJYeuv8oY+Fn1Ke0DY/16+Ckw8mG
	MYQs9r9hA64d89L6jZmQ7WhTX31PV9AwWW9DZ1ZdPTFpmN8hwP03n2IreCsg1WtdKUHXF75/PWp
	n464TdqXpQvawTWoD2qYVdhkFycyog/YTVU6VvHpwSA8T8JPFEFZb6Yx6fpi11YczeXwzfWQOHe
	X2SQY2b8yRt9MPUW/ZW8kMBazXbOIWCXk/5sIWXu7P4x5qG5Bn0otfsJ1nKGeTiBJSv48ZWdU+O
	cVMF7MBqwdMP/R0BFdtvfVGot+VohSTVnQBC3szVV2QwM54e83hQo47A1AJ/iBFJDzMTtY/U8bD
	ve4hSdAO+RQTBPT+L7dTmrudcJbV3KBs6NOwBXfCLR5/KZwlIWHeIV1ezhRLdn6RZsinDKcrEGA
	MWgKJQlGPo5dVuEMjjTH8AORoJrz8NPKqulzkDKT+jUdQ4ZZRcrh6nbCoVMlqXVD0rn2/834CLh
	ruAm+9jxP6oD6K0HVlRmGPe/x6VwC/m/+2EiZAntStPD43lHq36qAyQ0DFSFYOWH8BH8xwKzyqG
	Csib/aoBdyNsC321+HdskvQzRR0+LqcuY+DPX+0kyYTkLKfGWmZz4VO2p9vuKUzT4l/rQNHrb7B
	iMKOShnk/0zOQJzGTz9BkRF6kGh9CdwhhkOs=
X-Received: by 2002:a05:6214:53c7:b0:91f:300e:a8d9 with SMTP id 6a1803df08f44-923fc11c836mr187981736d6.21.1797349942573;
        Tue, 15 Dec 2026 07:52:22 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9242ef386f5sm4212186d6.27.2026.12.15.07.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:22 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 01/10] bpf: Order record data after the producer position in overwrite mode
Date: Tue, 15 Dec 2026 16:52:09 +0100
Message-ID: <ed002b97e87d97f311cf95971e93db77a5a0465d.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2576; h=from:subject:message-id; bh=DZoQJsgKg+Hd3AetGfBFvcUKqEawhYPgDgJkih5qCwo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiSnL5rxhYcj1GOMPFy8s2rRd6rmRhvrmRlPZh/tcvz7a E3Sio5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABNxEWP4H21Q/unDhTsLovQnncwznr lqSSLfDcHDVx/M2535v004dhIjw22rE1N3HX7l/rXunmOs2dqF7dk/1ftCJ7XK/2Kuu2UxhQUA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

In overwrite mode the producer can reuse the memory of a record while the
consumer is reading it. A consumer can only find out by reading
producer_pos again after it has read the record: if the producer is less
than a ring buffer size ahead of the record, the record was not
overwritten.

This only works if the consumer cannot see the data of a new record before
it sees the producer_pos update for that record. __bpf_ringbuf_reserve()
updates producer_pos with smp_store_release(), and the BPF program writes
the record data after it returns. smp_store_release() doesn't prevent
stores after it from being reordered before it, so on weakly ordered
architectures like arm64 the consumer can read data of the new record,
then read the old producer_pos, and mistake partially overwritten data for
a valid record.

Add smp_wmb() after the producer_pos update in overwrite mode. It is only
a compiler barrier on x86.

LKMM litmus test, where P0 is the producer and P1 the consumer:

  C rb-overwrite-data-vs-prodpos

  {}

  P0(int *prod_pos, int *data)
  {
        smp_store_release(prod_pos, 1);
        /* smp_wmb(); */
        WRITE_ONCE(*data, 1);
  }

  P1(int *prod_pos, int *data)
  {
        int r0;
        int r1;

        r0 = READ_ONCE(*data);
        smp_rmb();
        r1 = smp_load_acquire(prod_pos);
  }

  exists (1:r0=1 /\ 1:r1=0)

The outcome is allowed without the smp_wmb() and forbidden with it.

Fixes: feeaf1346f80 ("bpf: Add overwrite mode for BPF ring buffer")
Reviewed-by: Tamir Duberstein <tamird@kernel.org>
Acked-by: Xu Kuohai <xukuohai@huawei.com>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/ringbuf.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index f3c16a464c71..d03d7e7790b1 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -533,6 +533,16 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbuf *rb, u64 size)
 	/* pairs with consumer's smp_load_acquire() */
 	smp_store_release(&rb->producer_pos, new_prod_pos);
 
+	if (unlikely(rb->overwrite_mode)) {
+		/*
+		 * The consumer reads a record and then checks producer_pos to
+		 * see if the record was overwritten in the meantime. Make sure
+		 * it can't see the record data that our caller is going to write
+		 * before it sees the producer_pos update above.
+		 */
+		smp_wmb();
+	}
+
 	raw_res_spin_unlock_irqrestore(&rb->spinlock, flags);
 
 	return (void *)hdr + BPF_RINGBUF_HDR_SZ;
-- 
2.53.1-Meta


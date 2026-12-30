Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646439;
	b=ZeTeuydeu6wrV7y/LBKNOiTC6NdKOGYbSKnV1yY0BHfm79WUCO3yTutkP0YLvPm4muyk
	 lwVE/+cWmz0PhEISNllSUcH3ZNCw2C3+fBcr4W4OXiaFZ8OJN/g0/W5/smub1pWOF6YeQ
	 mgxk3whfCfSF9S+R6yu+iUX2x4Iq+g/C+jGRnZYURlCWLmYatn6NGkGBuVt4RGQqiTLe7
	 vv8W2K8ngTICk6qz0v/phYE6p3CebiDA8nL6GGiZ6Z8CSfYuHcOXfDMdS7S9atlk7r09B
	 tolNnup/jR+Nv8cB60VTiEt/x1n0UQ0VZo0d0LX3LYkshxg6MIwf1TuGmoKKIGNaJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
	b=UdYy8bXJI0p9zD4gbLLHBJL3rGwJQW4Nbl9BO/AtykH7oATuA8Zf3jERQZuHV0lpyJre
	 9cjAAuu523EDJcs7Qxyg2yXIFtJJiPlPy2eK3dJmB8pF9qUKM3RW3uZuJM9AhSKtgdwoc
	 FbJ7BVjhz0IX3rOxOdeNfToeET0pzj+LaIIo5gVIuP+cfBbNAHuc9KCY9TAR7maz96YMq
	 WChd6zbCZs0dFjeB31S+R7w2YF7P65DJTgpezpXM+blXm+23SVWZz6TyYsurxfEr1MWrX
	 Z7jpIu5wB2x2KkTV45QBTtGI28mog/bpz4Xx2e3N9KsVaDpx2KHZHhIgTIj+OmjmGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOjdl0WJ;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B4F606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOjdl0WJ
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso837317b6e.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646437; x=1799251237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
        b=qOjdl0WJbutG2vDmEBoW8QbzX4UIMP9rHM53FbuOcvFpExQ+MkXsKedhyPZN2YIJx8
         meNBl7EB9Ec2dNT9XSj/KbO8bLAuLAVmFy06pduLeE2UvYID7ItUOxMyIXxD04NbpQFE
         vydCd4pwKo4mwHZNoZeUAcT4N7opQgRGbqqaq8m0IRknWsMlRja8KYzQLFXaol7J76Ki
         DNySGFiOk2ccw4rOcH5vW/BF3IYJ9v+q2OgVNZv9OxNOc66ZL9/dUOAPXGKsnPW2oZsc
         IefhdgQvyPS56j6cBAc7TXos1bXkOobeNCQFBhuuhgFwdDyYCJ10v3mSaDdHux/AlrBJ
         n1jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646437; x=1799251237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RQ3LO4bdnCslDTTmNhV/7TwzEEhqcrtYoprVQmd4X4U=;
        b=q1BFr+H5rqf93Y+y9DJbO9bcCGnriXMK4gNtXt6xmUWZng7kPEXVZDETeG/VzmfbwE
         gRfO2IGu19dgrPjKeeUo4KC3JcrwRoYWiWGOO+r3A+XIJHNtSQqnLqzOYroR59FN6p6s
         goFmvbOyLOL/auZduJLqol+q+WoMFXRirgyg/byMlQ7JN0ieuMDY5S524+70I7q+syEt
         /MeqKKjQ9yluxe2kP3ON/TzR79FCINBkuZeguk8qi7TDJPQJ8ICnxG8gu211NwiIa77b
         tjXgxEB0B6M3AT9rbvn6mDmGDIUs4COsFGp6FtA1p+L/9CTBq+j3gwCtYwIZgH02OCYm
         TyAA==
X-Gm-Message-State: AB4q+uF0wzJo8wpKUde28bNRtI13uSQ0YH0kvfmEksulHTLhmECMRKi2
	EORMOOsLiWGdlnhf5ViAtzvjOGzpRIL5dCwhI+96HKzsiFPyoExHpAGKZCRJkkLbe6g=
X-Gm-Gg: AZFdTZd5zi4HSx8JVOtXEorpJSHK4gWLIpRAmuXOXdmatLnYh9/KYfj46oq1Ql6A0Js
	60OIdd4TPQ35fW1UvjIRwmNzsexW5cWNVIp2VwOWU3uma3XySQ+7Dy6ch8fij4nIKqZ7ZPSdjK3
	tGntOEoALd6DSaqVzIDLTqDl6GUmy1Qzlvd4PvaDNVKnKHtAZAhamUz8iynR5TLnJB6Y5z3z7yZ
	X22Pp1d7mzknddcVzWQlYrZcyHk7TfSTuqltdayVuH+8dIB3V/hA0ACvViKdlskBgxJiLbVAx5Q
	ZkqxmAO6f3ObGKNwKmTJkWmxlUoGqP5EqSG5KdH84vJ7kMtu32F7hgeCxQDJAXYwthC9R8+DpKp
	cwxZPVYqCxU6beY8LzW/TJV/mBhb3pvRZ8thsI22+5dol1ZFdxvG7xlry9JeORYnaroyHkFLlMz
	Acy78LzIlwNXE/NwWa47jBSFaWdbTRGDevuM46eEWjLgv3H01oOA5mR5V6a5Kg1ojoMUtGoEcPy
	03fAEo3haj8AEFisFmXSRnuVC4++nOAnBpSxBpvopep+xjK4VY2ONS1+PUthW8S+10R/rjNzkJm
	z+oeZB/pWvTEUYaBc20WWFRZ2YCQFG+eUiXUTl2dEXMplZYpZhvvRRssfFGbBVwiQsXqfd2RLzA
	zLthKRviS8zpZqAaF5z3XR5MfoORUEIg95u1GZQbZ5Kd4BgMV16t+d/aX
X-Received: by 2002:a05:6808:13c4:b0:589:2ea8:5065 with SMTP id 5614622812f47-5899cabcb3fmr24096195b6e.33.1798646437534;
        Wed, 30 Dec 2026 08:00:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19395281b6e.10.2026.12.30.08.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:36 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 01/10] bpf: Order record data after the producer position in overwrite mode
Date: Wed, 30 Dec 2026 17:00:22 +0100
Message-ID: <b9272fdfa51071657b7cf286732fd0d924aad788.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2576; h=from:subject:message-id; bh=DZoQJsgKg+Hd3AetGfBFvcUKqEawhYPgDgJkih5qCwo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULUTlw7nze8w+8/C4Hi0T2rVHZH8z61rdo5Fnqzm8hJ9m mB7pKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQClRj+Sh/elKLdUvum4tv5/lnfMh 1e8Kes3y0lY8fVuYHp66WUTQx/ZQz2LtizNKqwc2qmR8vJJH2DpW8YebWUqnymJ9g8vc3MAAA=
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


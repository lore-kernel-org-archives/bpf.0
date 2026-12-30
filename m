Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646447;
	b=F7Y/VvKNNi3BHxGgb9DBNpbkyJvQdrroHKky+MfvoDN0G1SANe/lnCojzoHzsOtG8YuR
	 iOuj1zWitdUnwY6XA0ihV3JeUR2q5bg7sRdg0KWrBaf0RemJaSOrNB4VY4PPSjI9lybGd
	 tul3XV02vIGbwnJWSBYIUyIwCSpY/mzZlIXlVEjPTBMEZqDW+CqMuPEYmwO7h1h1qyVzP
	 7wTeTOHPiC/+5k2mMmB20L3WUDLkAvqz4g6zO1Rf/4b6u5NJtX40bOhr5u2d2G84RJcTP
	 juqi7p4xJvs1BtcNcK5dXRox2cQktfiTxGoH4oGcuReujcxQWt9p7vK54r5VxtBWc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=IgevhRgAxUNiosBZ7Ajo7eBPsvJTRcbCfHLDv+2vpFQ=;
	b=Qt0zBEnfUOn/nuuLEY6/Ui39CtkxWrMDxkKD5Lw6S2WMFjQ93x5nxTQAgKb41Z0GpmHR
	 Gzz1WeO7gqa50Bq7tPAB4Q1J3vqZk3+USVLC0YTxuaNCF/QAsg6jgDr4vwpyRMrDg7XMJ
	 ugoUCyRa/byPUwnhvsdnOj6+QjyYfD1xV1YkuGXvpXa7l2TgSbuzKhh34G7o/lYlJhfs/
	 TLrTlmF8T01LqZmVp5llhEDD++cUA4bL+GjNwek7D2l8MV4ULWHuVvjNx1dp2prUlYHzD
	 dkQvRiyRMGhdcC4KSjMuLhEz4R38jLlHPtLHcPXybPJWNp3MIycNgkPOvHQvvZx09VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BmsYG/LW";
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6EC606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmsYG/LW
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-591a460c1c0so1193368b6e.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646446; x=1799251246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IgevhRgAxUNiosBZ7Ajo7eBPsvJTRcbCfHLDv+2vpFQ=;
        b=BmsYG/LWyhMF0cppePesHQbdPkq+cOF5jSlF8yfBwoWkVUiONyJHV9sW18wrnGgQnS
         bU5fJZJ6fbZpu+hOq7QgAkJO2g6s56T+1+/gSr4s+zHCBUvcYWxkU4yD3V81ok/6dG22
         TSLPEPjv6ajGpcBUY+nPB2h9f0nlLvnaqn/q/UAqcoc35ACVAQliBl1ylzCW2+qu7aN6
         aTEwJsZ53hK3jJ/wmRRikg3hukzgYsi8zHGUEKbOKCgVItrKGsgRNbkIf0doznnfjJU1
         t9TGEVHbjwuMBQ31MjhWxQlKOM4cyYRYlwTP4dGwd1h7cZ1LSNkko8vaXP991gyQLr4H
         e9HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646446; x=1799251246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IgevhRgAxUNiosBZ7Ajo7eBPsvJTRcbCfHLDv+2vpFQ=;
        b=Gg+cTObsU5Z/pwHCEGULZ5hdU++nBxtuzc0xf4ZCBYiQQLm/37xtVVYScFNf3whf3g
         VL7xujqDYXdoVaqRPZeybNv3zmDh1xhrPF79p6M6RHcSrO8eT08q4Gs7lfRJ+hSlKSSu
         gf/Im9Z4dQqw8Qilx+nMnnzFNnjFSjq5GNoGzvyz0hBtgzH6reg76DLqgIpw/8oWx65L
         M2Aklusq7/9/EAwrHhwmqEZ1Smy8CzvoqxzxgsEDaftZeuQWKnRRlD3rmOTMj/W2/+Dg
         uYQIj/uTyVelcacVou+LZe3yMbgL0nCnmKfoPxaCO0myuNRe0FHbJ0l1eC9VEczBjjX7
         UeYg==
X-Gm-Message-State: AB4q+uF7j9t7GefmJwJLz2WsptROQq4o1kqz9fQuf6kg101vk6AXNhAq
	tWTzKlNon+owrmVLLnUuS6vjFp9bHTZ/i11xnmbOxhZWStd/pZQmtRkGHv0gVIqQVok=
X-Gm-Gg: AZFdTZfmIUPjvcj7bCCKCvdrfiYAI3HuwNPvxseZdVIcC+MgyMOTOwRgD4SNnOFSz7I
	qVpWNsJKY06VcG0KSRe0TIXUtjGrjU5H+BHJ5FfSErNekTArjqibaG6+j/V5ZSyD4oJQ0dKncW0
	VG67F/cJy81lb/grYzWvBe8U07cRaVifk9+YTf04Cn4OMrKxhbiTPKF0RZ0nzMsyc/20sNPBBNQ
	+momD4ljohKp2ZQtM9Ish1w6IUCRutyGvaCNOy1RiAev76FS4o7WFfzZoDEsMBrCECS2eFfExvs
	EPDOnpP8TavyT0hOtyOexpTFgZ1K51yTLlfLyKwnnyoRNsnmBQFujn7B4ige8s94czeTbXrb+cH
	DBlnfTMmdjVyAt+K637O07hB4nzZau2YD44l5IDtCRA0Pequ7vSzVgV4JLGd2WTEK0CVZCqni71
	wIbzoEC7uzJ1fCplNb4jnqIJVzaSyXOVx/d1S67ukB7POHdrdag/50UtHsA5pLUvNTWw//p6BZR
	g2LV/4JHk8y4+Nkhiot8DIUqkjU05q4Uk/CH280PKH8dgJ7rjxD145MMCPOswhsNKlZITQAa3ag
	cD2zKsi2l5SssiNdg3DAudMyY5pci45HCS1XUZqvI7Rxgzj2Wy1FAeSStC+5jGucpdRyPmttORQ
	ZBwjCQ5OgnkPToost+TdhFPrsD656//IOhdfjGldGv1ozzwjeKL4M+c96qg==
X-Received: by 2002:a05:6808:e8d6:10b0:595:dbbb:870 with SMTP id 5614622812f47-595dbbb0951mr3219428b6e.40.1798646445681;
        Wed, 30 Dec 2026 08:00:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:43::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566aebd81sm24074566b6e.14.2026.12.30.08.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:43 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 04/10] libbpf: Account for the overwrite position in ring__avail_data_size()
Date: Wed, 30 Dec 2026 17:00:25 +0100
Message-ID: <10e309e5351021e4a228bfd7dec451399e3702af.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2432; h=from:subject:message-id; bh=2ZHN0H0zkdJDUoY7PknUbjP02Sb8v/xSWzwM0PfxX9s=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULVQwybc3fVeqxo+yznSlOJnLZRn/dpc9OJ57qWQRk9Et 3ZyOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATMRcleGfji97ANujdxyhT3lYpW6IfG Wq94/96uzMXXw89bztnQ1nGf7ZWpkz5U3/e9ggdqNzUgq/QO6ZhzOefJwunConNtvO2JcfAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

In overwrite mode the kernel overwrites the oldest records when the ring
buffer is full, and keeps the position of the oldest record that is still
there in overwrite_pos. The records between consumer_pos and overwrite_pos
are gone, but ring__avail_data_size() still counts them.

Read overwrite_pos, which is the third unsigned long in the producer page,
and return min(producer_pos - consumer_pos, producer_pos - overwrite_pos),
like ringbuf_avail_data_sz() does in the kernel.

A 32-bit libbpf keeps returning producer_pos - consumer_pos. It can run on
a 64-bit kernel, where overwrite_pos is at a different offset.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/ringbuf.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 78fcb3df243f..6ae5a33593c3 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -28,6 +28,7 @@ struct ring {
 	void *data;
 	unsigned long *consumer_pos;
 	unsigned long *producer_pos;
+	unsigned long *overwrite_pos;
 	unsigned long mask;
 	int map_fd;
 	bool overwrite;
@@ -150,6 +151,13 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	}
 	r->producer_pos = tmp;
 	r->data = tmp + rb->page_size;
+	/*
+	 * overwrite_pos is the third unsigned long in the producer page, after
+	 * producer_pos and pending_pos. A 32-bit libbpf doesn't use it: on a
+	 * 64-bit kernel it is at a different offset.
+	 */
+	if (r->overwrite && sizeof(unsigned long) == sizeof(__u64))
+		r->overwrite_pos = r->producer_pos + 2;
 
 	e = &rb->events[rb->ring_cnt];
 	memset(e, 0, sizeof(*e));
@@ -426,11 +434,19 @@ unsigned long ring__producer_pos(const struct ring *r)
 
 size_t ring__avail_data_size(const struct ring *r)
 {
-	unsigned long cons_pos, prod_pos;
+	unsigned long cons_pos, prod_pos, over_pos;
 
 	cons_pos = ring__consumer_pos(r);
+	if (!r->overwrite_pos)
+		return ring__producer_pos(r) - cons_pos;
+
+	/*
+	 * Records before overwrite_pos are gone. Load it before producer_pos, like
+	 * the kernel does, so that it can't be ahead of producer_pos.
+	 */
+	over_pos = smp_load_acquire(r->overwrite_pos);
 	prod_pos = ring__producer_pos(r);
-	return prod_pos - cons_pos;
+	return min(prod_pos - cons_pos, prod_pos - over_pos);
 }
 
 size_t ring__size(const struct ring *r)
-- 
2.53.1-Meta


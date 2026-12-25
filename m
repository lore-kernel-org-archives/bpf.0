Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209959;
	b=EwCas6qD89BGznrPunq9a8sfjYYzfe1qZRimmNHmXXck/p+RenLKTR9yVT535KEgAYBd
	 FO9XRXdkQrgeu9atl0LvW1trmNlaC1OVahlGp0TlRDI2enU1eLvWLv0BILtXMcvPMKzck
	 8D65m5r1FRmnLSNI+CP1Ammc0idGAFcmrUqiZY01RCJJkN0dgIj+cVuW5ZrhpAXUQuur0
	 7r7aCKaOq6zCBX0oy1pI0nkdRaABl4rGD+8xEOpbsFEXFLhv5igRqzbYXks/FQtJLASRz
	 oc4q+GMwiScUr6cPyS+L+ModTqh4wermWwkBaAGMJL+zkwKvHbkv7+3g1jdQCaeuLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
	b=rQptKCQVpVfxsGye/HlKbilsIJ8Pa4ulP1kerHSBFb8R5E5JzLU/xff8wi2eY8xcdolU
	 ujs5xRhrjzdELj2xpGpUsCPj5XUSrDJIVlp/gQAX4je3SJDqnIKcJtpMDsQiDqEc6xtbd
	 ioGxHhrCXN5iipH/Wnf8aghDPGg4Vj3+tGrJFTK2plT6JUKeKiEL5xcq2UwNfzz+ACRFZ
	 LIxTQWabuwvvH1Rw1RJgcW90rnT79DLaszL1P+SLwOqAsvRJ3gAoYqX/a4PT+iR+sub1d
	 oDbbYLEXcv7Gq9BIPLu2KJGRNKQ1fZn7UekqkQyxYfGglQqBdZhffqsBPP/R+oseKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PMNEC8XP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F398606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F398606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PMNEC8XP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so22252345e9.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209958; x=1798814758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
        b=PMNEC8XPfdZe24Bg5O0L0KuBjxLP04j9kUDm1YfNPjdUVIzAQ4rSbiN48sIpBWbB2Q
         X3BNp8epHvRn3DuPnyTDDjUtz+aL9kNh9PUSrdRsZkHfBWdktPGNkeD//t4IAipGrm2g
         T1Hh4abQsIUseB8ReisKtDLr3bGnpI87zYarpgc6i5s/dqrfXshR6pryjjhaiWkFU65p
         Tk1izDwoFqDnOdQ1WuCib2Ak1hMAi1gvM4AevDqr49Q91vQ+uwfDtx5XeGTvJUdWTVCR
         Xa8zHxWunKV0skscWaSlPiQ9X91nu9tUKHpJZ3EW8UI5yfq0Yf01+NWzg9G7X4QeWThB
         vF7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209958; x=1798814758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
        b=P7attiunhAmR+t3bF3CNvEXBkU3NXf7BqEiJzb/muZJtBy7I8TsSRTX0q4Y//266uw
         R9zQY/qqRcchtfMDi6HzzlyofuDN+l248KZ7Ll3dH93kM+asRBalq3ePmx41lOlOImN5
         YoUhqVTdvzpvFZx0HfThq1gUOMb4ObM77vNMP0tlkmXp0e4kqja8s1LkXLLboOusZTBM
         LAUYyFecCyU7SJGbx34mT7nFtHaXxrNbDMKiP7mK49JUhMOYPyAxrJ576DCyOsLZiIYR
         EiVh2vyudaQMtgU+89kvQaByKyAA0Xu2YpTAwoeuZRLbW30YCS00mUw/23AdjgQAt4MT
         nXrw==
X-Gm-Message-State: AB4q+uG03NS3ui8Y89M8uv8JgcrJRwZR8v+icwJFtXKnzQhnI4nsRtF+
	xRBxZsgIBcyQL0iU9XdOZIVLWL/Lr485duUOleT0uf1XKfz8qzb8s0Ea17GSVLP4cgahdEseyUh
	fGLdp38znbbc=
X-Gm-Gg: AZFdTZdMqJBWm9RdmUyFB+g+zcT2PHQcGlbdHWOxZubjLVjigQXhvYbD4WnGNRokdp5
	uJ+kdR9Iukr5az7AUOzV0QpYu7MecmduzP+irQDpe/rCwC1q5E5cYRsRzAi7qi1HpMIT+iWgMoh
	lEIWyxRE0T+7FkUKJo6PCS66idai4kk1r1Ya76nidG6n15SA5BjnEkJ995YEkDHZ03SsfYLcm+W
	av4l0n5/IPaBWB7z2wPl8gUIlFY4hqUirQv5rxl7Q8e36kQ0m3gsJ8lf/7dxM864UCVpnSUhxrU
	4gDLc6BJaQKkceseyE2+CW1e8rHzNsB628Ph6UYZnTUN+KjmPeJkLb7ggpzkzFjS+K0O3djLYZW
	/rvK72X1v/HIdk2SbP8+gi+vjR9n2Q2oCX0IZhjOX8V1RX3TYJTTfevyO/RWPIBRjUggy/S1q/X
	jCa+rxyZcjpV7s2Aq7ibkS4ZT3IRio7J5Rgk6hzzcjNQGSYy8XPxgVN5imZbfdrTEYr3NZYk7im
	zGZR7Nr1SBc09MBcf4F7lEvX/ebzPTlCfOc6s4Z5N2NPnCouSyo1zLzvDRnDtzyM9w3n049lYyL
	99gxs2S1CKNG9K0Otqjd+5Of43DOwEkchFnDXL3FoJfi6FDHXXV0EqnQUqBqtPbhqky+iO89zTK
	BwMcrurjewbQPG4vo5Xd/X85dsz8x81Ud/fZzDRF7zkbLMRPbbLhnDgoz9RWulit0/jeaaFDKT0
	tbh0hyBOiltRRg1vuYo8sOzDrmar5PvW4gekM1jONzAP22+gytH/wBnKr17A==
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr214638745e9.34.1798209957996;
        Fri, 25 Dec 2026 06:45:57 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm417806735e9.6.2026.12.25.06.45.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:57 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:45:56 +0100
Message-ID: <20261225144556.26657-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288285@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-12-sebastian@sebastiandrazsky.com> <sashiko-outbox-288285@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can a KFENCE-allocated packet buffer still wrap past 2^64 within
> MAX_PACKET_OFF on 64-bit LoongArch?

With 253 objects I get the same address as you, 24 KB below the end. That
needs 4K pages and one of 1280 of the 65535 values that
CONFIG_KFENCE_NUM_OBJECTS can have. With the default of 255 the last object
is 2 MB below the end.

On LoongArch the series keeps the limit that the verifier has today for a
packet pointer that cannot wrap, MAX_PACKET_OFF, and relies on nothing
beyond it. A gap at the end of the address space for such a config would be
a change to the memory layout of LoongArch, so it is not in this series.

> Does nesting for_each_sum() inside for_each_xreg_equation() cause
> quadratic scanning and cost billing here?

Yes. v2 goes through the sums once, and looks at the registers only for a
sum that has the length of the packet.

> Should this check the evaluated packet length rather than raw sym bounds?

Yes, v2 does. It cost time only.

> Will this BUILD_BUG_ON() break builds with a custom
> CONFIG_ARCH_FORCE_MAX_ORDER?

Yes. v2 does not have it. If KMALLOC_MAX_SIZE allows packets that are
longer than MAX_PKT_LEN, the verifier does not track the length there, and
programs load as they do without this patch.

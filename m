Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798230217;
	b=WBYHE64YQ1lvxcYX+l3H4CsuyxSE4hOXd456sGODyo64ca/VW3jHYCyUc1YMqDP975RQ
	 snc//H1TJxRA5+Sh1jFAckkusSLuBhrRzsKXLctQhEja7ZT1jeqhFkhhVDbgc393pEu7j
	 BPsYrYKqzHeR2JAo6X5kYYrnP7GWXHJWCofagocJShqifN70m7d84o4hhFuvMFwS2418J
	 15kCpPq7714qOl9hKeg9WijDaqCfKaq4wb3qozAZZE9b4s6pZDg28ZRsWFVEyzI9CQ3sw
	 I3V/DA/jwMFndUSG+nvJcYRpFkILMVyr9Eo2o0XUF73bWUgljDGkChoMZeUXaFSK3uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Kkz1VznGOZU+egR0x15d5mbc3SH/yZQjIaoNZqD/XGo=;
	b=hc9RmZ3aNEqOA1AyvjWBRfPTaCi6z2DuyujfL3PWQQkyN7qCojjFF5VtT/pBN9BxqmUJ
	 Ox2JgAE/N1IWhBaXiD+WjnoPoWJGd/J7FEIaCGmSQpFrBomxaEpL1gNMykCERdSPSfqGG
	 4QJSj+wbMYnlMn0PiJhjXy59ABaMpVglc+uhuhN6l8MM5J/yLMkA2ujhIG8c5kZ/ywKk7
	 /3slCV5utQ6pUMhEPMuomyVdAnJJxw/AiqC3qV0MVChTfsBUPWtoHstdRk/al54+AiTNg
	 iE/dXJSzJK8m8bZdogz/XmeBV7Yuj+wkhbsBVNilmZBaxeUVF2KfoPlqUb6vERN9kkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azN3EvQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.72
Received: from mail-wr2-f8.google.com (mail-wr2-f8.google.com [74.125.225.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1738E606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 20:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1738E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azN3EvQx
Received: by mail-wr2-f8.google.com with SMTP id ffacd0b85a97d-4efb30daef8so1764695f8f.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 12:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798230215; cv=none;
        d=google.com; s=arc-20260327;
        b=MuM5sdBLTVs5BpEW/eVyod/IC9VtgYfkcHne2LnJ3ONMntg3NY2qlhmb/5/xPeY1Gu
         eL+sjc1UlP+e+z3NRIKX7Uy8Xyn/Fv1qgR5oBJ0F+NhJlX0/x7vIzvFWZhpC2DyItYEd
         yt65GBA7EQmibH67rC9B774nNqo84TlG67vdgXiHqcVqr0UJPIchSqbnVtHD/gNiZ3Aq
         BP5DrV+IvOl5/urefQEKVCQmvpNsSXrmBDA/nYCAZVccrfy6pTh/HHUQ0znu7yweZBJV
         96zACNVGZ/zQ9JOnVsPxboO3vMxPwToyARN0z2hGv8uHsGKxAE3HOivgeu6GMh8IVjgy
         stFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Kkz1VznGOZU+egR0x15d5mbc3SH/yZQjIaoNZqD/XGo=;
        fh=I0dGtcppTWBy6XPMVdUctXzhV/ZX/JHaDeOTyc10PPE=;
        b=Mth/lDmz9+d6EgBeUYNnI8IHSmoJx8BYYdu3omk9h+c58Zu/y2ERLF4qx0kmFIFnKS
         bDiJyPRGVqgXQhl1UGeOQFtUcB3+3mJHMxnXuRp7o8ZdB3HBsALhNpqYI4sS3cDwwtls
         s4AXRz5uyCTCV2csIXHkXkEd9H8emsV9UZLFbzbSJyKaLKDgi+3azzyzys9cRaEuV4G7
         4CU1CX0wlTJvqrxv4WXDmY25YpCKxAJYrBgBYIfvv33b6qdz7hD1a9tiYvHHMnT+WUta
         bjlKw+DQf8CarTWs8Lt/fApDSe0wYAHh1j3tj7tuxNMTGLYOFGXNRtHwMYJ0sRL/QDS3
         ZI5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230215; x=1798835015; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkz1VznGOZU+egR0x15d5mbc3SH/yZQjIaoNZqD/XGo=;
        b=azN3EvQxtNwVWONecB1uoD/lDIQ+KLt8Jt1m+zBiKRH/S0PDu4FkCcD5QeszBm821d
         ad7EOpEgJnA9TvIYJgGGuhBI72MP+rFTQJ2gD5RfEBSNBgJ8OJmyetxhOEewzDeKinNZ
         SXAWsJNKm7h4cpp94U2KJhWxYGKZ7qmmW9X8p4Z7rgyQAzKT0kLWiXpJWLGz259BVGer
         jKji6fiwQUk3/QlwcOE2Pme8N8UZ+vv9kg59hoEoRbK1W0IwUrMTnSOm5W4aBQu5paVJ
         Y7vsDHwINvPRXMG4oK+waWEVIqx6Zdvu4k8prJG9++9ASKLb1q+/Gjl16YIQ569dTfUq
         CVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230215; x=1798835015;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kkz1VznGOZU+egR0x15d5mbc3SH/yZQjIaoNZqD/XGo=;
        b=ujsbTz7gOs8KiF7suVk/417W4KaCKQpnO78xgt8gAHqTeGP56cUvVDnIxBwIXVUnJi
         oBgyTD5zbbNZAa6TJM09/x8g/lZQo7aydp5KK4W6mX0rXCTgpui3ovBHOydIwd7ulCDc
         sNA7u5rUsIzepXZI8TMVQK5KK+IJ+pm6PCk22BWYF+Oo1D2FTH5T7NDoP8xX5SaWqUl4
         eldKE+7roZbozFhIDxVj69KCQzGgdgEJf0Cajd3MpDp/icsbT22fPa05+Rf4AHo++UcY
         o6W0quSQw8aup4YRWRMQX5NTOpzcVrf1UCrt75gcsldfG4K91oEzPBPKZd5NCzAup/TI
         bFgg==
X-Gm-Message-State: AB4q+uFHuj73SxFCX7+uepMgMVuwRO7wFJwtQnPc7wNRvrqPqysTCCXF
	7ev28trzdUpfp9EfrOdnDD8DhDyFFmQBbq8b5At0a77EWZpRJtc++AczCS/ZRkT/BZmBPXTdHuM
	0FSBeB2MtvTqsvaxOMcZ3o64SbMlS2P/FpMNU
X-Gm-Gg: AZFdTZfdSkCwnX81sESKQHqUdQexnI/kDg+cWwdWtW1d9AkLkgfeJrJLg/gG6qSvJyJ
	zCW03RKrUw6QX9VvdkqWPa/cHEZO9U8JnparBNR9CHiJozrmnKFHDJ1wg16S5irxglSQfR17YmV
	/VPMsciz+hoJsTu1NFj4GFWgWBhmW/Au0mLRK0f0owewBZpiOOLoFcq+AhsV2BLhW+Q1qaGF8ug
	ecGx3U3IOwkiFlZxdarrO8jC5u8/Cnj93e0BjI3sOtXi3nCzDOoHj7UQJN3CTaYshFuZFh2XWCX
	N9aWctVe7l/sO4AM/HCWh0GY8FWfPBtzySKCVR24Bz8BJYHwweBfzu76Htk7JPlgzp0iydNfAOj
	ZdtbMdgppIf8oMQaHE1S0uf/kOZeK+wH8d8AJlrRKrYMzBkrtLiNPolgSjrRxtf6MApy200qnFJ
	WyqwRsaf6D3V6XoZpBajS6Xyyn2JbWWHTJ8iRn8+Ffxghbfluf++yUju8OF5ceRyeErPgylQllU
	9mec+vI4cmgfPk1NSZ+0DuBuUnP9OR+08w=
X-Received: by 2002:a05:6000:184b:b0:4ef:f9ac:8c1b with SMTP id
 ffacd0b85a97d-4f005ffb9a0mr22922339f8f.27.1798230215274; Fri, 25 Dec 2026
 12:23:35 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797349889.git.memxor@gmail.com>
In-Reply-To: <cover.1797349889.git.memxor@gmail.com>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Fri, 25 Dec 2026 21:22:59 +0100
X-Gm-Features: Aa3M54pSlVHnSZdaK5SOiB22A8JwzEFkcAhBiVjdcRava296__gM9bzL_MAzPKA
Message-ID: <CAP01T75zfSOeyXXL2bOKsO2ey1dYQ8sZ2Myp4JAMR=1bVaE8mw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 00/10] Ring Buffer Record API
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, 
	kernel-team@meta.com, Tamir Duberstein <tamird@kernel.org>, 
	Xu Kuohai <xukuohai@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 16:52, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
>
> Currently, libbpf can only consume a BPF ring buffer through a sample callback,
> e.g. via ring_buffer__poll() or ring__consume(). This series adds an API that
> returns records to the caller one by one instead.
>
> It is needed for overwritable ring buffers (BPF_F_RB_OVERWRITE). There, the
> kernel doesn't wait for the consumer and overwrites the oldest records when the
> ring buffer is full, so a record can be overwritten while it is being read,
> which callback-based consumption cannot handle safely.
>
> The API works for regular ring buffers too, e.g. to process a number of records
> before consuming them, or to consume a ring buffer from the application's own
> event loop without a ring_buffer manager.
>
> API
> ===
>
>   struct ring_rec {
>         const void *data;
>         unsigned long pos;
>         __u32 len;
>   };
>
>   const struct ring_rec *ring__next(struct ring *r);
>   int ring__release(struct ring *r);
>   void ring__rewind(struct ring *r);
>   bool ring__invalidated(const struct ring *r);
>
>   struct ring *ring__new(int map_fd, const struct ring_opts *opts);
>   void ring__free(struct ring *r);
>
>   int ring_buffer__wait(struct ring_buffer *rb, int timeout_ms);
>
> ring__next() returns the next record without consuming it, or NULL if there is
> nothing to consume (or on error, with errno set). ring__release() consumes all
> records returned since the last release or rewind. It returns 1 if the next
> record is already committed: the kernel sends no wakeup for that record, so the
> caller has to call ring__next() again instead of waiting. In overwrite mode it
> also returns 1 if the producer has lapped the consumer. ring__rewind() rewinds
> to the first unreleased record, so that ring__next() returns the same records
> again.
>
> ring__invalidated() is for overwritable ring buffers. It returns true if the
> record last returned by ring__next() may have been overwritten. The caller has
> to copy record data first, and use the copy only if ring__invalidated() returns
> false afterwards.
>
> ring__new() and ring__free() create and free a ring without a ring_buffer
> manager. ring_buffer__wait() waits for data in any ring managed by a
> ring_buffer without consuming it, regardless of whether the rings have
> callbacks.
>
> ring__next() and ring__release() fail with EINVAL on a ring that has a sample
> callback.
>
> Usage
> =====
>
> Wait with the ring_buffer manager:
>
>         rb = ring_buffer__new(map_fd, NULL, NULL, NULL);
>         r = ring_buffer__ring(rb, 0);
>
>         while (ring_buffer__wait(rb, -1) >= 0) {
>                 do {
>                         while ((rec = ring__next(r)))
>                                 handle(rec->data, rec->len);
>                 } while (ring__release(r) > 0);
>         }
>
> Wait in the application's event loop:
>
>         r = ring__new(map_fd, NULL);
>         epoll_ctl(epfd, EPOLL_CTL_ADD, ring__map_fd(r), &ev);
>         for (;;) {
>                 epoll_wait(epfd, &ev, 1, -1);
>                 do {
>                         while ((rec = ring__next(r)))
>                                 handle(rec->data, rec->len);
>                 } while (ring__release(r) > 0);
>         }
>
> Consume an overwritable ring buffer:
>
>         do {
>                 while ((rec = ring__next(r))) {
>                         memcpy(copy, rec->data, rec->len);
>                         if (ring__invalidated(r))
>                                 continue;
>                         handle(copy, rec->len);
>                 }
>         } while (ring__release(r) > 0);
>
> Dump an overwritable ring buffer without consuming it:
>
>         while ((rec = ring__next(r))) {
>                 memcpy(copy, rec->data, rec->len);
>                 if (!ring__invalidated(r))
>                         dump(copy, rec->len);
>         }
>         ring__rewind(r);
>
> Patches
> =======
>
> Patches 1-2 are kernel fixes for overwrite mode; they don't depend on the rest
> of the series. Patch 3 documents overwrite mode. Patches 4-9 are the libbpf
> changes and patch 10 adds the selftests.
>

Addressed all other comments from Tamir and Xu and will respin shortly.

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343961;
	b=QBSchI7sSJLSJeDdsEdrYsFI+5/rnQlEd2C45HDPOyDmK7ZyFarUKQwpiwW4ZcD/75iA
	 Rz1K+nFbcJrmoqyCczCKECnVjADnyqWoERDea8BXhp3i03dyRaMl5QH5AwX4MREN+ZK5E
	 yl8DFo+kBgSJLUkj2wfy47f8UMF6nsis59tmsDpiapz80pnK9hrCYgfCyVGDzscYvCPB9
	 BMusum5TSCjxUR8ep38bt8TBf9PTefCkh+xnzKTdwMg5GjyUebFu4BQUy2PFXoC+FGRMO
	 G3c40DrV0QGVCzS/nlSfm4ie/e4UvAY4CPKu/hiZdtVOowQYPF3ICH0rWvfbzDXtrwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
	b=z2LyfAFBKO40Avmtq9kMHZd7F9YTNC6vjtzjV7XXgJVF/WfmMXSl8jXT5dWJTXNsFCxB
	 Ajy03gmXs4GEscJ/7uRtleB6Nyamb6Iph0XbW3XgLdYBfWHgva4T7V4TFShlRUVzYtjsS
	 hOYNskkIMgD9Nlcp0J0Qe9pJcM2x8623k2pU1aMz/pFG1UxrXGv9QBtonaJDpSjWD7l/t
	 bfeCT28skThWfSOE/uhkO98RqJYnzz/GZ1UV30+48RICX08UrGmxSKeUHYceMzEB9YZhV
	 xuFT1wPM5kWrEEY52HE97pW/iJmeRaFC8db36MnEyFvRe/5naMTtMTUoTRuec4MGB7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5F4606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so260728a91.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343961; cv=none;
        d=google.com; s=arc-20260327;
        b=Kd5Y5xEShK5bbc87jFuGzTsIwEymZn0JyRSvbBk6FAZQ6aHFcDQlkPgGNtR/YFFNUc
         pK1dftPoTnvDfw+YlWkFjVkCkI30l4bWYa6icgPFdSYA8mY+SdaPb+u6BiCNrDbSYKgD
         SYFpfVlTbT/28r84I0NG/ovyYom3xm0msZtBti0h44i3wVoZxxxYzVgLxW6Z52QD0BZy
         AVQFuT3d+J5gT1RZpC1GPtnmhZ7dO9VHdxj6CaxryWei5P+iApaEH+LIE9yKffMXofYM
         ZGKAiPpoFtruq0Hl1kiFjJa6xNw6gANWS8oLmyuEEMA/wSLkl9BhKCKqyaGls+Fhg3zf
         eCIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        fh=Q2pqNVVG7irKOTVVHbXFm5vJ2agRsQbcXCaT/Hqy7Vw=;
        b=X6vpTnuNcF4khd9nrXb0hsIv6Li7wg5yg7hBEGLL7NgOCClKg6f4bVQWNMUWiD/BaI
         z8tmWwewJF1aq3ejom0z4UIkWDwGfJbQVHgD1xoAfP2wgVsmlgqXoaQq9zq7Btf7A+Jz
         RS9//O4soyaihHAbyQzfQ9mShdjQvIChqex/N/drBi0/Rb95sy00gfpIR8pRNc2waC8b
         bLg++UISs5pv9uV4zutzhAH6lsC411GjzUOW+tzCPE/03DKl5Xlj2NmzScp6AYO3RXxJ
         fManG2ihyHQ5eHrwjcB3CNs5H4UC4QUzWzsg/NPHswSrZ9K44Cr35a1R8xQRUB7TGKti
         ah5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=r32bzrUOlArMzXNM97bOZ7lJb9S//BfLURKqmcuupMc0sIb4Tvu2A7xr1pKA4zZxO0
         4zcrzTSjHGf2k0pGAPKi4NvYhxf4rnIeZpV6aoBnTMMiTrxukOnBKG14qffzqpJ8YwZa
         rHlPZOkAYGKJXlUqVnY9yh4uz5GGcUvtsEgR3Vzjpw5J7iKc/2QjLKtKD+yJyJ7U6CYQ
         ZFNo0GR6JlSuK5N5tO5c++VU2wDCXVa8/170N2k5wsmOWOM+g2t1L6KDp84P4yuRaJIm
         qKzMwlBw+p9bRpgwOst0eRh7w6lZWBOtVVZbU6jP7AnBhl6GhruPLehPd4oGsdu1+yJ3
         r3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=uGITGqFs3KnPXkTpmWA8wUk5cP92VjVvnvWTfHk1MVEH4FWXM/MuUdz4xDvVP/9Qgx
         TtmuPa2mtideHL35FcJHmwzabVVsjPTBLGg/06Z6FkIGb1sEiJjmrsVVItYSVbmvBVTt
         pSctBqjm4HayjGyaNA8pYd08nAeEVqpyDMoQUQuvP9C2nanVUTKuB7lj8apT66bBLMK7
         Bygq0K1fIBxKCguOQEzgxmW9oPrNSYN7oMWPUYskw24GbyzELRp/oAfY8IrrwLBPoVIN
         qr9OzGm5nT6/C29Rngq5v5RdKeaTsoBhPOaYVIFAYknkeOVzS4uqYBLiUaz5uI5f7Dbq
         6luw==
X-Forwarded-Encrypted: i=1; AL+hErEP+R0yaD8LxSUpwvoai8EbNdWxxX2iyznbZYhsncOevrCPIb5IT1eDNTU7SaCB2oCZlQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBvJ6DBooV1uXa1wzDIVCwGqACaPVSV6mgGfoeTkIa13HTM1bB
	Baw0RdCX2VqlyjX/xFD3D8P1jl7OfW8VXOZEEmzUU46uBGtxS/8InDzc42JMjBGYuO3SF/1MEXE
	LTbT18G8gCiLULkCPwtVkqjVJbSC2CqQ=
X-Gm-Gg: AZFdTZex5PIpIwpHBDWdLlP+Ko5QVk1K8eBaxhsuT97omBKio0X+RUSo8G4u6YMViqo
	jX6cMBme9DBVNju5OBhTYAK0Fk4yYZMBBLnTZad23cEO3FkCHUSaS61zAf1wY66ShxJioLyDR+0
	MI0vss3EEnFp+QJOog91RUf7/YV4yw0pIaeAax1TSOncm+750k/7ulZv11kugUkpALOq5kmGyT3
	kEBhuRlmnFF66Zq0kHKJ4hO+W6Vmr4I5hBYB8lLg7KLyz29iWHt7uzob1ax5EbkoJ9YEK2E4E95
	mc9+RvqvL80p6AvHcRqMEoUzVQnyAvMlpO5k9jP0dJBBz9zm35ualcllVn/uq1Fg+m3yb5OfRnK
	6LtFs/4NifTFdNdqXi09TgiY4s83kwiWKMyzLdaYG59NB14ycIGB+OYTOWZy3owPcdpM=
X-Received: by 2002:a17:90b:2750:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b931b15680mr1958725a91.33.1797343960709; Tue, 15 Dec 2026
 06:12:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
In-Reply-To: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 15 Dec 2026 22:12:27 +0800
X-Gm-Features: Aa3M54pr4ip5sLvoaCWTb2Y69YQjU9gXxtUJX45cHCchlyVkR5q9HUN1D8j-tCw
Message-ID: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
> I don't like this patch very much, how about something like the below
> instead?

Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.

Just one small ordering thing on ->bpf_ops:

> +     scoped_guard(mutex, &ctx->uring_lock)
> +             ctx->loop_step = NULL;
> +
>       ops->priv = NULL;
>       ops->link = NULL;
> -     ctx->bpf_ops = NULL;
> -     ctx->loop_step = NULL;
> +     WRITE_ONCE(ctx->bpf_ops, NULL);
...
> +     if (!READ_ONCE(ctx->bpf_ops))
> +             return;

Since mutex_unlock() is only a release, on arm64/weakly ordered archs
WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
Swapping those two to smp_store_release() / smp_load_acquire() should
make it airtight.

Happy to spin a v2 with that and re-test, or feel free to just take it
directly!

Thanks,
Pavee

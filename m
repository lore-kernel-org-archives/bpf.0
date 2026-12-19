Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700441;
	b=OiA7APSM5/soh5o3t01uyKqze3TajEcBsPpbpp24JeOkhOh6lZAGzN+gxHrSVst/grtc
	 7Pzj1s+e1hhTVL35GDNHKnbCD7/jvhyjTWl88vs8i557Lu0Gkk2cF7B8S6E79PRC2IZIm
	 Io9AAVbJLXAQmGRHONxv3n8PCcVE164lDOAYR3PyFEgNYBsJ2QNiH2ENzDK5AYwiMYOcc
	 jxKkkTuPSE0eb+fpSPKCJDke45Og35J66wiQT4tvUNazBKs682yZkQKflQ7Vwa+UbmJXz
	 Wxmf929t2msbr7JVo9F+ogWxuJ53FTm4NIh2yAN+gJlC58OBMOdAK1IPk8LsQCFupig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
	b=y0swpfPSG80Ij+tbXs7XE+gVik4EpRzSn4XH4vGkf3EshknhGBtZI7p4vFcQcVD5TXZv
	 N5Nmh6fyfYFItaNBFtLqgdIIJVMBce8mZO8A10HDuC6Pp917Fs0hdrtkUcnIm4/qMMVnd
	 x+6aL8thaN4fIdaRu7ujaS9uw5GIvSsilcH6zCuTPXkFSYfh3YvLk9eozzMsekfMEsXFe
	 o9hmd6isZXbBujnzn5DVJga4nlM6CHzbraUeCUtWc3d7bMUhN2eNo5ErsbPj3r9sUNDSh
	 NXUDYMXIRKSYP4rMQmDivFtd896cdCraE8++YjS1ngJRaPt7t0c1StAXMmdFV9MPxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O1ze/EtA";
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AD5606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AD5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1ze/EtA
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a18d0f7954so1097583241.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700440; x=1798305240; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
        b=O1ze/EtAn6s9RujBNUB/aiUBtxd0J5kAw5aOyNCvl5WMC3yn8+57T5hcWNVekXT5eg
         fWaC+5GAlm0bdKgCaFYcQoc0NzsB1TTVx1nWD3v9qroKz6wQ2+FQg/dS5CjAoMEtNUMy
         fD2q/GIU2k7uVX0y/QayjguOhn++qyVpRu+F4u4zCJUbMd8vOlrKYu2/duwk9yOTph0Z
         UHNnQbMgNUYjsj9pZc4nOsKLg0YP6PFJuIrVctJGO2GqXPMvdVJosWPXzOA0cqtqxAkR
         670Txv4pLH0Q5Zd2rNUx7UqB7Hx6QOQEkR+HFRslIVM8BNhSU46Tr9LQSNTNCSWEzn1e
         qSLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700440; x=1798305240;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
        b=ioNOzWmkJDUjEPL49l2cv7VB3xHhAaOLOSlZZPJJ3VehUTI0B/05jLYMG26J2ESeUH
         zN1qZnTYbPT2KgvBDPLG5CL2pqb4FZzSv6txM814S6U7RP6vV0LBk1rU0BX7d2Yb4zrs
         IDxsj188kb+yUCVJSFggL22gYG1hEXg0y9Pfve+jnGXxKMp3X7KT7F9LSxFxZ0O0C3/w
         F984q8NHe1lLohArq45ksq8jg0m4G6FV+UZb5g5z14v/Zb+y1+FhUSuuDANUwu2wE3UQ
         fS9qr39NedSNMgmoCLLRAJouM9VMH8iaEzImPyVZ/FQz2+G/XhF928yuAlBHdZBZhh5f
         cXaA==
X-Forwarded-Encrypted: i=1; AL+hErF08CcPcQYqDhBiYmSuAZUd1Kqb3Gcny2Z6zKe5VaZl1DV+b6hgROMMrEdpmD7zzPiG38I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwTuVIZl2JA4EopYfyldn0NZ7NCb+zTjz1Mwgm01qI91Hh3/V0
	xggBfW32z0orm2MjBv8MvKF2QGqpz7iB1SIX53ulIHOqHqc+eDbaUIoj
X-Gm-Gg: AZFdTZfryJ7u6Ck1vqZyfkyO0fyYAtzG40cZC3+5czOdEOe5WoVTlHS0qolnuS3tG/C
	7kvkixtPxBA54BaHIXt+Byk2Rs3anAW9zBHGZI4UKu0amJe2kIkJK4iVHMZmI0EIet1E3qp2ZiF
	HOMLLGHyBIBzZ2Uck4eb9c+l0vURa67+/3iPTN6/G94Bn/9t9CFCDAmLl9dMQj9pF7AW1RvBm6g
	YFGRnX7tJGSrb/Lqf5T6bvT9IqZL7H5i3/ITLTiGDmWP1/MGUqnWoRBLwEqLU3N8wpB3kCPZUQQ
	UL6XfV4fYrIqllctsvex+7mTI3UJ3KXyrDCuBIT1s7c3LFdqP74BtJnROk5ZekZR+uVUjRHIFhj
	f2WxjF8JXovNdHEWk8Hn7ePd1KpLS2bgAPAF/Nz7v5mkCBDFObp/JwS7NN4W31i6DLL166Boo9v
	ZjbRSE/1w1279dofCk0qqWrZq9JUcplPpWtWlBAGkiKwHhb2ASau9GWRE1qC6O2F5moTjelGMmo
	T88F6b0S6axQOL++qjZg48PgbguKbevD+SbEWTdXvYQAbmtyRLlBt8xsc2uzSO7uZhNGw3Kx9lt
	aECfG1ZI9SM0UewNMofoVk/yPvAEC5PqBcjFG9EhlqoNhIY9yBxqgS9Z5cuJBcEgIGStHrcwxHX
	UT6FMUpy89nItNXb6mhqPfuC/dxlfe4XKKLIVZYGv0aoUB3kZUFLOD0Q=
X-Received: by 2002:a05:6102:6a85:b0:7d8:70b0:6b08 with SMTP id ada2fe7eead31-7dd908f8709mr335484137.8.1797700439898;
        Sat, 19 Dec 2026 09:13:59 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908fb1b3sm641494137.10.2026.12.19.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:13:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 09:13:56 -0800
Message-Id: <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Nikolay Aleksandrov"
 <razor@blackwall.org>, <bpf@vger.kernel.org>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
In-Reply-To: <877bh5ckiu.fsf@toke.dk>
References: <20261217134102.1002987-1-razor@blackwall.org> <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org> <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net> <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
> Since both modes clearly have value in different deployments, how about
> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
> select between them, and dispatcher code can chain or abort based on the
> return code and the flag;

I like it. You meant something like:

  if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
          continue;
  return act;

> We can introduce the same flag for TCX attachments[0] to
> make the API consistent and be able to reuse the same multiprog
> dispatcher later on.

Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
No need to add uapi just for symmetry.

> This also has the added benefit that XDP programs attached via the
> existing APIs (whether netlink or bpf_link) become just another program
> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
> mprog-aware applications can attach before or after them however they
> like.

I'd rather keep the legacy prog last and its verdict final.
Those apps didn't opt in and have no way to ask for a position,
so the order would depend on who attached first.


Nik, Daniel,

does that work for you? If so, for v4 pls:

- add the flag in this series, so that no kernel has XDP mprog
  without it.

- keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
  with the prog array. It cannot be in the prog, since the same prog
  can be attached elsewhere with different flags. The fast path cannot
  get it from the link either, since cp_items is memmove-d in place.

- report it in link_attach_flags and in bpftool. bpf_mprog_query()
  always returns 0 there today. Admins need to see whose XDP_PASS
  ends the chain.

Does it make sense?
Also how would it fit future xdp_dispatcher-like optimization?


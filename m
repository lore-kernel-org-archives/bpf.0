Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932351;
	b=DJVG2HyMv21RMewJ6vkP1HVTJwTHfB3uqH4423zgQxA4atktQaGgtaGMUx+s26mUcs+q
	 Md88ryM+33LY8DxhW6U9ad7JBtB2+vnATEWvSomOULHaUCPXhgDP5WbjN0R+r2/ZrlRxW
	 MDgm9XCyjHf6N5mT1gR2+1OYVkWsSm/XgeOAMajxzgJ+FxNZM9HmMU9x5+/oep7bnfdFS
	 xQDO6I0iRm5ZERpgfZ1mKIIEzS5dsiKEpoKRY+tUZ6RUZUgrMrjsS67c7JZUjEERJ5Q57
	 pwY2b0JFD99R2HgAnFJcXZYXZ+f9LuKhX+3HbDJ+9a7xn1mzbScdvek1wIX/DJ4x/6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
	b=HcP3yn4zNSKzsjFHu07zxQojNr4aTtUhuZ5bMStiqx2qDYf9+jMENr365wmlxBCKJiP+
	 s8L5HpewUlvXcm4qyRNwVp5kyPIAeF5VdW2aVUTeEC2CCMVDt3FGC7lUkpOfWeq/v3ASM
	 3fVXN0l8M9Rx8MUV8eKisE9ePHxu68WKXaUSxb1b/a9NpcFqhH/57OUVMWukUUwY0zItw
	 4qHlUhongjlgZ+Rd7jMckR90/odhCRG8Fd+EIiet2T5o4ShVCR7qyaQLHTOGthzpoYwJZ
	 qw1kxnzTL53IL0gprQVgCn5saVPzQ/sTP1KNg1OgFB2ZVZxREsTMNcBYnObjXEnX3nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763F2606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763F2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2231a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932350; cv=none;
        d=google.com; s=arc-20260327;
        b=BLRsihwQKVv3qDw+a83er/uquxUXQsHQh31QDbRafZZpQW4Jp8EL9ovdt4jM1Ba46O
         ASoT4zKraMRWzzDZ9/fCm71WvkZBDoGDTWqju/CL4mZDDo1zc8TYW2YW+dN/E4pzRakj
         gjSxEkHoxg6Noi64zbHtKKd1N65A1NrzQNHOMWbqCsbNq/ncTHqq62T4MTVn54onLWPS
         LuU7iNwET+3JQY5fMEmfXc189oR9WRCjVPC/FaOeTgqnw+QRO5B7RYVKWPH/kEBYg88M
         9le6yUoCxsfqVt7sGcIW02di8ClBEBRnJTg16hlaD3072LUGXrkp1Fq06NIBU5V6nICI
         Kbzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        fh=g6eUy6aYyQjbYvv5blFE+d3kEU4/34PY095tKxuSA/4=;
        b=I7ithCu8LL13EzWAbgRPZxOYTEz1NnvjIZRXVQTeI5TWz4RHnENEHnN9WhxQajicBw
         JjypeyjzN76I64jFm3XYCV2rCvbUJqDQjcd+t/RA97wKYiVslnId+ERuQv6aL6cC8Ufi
         f+975i9LGmXAwq4zOw06qRLEnHg0SnujzOKtfZsoT1RDC3oNcV9vkiJO/3EC8peOtmdo
         gStjfHUsF+X1Nq54Oujanfx9ue7V9KlDkPYam8CuRsJZQVEU4BagSoKgDXHksmegtV1M
         2phuz37P8oTHROCg0ibgAM0JpBSx+r5EpOVTl6q5dixZljuT+fDmXkCxRDDQDd+HjTgi
         x2wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796932350; x=1797537150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=dEYQUn6K/p9qTw543/2dUj58bXRrLUsqt+aNHfMAX5lvwev+9oHz4rdnFsObA/H3hk
         r/is+j/+IHWi3+7//uCpvnEuOAAadnKxN9yc6fbmTDM7WQ2nsJsFiBzcqbyNZ6+kKg2a
         SOe7tTReqSOnZwwQCsZrwECjTwTcPms2i2cgcEhYxocDykM/a8zdftMF6I7EYu5epYBd
         fm7Zpe4+eqvNNti7MEgYrlSeTBeq7YjxMHZMzLJaX05qH9agX6SigSxcQV2rD7ZGJJdP
         8gNVHG6IbVCpTxiU2yF3ejJElcIRmUfBl3MdloXt6FSzaeQLk0McPeSjZDcXDMQ5oJ5v
         /Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932350; x=1797537150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=RcFqhPXKhX9mzh63ps+6d0rejwTZZf8EQdupXgH4xg06QvaYi3VYJDpgPQrUPkgzRV
         0b63QWc+CRZNjfD7nXzObsXDgc2uQnqCPZkQoT4VpcZVTYLcdFSIyw0sCq4cdNNU3HX8
         ZGugPXIoXFlnbD6eIIECJh+reaRa7WPfwLnqTZPH+uhkIaSlm52h7mwsmSnVnSg41/Sw
         8+F9HL381MzjL4FG4rMhW95lKkWeT3vtEAf9xCofGCNnQUZ1t3PkqVSXnr90bg2R3daK
         fd/hC+5Fx3pV5s5BdoC7rkJr8bvnSrXTeV5SQWBE6otNwwjgLv9PMyEbWn4jRf/Ean1q
         9bXw==
X-Forwarded-Encrypted: i=1; AL+hErEaubfbJ0HTDFImBkC+tOspErn1I4Rnw4GNLm3f5EFaXfZzBhCw4awidC5SN8OzUULRkbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOEUduap/gSy0kc26itsok5hORMlSZvAl0bxJt6iS0DAwRmfjA
	ZAeaEGjX/xd00F2n5q2hkT5/1uzsbtdyJM81YDRcGQp0MI6A/4QtZvNQOEAYJs1dgEX1FK1svZb
	B0SrqTwHEr8/lj0rxYTOlF6GpQIKzT+li1/8oPpty
X-Gm-Gg: AZFdTZdunFq1gbJentMHYQN5HCVDMGExHLSq3zp3E3orgcHsoYnsDc2KNCyop2vJYCQ
	7N03Xev8MbSxNiTK7vEiP1K/18kMd7kKf79iwPpju1JFzSQ1tBvO1QnlZ/wOQUy+aAHjFLK63vj
	GtI2OQ/VL1/cfxfS7NYBo9FeuC/XHDND5JLHglNEvoOBBNFXo+UmyBGcio79+NV09PHWFfw05c+
	v9rbZVf9vR1RZeO4XLMUY9UqIxI3ouMfCCZ2SWw4uqW0vBHFeH8UDkKVnZRVQjrH13xLkQ4e1XW
	RzezQ4sewSYzyaLz4q9KNAjGRHgv3hKpPFFZUyS5GpzxCZtF7SrYtry1tYN7gYzSUKlZiYx/Rfb
	dn/3c/WwJR3t5e576Hu8QRDeAakAu2TZFE8PC0fKvhucBmaHUbSi+EbNQEmK56VGLOVqM2UhQ8a
	K6fywKaF7LImEqg7cA/qUsZ/6cH5zxtPYPsyo07Xh5wPCsNqmDMGbw8fyfe2/DTnKQVEc5dg==
X-Received: by 2002:a05:6402:c1c8:b0:6bc:c257:9e6c with SMTP id
 4fb4d7f45d1cf-6c013ad409amr69422a12.28.1796932349319; Thu, 10 Dec 2026
 11:52:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-2-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-2-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:52:17 -0800
X-Gm-Features: Aa3M54rea_C6i3cHYuKKnd_4C2CXc82YjJCrss9HPopC5MqWrvqutBCQyuRF_Lo
Message-ID: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Wei <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, 
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Currently, the address helpers give NULL for net_iovs, so XDP cannot
> read them. The AF_XDP provider later in this series backs net_iovs
> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
> user pages pinned with GUP, whose struct page fields mm owns, so they
> cannot be page_pool pages.
>
> Let a net_iov area offer an XDP view, an address per net_iov that XDP
> may read and write. Add xdp_netmem_address() and xdp_frag_address()
> for drivers and the BPF helpers. They give NULL for a net_iov without
> a view.
>
> The stack still treats every net_iov as unreadable, so other readers
> get NULL and fail closed. Such buffers must never become skb frags or
> xdp_frames.
>
> Providers still block native XDP and need header split until the next
> patch adds MP_XDP_ONLY.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xdp: Let memory providers offer XDP a view of their
>       net_iovs".
>     - Name the provider by what it does, AF_XDP with explicit chunk
>       return, and say that MP_XDP_ONLY comes with the next patch.
>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>       such frags through the view of their provider (Sashiko).
>
>  include/net/netmem.h |  8 ++++++++
>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>  net/core/filter.c    |  8 ++++----
>  3 files changed, 56 insertions(+), 7 deletions(-)
>
> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index fb693bc1702a..4cf4ee1cd55d 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h
> @@ -104,6 +104,14 @@ struct net_iov_area {
>         /* Array of net_iovs for this area. */
>         struct net_iov *niovs;
>         size_t num_niovs;
> +       /* XDP view, see xdp_netmem_address(): XDP may read and write net=
_iov i
> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL =
if the
> +        * provider offers none. The core and the stack take every net_io=
v as
> +        * unreadable either way.
> +        */
> +       void *xdp_vaddr;
> +       size_t xdp_vsize;
> +       unsigned int xdp_shift;
>  };
>

I have to say I don't entirely like this, and I don't understand how
this came to be in v2. In v1 jakub commented that readable net_iovs
shouldn't exist. I responded that maybe they should, and he didn't
respond. I'm not sure I convinced him.

But then this patchset comes with the really weird concept of a
net_iov that is only readable from xdp point of view. The rest of the
stack thinks its unreadable. The cover letter alludes to the design
being discussed offline. Was this discussed with Jakub and he's fine
with __this__? If so, why? net_iov_address() returns NULL but
xdp_net_iov_address() returns a readable address on the exact same
net-iov? Seems like a mess to me. Either it's not readable and
everywhere is not reading it, or it's readable and all the call sites
read it except for the ones that chose not to read it.

And net_iov_area s meant to be exactly a common struct between all mp
agnostic net-iov data. Putting xdp specific data there is not great.

If this was discussed off-list, it would be nice to do so on-list and
include me. I'm curious why this direction. net-iovs maintainence is
complicated enough, and I don't like the idea of these
sometimes-readable netiovs.

Also my naive understanding of XDP is that on XDP_PASS the frags will
be passed to the stack. Are you doing a copy or net-iov to mem
conversion? Or these become unreadable net-iovs on the stack and
things like csum and loopbacking will not work on them?


--=20
Thanks,
Mina

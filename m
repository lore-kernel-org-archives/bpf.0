Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647172;
	b=XCmSe2C6stSwgU30jpcLZW0Tl9lvpeII7UgOXnJetRyMhq0hn7hI+P937CUHeK8t9qPw
	 ECpt4AYo44NqBQBHnYCN1KUEVDE2wmS207xz8BLAP3QXHQ6Jg8R8j+stkJBd8J2JHkyzN
	 i5tlc4nwkDnba3ruaGU3X7z/bBSVv+64m4CnZmwIjuApaCOcdopIWEYr/mjpK5L1KEMl7
	 Z1CJntC+Q6vG9LYXwR5TUAJsibe6Jo4mfWnPOXMLhntKeoyyS6+v61YnL1HGBzc5BG4UU
	 dlMo/AEZr0L3ez5/PAw+xE1dZNWu1Q+tu9WR1uNYvnYa3RQnF1egL2XHzzU1ovKkq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kLF4lNl3Mimg62uLSpzKW3X737FYE4xU0MOLLf4BLBU=;
	b=BeYGnsa8FaGvFzKe20X2EffARHtOnkRgSKqWSH6OVY3xWLeCS1EVS0kBAJZUuRg09nPg
	 E3IN73zFL/0JT3l3a21DTacHDmzhQE2Im6YUE7oaXgpTRQs188T7vTxpvxVJoXJBXPd0Z
	 iC11DeA4iNa3aQUIf9ZbwDFwhJqmkh6ydju7ie2xabd6Fd28+4uJsn7z7ZFjvVUhW7O8R
	 RQAz51/AwpeZ+dwcjejDM95NZHK65OutvmHCPfo3X+366W8cOocD52X+gQbVYpSQPTX6h
	 o6ANGK9x8BEEpavhttvf+z2zc48cYs5Pz5gKpMzEcfs+qyM8tt26I519DHgiT9PUkaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuL41paX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BD0606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuL41paX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4341D1F000D9;
	Wed, 30 Dec 2026 16:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647172;
	bh=kLF4lNl3Mimg62uLSpzKW3X737FYE4xU0MOLLf4BLBU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iuL41paXhX6IAGPFaznsYfnqg0hX5MpwLidguKKwPeuEB4jLZ8qb+YMj7ruamO8C3
	 7E70r5TKKY/sc5AvafHsSD1LHPRKMLn/CeZOj18nxLHiAF7S9bW5oGxWdhT7/6QITT
	 trx0D0A2SJC3L+Fjtz3UKhP+Jc+8wGcmfZEZabsupE3zq1Z7BFkVjTd1lp0O8fi39T
	 79cSzydHJhYULxeJ6zHbFVPMf9ohpt2SpzJs0HM3vTb5RpUDv5LRinc4/GXOJERozy
	 RgDbvhyWaFyjrjnyyEqgwEQJzZU1XYejaPYV0YjCDADpKc++1LG9ktyoUky1nGqc+7
	 eBC+Rk0JGvCzQ==
Message-ID: <sashiko-outbox-293047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 03/10] bpf, docs: Document the overwrite
 mode of BPF ring buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <d5f3e12ea52240e90b4cdce56262419c6851a6ae.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
 <d5f3e12ea52240e90b4cdce56262419c6851a6ae.1798645332.git.memxor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 16:12:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: ringbuf overwrite-mode doc omits 32-bit wraparound hazard
- [Low] bpf: ringbuf overwrite-mode doc omits kernel unsigned long width
--

commit 261e4bda5c5693e614c15fdfb72fd6a337622793
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf, docs: Document the overwrite mode of BPF ring buffer

This commit documents BPF ring buffer overwrite mode (BPF_F_RB_OVERWRITE)
in Documentation/bpf/ringbuf.rst, covering the producer-page layout, the
consumer read protocol, and BPF_RB_OVERWRITE_POS for bpf_ringbuf_query().

> diff --git a/Documentation/bpf/ringbuf.rst b/Documentation/bpf/ringbuf.rst
> index a99cd05d79d46..e09e04d82bf26 100644
> --- a/Documentation/bpf/ringbuf.rst
> +++ b/Documentation/bpf/ringbuf.rst

[ ... ]

> @@ -204,3 +206,43 @@ buffer. For extreme cases, when BPF program wants mo=
re manual control of

[ ... ]

> +The read-only page mapped before the data area holds three ``unsigned lo=
ng``
> +counters in this order: producer position, pending position (used only by
> +producers), and overwrite position. The overwrite position is the positi=
on of
> +the oldest record that has not been overwritten yet. The producer update=
s it
> +before the producer position, and it is always less than a ring buffer s=
ize
> +behind the producer position.

[Severity: Low]
Should this clarify that these counters use the kernel's unsigned long
width rather than userspace's?

struct bpf_ringbuf lays out producer_pos, pending_pos, and overwrite_pos
as kernel unsigned long fields, and ringbuf_map_mmap_kern() maps that
page directly to 32-bit compat tasks on 64-bit kernels without
translation.

A 32-bit compat consumer using its own 4-byte unsigned long will read
pending_pos at offset 8 instead of overwrite_pos at offset 16 on
little-endian 64-bit kernels (silently dropping unread records), or the
upper 32 bits of producer_pos on big-endian ones.

[ ... ]

> +1. Read the overwrite position and then the producer position, both with
> +   acquire semantics, so that the reads stay in this order and come befo=
re the
> +   header read in step 2. Start at the consumer position, or at the over=
write
> +   position if the producer position is a ring buffer size or more ahead=
 of the
> +   consumer position. If the starting position equals the producer posit=
ion,
> +   there is nothing to read.
> +2. Read the record header with acquire semantics and perform the check in
> +   step 4. Use the header's length and flags only if the check passes. T=
he busy
> +   and discard bits mean the same as in a regular ring buffer.
> +3. Read or copy the record data, without using it yet.
> +4. Issue a read barrier and read the producer position again, with acqui=
re
> +   semantics. If it is less than a ring buffer size ahead of the record's
> +   position, everything read from the record is valid, and the next reco=
rd, if
> +   it starts before this producer position, can be read from step 2. Oth=
erwise
> +   the record may have been overwritten: drop what was read and start ag=
ain
> +   from step 1.

[Severity: Low]
Does this protocol break on 32-bit kernels if the producer laps the
consumer by 4 GiB?

In overwrite mode, bpf_ringbuf_has_space() no longer bounds producer_pos
against consumer_pos, while both remain 32-bit unsigned long counters.
If an idle or preempted 32-bit consumer falls behind by 2^32 bytes (plus
less than ring_size), producer_pos - consumer_pos wraps into [0, ring_size).

Step 1 can then falsely report an empty buffer or resume at a stale
consumer_pos inside a newer record's payload, where arbitrary payload
bytes are parsed as a header and pass step 4 modulo 2^32.  The same wrap
between steps 2-3 and step 4 lets step 4 accept overwritten data as valid.

The earlier "Design and Implementation" section also still states that
32-bit wraparound is "not a problem", which no longer holds in overwrite
mode.  In addition, step 4's "starts before this producer position"
invites non-modular comparisons, and step 2 omits header-length checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798645332.gi=
t.memxor@gmail.com?part=3D3

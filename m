Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350817;
	b=brwhYSh84cLoUU5Gaggxfw9g6Q6a036VLSdSJKoM16eC2Q2Y0808QkP/NHkqF18JNIew
	 byzV2sGAdGqat502sxMbdjJSOyBUPwHbEHne+5vTPBC6jNw9UvUcs/St/SnHSlBk1Hh6n
	 4Goud3dEM7omb0joVT1CeZN07MtY4bZ0dt7LHKTzNb2yKXYCRIffCTk4gGGoetlZTNfdd
	 usACFSfJLANir5iisxU+AsPj8zn+98aJ32A1LdSUikRDJ4e2zGHG8+Caf92ZtNcHy78rU
	 ZLIfIMOEWHsgzljkpCba0Zh4dqnVhgSewmn8gMNoh+zGKinNyci18DmBGUmAbuyKKSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gTEhDau3wPZH4XdH1m+dBpsCTvfeET/8Dptdu3crSv4=;
	b=Np2kxbMLNaK9+mL+Be95g6Zwcu9fVnnrEqiXQyc1JWw8jch7dfAIWLsRdaUbBUn3kClh
	 Ni8XuSxDPf9J6aMFYp5nxoInO8NLTVn4GcT9C5+7SAsUNLmFVZHt4mzBtZKLG/rTU+DZ9
	 gQslvomcxNlydlTxTjN0g84ZS16SvTDQOv3UYSYj9loeaod17CFKyuekI2S9yEK4O9Hd2
	 tVuUXfqAEAmST+SoRdo5koCcn2EXO4K1h33VVBmU50dHROgltOqHVZZDq6eapLUJRTvjJ
	 BZVZwByKtzmIS9wTykd5khuxZyFIr+wUnIM3t2rWW4wlA6wiINZyGobjsJ8DumxUqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9YdJTQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F2D606A32F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9YdJTQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FED01F01565;
	Tue, 15 Dec 2026 16:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350817;
	bh=gTEhDau3wPZH4XdH1m+dBpsCTvfeET/8Dptdu3crSv4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X9YdJTQ4tiBxJuCbnU7SEGiN2hZLuEfuJZS+m3uMLhiWJP27YxcbvoTyp7SkxMJ1h
	 bz5tVa6R7qY+0Z+woDt8ytB6UJDSxcPUXjOTcLsi7WIxv7zHzSgeOqKmXWgOmwGu/m
	 u11be09R42y6TMlm6pKXAXNMVYaGSCh9obMLryaty4WMoL+6fRBNmGVfXSLtCnLNBJ
	 cYerf9VTfFWY7fVJLmQYkDlpq0TUscLsQ7/I+LKeA8cAkIJRAdkXssbh/sZEVIjN05
	 HghMm5JDRZBwVpOb4JqHQ9MttHtN/SIQMMoSnRwmxuwXLtm/eUqLuLwpwyu3h3xhrN
	 +mgT4rfH5iw4A==
Message-ID: <sashiko-outbox-271043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 03/10] bpf, docs: Document the overwrite
 mode of BPF ring buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <145a37c329ca6ba95db2ed52058e435a96751208.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <145a37c329ca6ba95db2ed52058e435a96751208.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:06:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: missing acquire or read barrier after producer_pos in
  ringbuf doc
- [Low] bpf: ambiguous acquire load placement in ringbuf overwrite-mode
  step 1
- [Low] bpf: ringbuf overwrite-mode doc omits 32-bit wraparound and
  contradicts text
- [Low] bpf: ringbuf overwrite-mode doc omits kernel unsigned long width
  for compat
--

commit ba90197cf2048843c48b15ab7fe496282445b254
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf, docs: Document the overwrite mode of BPF ring buffer

This commit documents the BPF_F_RB_OVERWRITE ring buffer mode, the layout of
the producer page, the consumer read protocol, and BPF_RB_OVERWRITE_POS for
bpf_ringbuf_query().

> diff --git a/Documentation/bpf/ringbuf.rst b/Documentation/bpf/ringbuf.rst
> index a99cd05d79d46..07492d6971ab2 100644
> --- a/Documentation/bpf/ringbuf.rst
> +++ b/Documentation/bpf/ringbuf.rst
[ ... ]
> @@ -204,3 +206,41 @@ buffer. For extreme cases, when BPF program wants mo=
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
Should this clarify that the counters use the kernel's unsigned long width?

In struct bpf_ringbuf, producer_pos, pending_pos, and overwrite_pos are
kernel unsigned long fields.  A 32-bit compat consumer on a 64-bit kernel
using its own unsigned long stride reads pending_pos at offset 8 instead of
overwrite_pos at offset 16 (and the upper 32 bits on big-endian kernels).

[ ... ]

> +1. Read the overwrite position and then the producer position. The secon=
d read
> +   must not be reordered before the first one, so use a load with acquire
> +   semantics or a read barrier. Start at the consumer position, or at the
> +   overwrite position if the producer position is a ring buffer size or =
more
> +   ahead of the consumer position. If the starting position equals the p=
roducer
> +   position, there is nothing to read.

[Severity: Low]
As reported by bot+bpf-ci@kernel.org on v1 [1], is the acquire placement in
step 1 unambiguous enough to prevent producer_pos from reordering before
overwrite_pos?

Because "The second read" is the subject of that sentence, a consumer author
can put acquire semantics only on producer_pos and leave overwrite_pos
relaxed.  On weakly-ordered CPUs such as arm64, load-acquire on the second
read does not stop it from reordering before an earlier relaxed load.

If producer_pos reorders before overwrite_pos, the consumer can observe
overwrite_pos ahead of producer_pos, bypass the equality check, and read a
stale committed header from an unreserved slot that still passes step 4.
Step 1 should specify acquire semantics on the overwrite_pos load (as in
ringbuf_avail_data_sz()) or a read barrier between the two loads.

> +2. Read the record header with acquire semantics and perform the check in
> +   step 4. Use the header's length and flags only if the check passes. T=
he busy
> +   and discard bits mean the same as in a regular ring buffer.

[Severity: Medium]
Does step 1 also need acquire semantics or a read barrier after reading
producer_pos before step 2 reads the record header?

__bpf_ringbuf_reserve() writes hdr->len with BPF_RINGBUF_BUSY_BIT and
publishes the reservation with smp_store_release(&rb->producer_pos, ...).
Step 1 only orders producer_pos after overwrite_pos, leaving producer_pos
relaxed with no trailing read barrier.

Because step 2 derives the header address from consumer_pos or
overwrite_pos, only a control dependency separates it from producer_pos.
On arm64, step 2 can speculatively load stale hdr->len bytes without
BPF_RINGBUF_BUSY_BIT, pass step 4, and read uncommitted or out-of-bounds
data.

Specifying an acquire load on producer_pos (matching ringbuf_process_ring()
in tools/lib/bpf/ringbuf.c) or a read barrier before step 2 would close this
gap.

> +3. Read or copy the record data, without using it yet.
> +4. Issue a read barrier and read the producer position again. If it is l=
ess
> +   than a ring buffer size ahead of the record's position, everything re=
ad
> +   from the record is valid. Otherwise the record may have been overwrit=
ten:
> +   drop what was read and start again from step 1.

[Severity: Low]
Should this section document the 32-bit wraparound limitation and qualify
the earlier claim in "Design and Implementation" that 32-bit counter
wraparound is not a problem?

In overwrite mode, bpf_ringbuf_has_space() skips the consumer_pos bound, so
producer_pos wraps modulo 2^32 after 4 GiB on 32-bit systems.

If a consumer lags by 4 GiB, the modular distance checks in steps 1 and 4
alias back into range.  The consumer can then read arbitrary payload bytes
as a record header and read out of bounds unless it also checks that the
rounded record size does not exceed producer_pos - pos.

[1] https://lore.kernel.org/r/1cdc66100171336f5021638b5b309f3cd5e1852bed647=
573797a73a1f6ced776@mail.kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D3

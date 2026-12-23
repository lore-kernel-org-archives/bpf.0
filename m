Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996253;
	b=uULIqWuPq0WFEhHkWk9pMwFHJGUSzkLiHFw0JMijRiXxAVEmCLRRkFNIszESnoXt4OKf
	 UaS69nVmIODR/XjvVn4xG5u66sQ3gPeawQc0zVByJ7MTtT5M2ytdhrkUZpSDq5y15rvlH
	 QusqyGpGcMA3AkL8K7DMM/onqxS/fUgiBNBEvhjXt9HXyQcMOOtUa1H1yln9NdAx96DKo
	 +7H1WV1G6Q2KAtCTeBUQ2mtjoZL7VG2/Fd/H5tvZCEaDcH46/4fEP5FQrkEBVvKIiS+CX
	 NzMxvSaZLXQkmVlCMntvhQdkSzH7NOXLsyaW5oU4L58tzhoTWBZISfcYez/TnNHh7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YyZmHuHT4FNxwFG1BUNIZORdY6Vbltk9spnbGuN5p84=;
	b=zICsdu5HTXHMOacKaBng4Gzm0vP6Gq3RmvebMPgbIy89/xhx1G67hwHfH2Qmddn0cn+e
	 G28/gNKrUXN6C4vyAsrcXC0vhp4NJAbTP1/2wVI/zNL8HhYHlLps2CBn3O6T8McRElJmv
	 MxqSeINeeaSCO8Shc2HxLAKm7RRwvCkZ3Hjg7JwaaFDZC6aEfNFMYieWMp27KNUFjCrik
	 7Nneyl9a2W3ZMGAMUIGYfQ3pH4OgRqNaO4+FXWED0ItwlGmgg9ELDy2u+2o2WYMriNNp2
	 YCLVHkd1a0FW2aChRnCkUoRKvKsHxntNjye6Xc03Ko8NRVTfR2mRZBpo/AAOZdLq+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiYpeZ5C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7FA606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiYpeZ5C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2234E1F000D9;
	Wed, 23 Dec 2026 03:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996253;
	bh=YyZmHuHT4FNxwFG1BUNIZORdY6Vbltk9spnbGuN5p84=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iiYpeZ5CFCK+mxH+ad0Uc/nwYeeA9SIjl+7QhnrFAk+M5mhkm4oOwqiwRvjS3zi1J
	 FCiprZFDTG05dUNioG868EPwDYLRnJhCzm02BGEbTC6lV7uNW6hbm60EGDzUXNYwl0
	 WtSFc/cMd2pM7QiWsTXK68tLsCiGdhqA3Yahl4QeHDvAOaCeO+U1cxdZS1Lo2f3/M2
	 mhUrAjMDgmqzrKVpFCQlSpu+NjDl5gut5AkWP+bahfFVoEBhegD1nYa/A0997HtdNT
	 izYq6zqt/I7xOkeDRr7/BVCD/0WGjaOr98glc6sEXCfHrB0qLFepXwjG9bv1LJnEPW
	 /yHy9vVJEVV4Q==
Message-ID: <sashiko-outbox-285386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] selftests/bpf: Stop the arena_htab inserts when the
 arena is full
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261223031313.3503536-1-vineet.gupta@linux.dev>
References: <20261223031313.3503536-1-vineet.gupta@linux.dev>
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
Date: Wed, 23 Dec 2026 03:24:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: arena_htab_llvm() fix fails on 16KB/64KB
  PAGE_SIZE kernels
--

commit fc91aba76c912191144c7a03fedee0eb0fd25784
Author: Vineet Gupta <vineet.gupta@linux.dev>

selftests/bpf: Stop the arena_htab inserts when the arena is full

This commit breaks out of the first insertion loop in arena_htab_llvm() in
both arena_htab.c and plain_c_arena_htab.c on the first failed
htab_update_elem() call instead of continuing to 100,000 iterations.

> diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testi=
ng/selftests/bpf/progs/arena_htab.c
> index 80cc14bb1c0f9..5ea8f58250633 100644
> --- a/tools/testing/selftests/bpf/progs/arena_htab.c
> +++ b/tools/testing/selftests/bpf/progs/arena_htab.c
> @@ -34,9 +34,10 @@ int arena_htab_llvm(void *ctx)
>  	cast_kern(htab);
>  	htab_init(htab);
> =20
> -	/* first run. No old elems in the table */
> +	/* first run. No old elems in the table. Stop when the arena is full */
>  	for (i =3D zero; i < 100000 && can_loop; i++) {
> -		htab_update_elem(htab, i, i);
> +		if (htab_update_elem(htab, i, i))
> +			break;
>  		arr[i] =3D i;
>  	}
> =20

[Severity: Medium]
Does stopping on a failed htab_update_elem() still bound the loop on kernels
with 16KB or 64KB pages?

The arena map is sized in pages (max_entries =3D 100), so its element capac=
ity
scales with PAGE_SIZE while struct hashtab_elem stays 32 bytes.  On a 64KB
page kernel (such as arm64 or ppc64le, which both support BPF arena and tim=
ed
may_goto), 100 pages hold over 190,000 elements.

That exceeds the 100,000-iteration bound, so the break is never taken and
bpf_may_goto_slowpath() is still called 4 to 5 times, leaving the test
exposed to -ECANCELED under load.  On 16KB pages, about 45,000 elements fit
before -ENOMEM, which also hits the slow path 4 to 5 times.

The same loop in plain_c_arena_htab.c has the same issue.  Bounding the
element count independently of PAGE_SIZE (or sizing the arena from a fixed
byte budget) would keep the slowpath count bounded across page sizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223031313.3503=
536-1-vineet.gupta@linux.dev?part=3D1

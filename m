Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589515;
	b=vv+2oXOHOUQFPbX5pzH2S6PqkZETMQgWqMxfMLKkYgDEnrwK9+0lFsIMSWkYo84bgchm
	 vvzklmTBCb+5AT4enMFZ2QSlnr8ItnStdBYPfIiv9t7Aez2uqAg6RzIc8BbQ3h746c/sP
	 uik2AVOdR5trFMzBzqZV9WymPFiT0YyxNCSkIYNK7k/kWKdb6nF49NmFrPgns7hqPqlD/
	 iBoK3YUXGGVx4dWk41rF2ttpEBwY7urv/pzwLEijIIqdf+HnjhKmCidPp32M2pdM2ls0N
	 UKobHEvxjoSlL68zxb/e7GaH+w9yRrrIkHTyZHmfpRhaGW8AT+2BBKuemZWV1w5zJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3bXmd79o9M86JqCQNvKsJLsX5DoqvdohbSwGRX1MQg4=;
	b=POWxzpec3nR0dClc/Y1qwBAZLuIN2y+FbzoXTkFgfAYHFf4VPLTBM3txJLPHVAXVIYPk
	 8S/hltSGPmf6jGVt34v2DhVbm7oK2uGvvOGparmZfWz+CBhUlFGg8tOIJXNfYBgdifVRG
	 YJIKUP7iSsXyXXW6I86IkBc6m/UafHWgwhzsDfjtQII0rNv6m2T9E4nKFpAwdUK9DynIl
	 ClrXmveGSjIz+VFKFZ44Sgy5KAWHNnyKhSrU+ZxNZnQgx9ce6IUOgiU8iiMPFQ6I3h/MZ
	 kB8pTMeNhCpaUbtXmJwuGrqp7qdl1JPP5H/0hnS4/OzShtf/Qt2be9F7To6br3wj+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLB4Lq2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7228B606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLB4Lq2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76EC1F000D9;
	Wed, 30 Dec 2026 00:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589515;
	bh=3bXmd79o9M86JqCQNvKsJLsX5DoqvdohbSwGRX1MQg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dLB4Lq2SHW5sdoeHqGz6pZ7SqiWZAW/odZKzSdlfCBP5XoMhAKtIyDANw5hdn0eL+
	 r6A8Az3qC0pSqqJ9rArRmJlPQFXHqojpZCf09RNcIIH1GdXG2KzU/p5yzPqdqauKce
	 snEQcFmlo8YC1OQrMw2cHOlRtEYn05+jyXcoOzBqtAjNNQ1XD83ZUyPh7WQ5X97Wam
	 8gze6us/kER8EuiZaHgq8o5MNZn+R20XpRUlnG+d8Fs5h63LxAqQBxj7GLYwa81ALm
	 MV/xpZxWCgUDmGGqI+cfIVT4IF7LF2BR+LbFllusNyRO7FwT7xPd5IiCqHfrzJU+tn
	 bPR/WkMqe2hlg==
Message-ID: <sashiko-outbox-292186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, x86_32: Do not increment tailcall count when
 prog is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: x86@kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261230000301.1772995-1-utkuerol71@gmail.com>
References: <20261230000301.1772995-1-utkuerol71@gmail.com>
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
Date: Wed, 30 Dec 2026 00:11:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: stale header pseudocode comment above emit_bpf_tail_call()
--

commit 4de1d96305d3bc695043d129c1f5efe71e0845c5
Author: Utku Erol <utkuerol71@gmail.com>

bpf, x86_32: Do not increment tailcall count when prog is NULL

This commit moves the tail_call_cnt increment and stack store in
emit_bpf_tail_call() to after the prog =3D=3D NULL check so that tail calls
to empty prog array slots do not consume the tail call limit.

> diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
> index 852baf2e4db4d..0bccc9776a43c 100644
> --- a/arch/x86/net/bpf_jit_comp32.c
> +++ b/arch/x86/net/bpf_jit_comp32.c
> @@ -1323,7 +1323,7 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
>  	EMIT2(IA32_JBE, jmp_label(jmp_label1, 2));
> =20
>  	/*
> -	 * if (tail_call_cnt++ >=3D MAX_TAIL_CALL_CNT)
> +	 * if (tail_call_cnt >=3D MAX_TAIL_CALL_CNT)
>  	 *     goto out;
>  	 */

[Severity: Low]
Should the pseudocode comment above emit_bpf_tail_call() also be updated
to match the new ordering?  It still shows
"if (++tail_call_cnt > MAX_TAIL_CALL_CNT)" before the prog =3D=3D NULL chec=
k,
which now contradicts the emitted code.

Updating it to check tail_call_cnt >=3D MAX_TAIL_CALL_CNT before the lookup
and increment tail_call_cnt after the NULL check keeps the comment
accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230000301.1772=
995-1-utkuerol71@gmail.com?part=3D1

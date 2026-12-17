Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500000;
	b=ltQkZ4YS9lSez5qpJ7HNN+6DxlcGoYME8TzaxQ+5OsnWmzFs8id06oFHQjHeWw9lDgaw
	 cOPwC3lrznMEhY+4AUvH8SPvg2cNPxhq6Q/Y2wDxqIA9g7lNrHmbZbNpu4YHoIx6tBWNk
	 uGRXhhfhmaRD/h50DYtijm1B5TjXToXlEV5EFemNJV+JzFDT0l9lLYcad97ymwjnUe2ES
	 y4y7EJl9a0iKWNLnjtZXFBWGjdE5YSW2IGHnIG2nzgy6H7tIekOf85mEh5R7MMQ6VG+qN
	 94hsTOmVsQO6bJ6eCRqvXBA33cpVJAhnYzC6gh1vmGsaJ+F0nuiYQaXLJ9Us3BPg+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500000;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V0t3TOjS2ku8VEe4sQsrA9tmhX/fnz9d4exX2tqOWKw=;
	b=Yj8LkPsm/uvRUL3fTN168TkdCvoXEgPqjvxQ/zYVL1pML3fnjekotTx89SXR4EFtNfm7
	 x6ex53+BvF5+DOt+yg63GqeFAIaYyN67/mJQJppSHhbidN6W25Tc7kpsAyl8aufBld/Oa
	 ywKhpzxeKSS73FsjgmCaidb3jgZNpME0AaICvWL/49Z+sKI8G+JI8ps5nA9T6ozIZmYt8
	 kc1FUknuh4mwbsSYHNjfuprGnJQgqNN/vx1DSSo9QXlfTOKf2uIu6Svyd1yVwGqEnnl+D
	 XSONopyLHjLcHJFxF3Hi5UGWuXuQDlRhKoGlns8jW3MbCuhaV/hyqYRzqSZWUGcZcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUDPVDtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751DB606A336
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUDPVDtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EC51F0156C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500000;
	bh=V0t3TOjS2ku8VEe4sQsrA9tmhX/fnz9d4exX2tqOWKw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fUDPVDtGe3gUHzn/mfN3DHIwSbISE/Dcd4vZFzvI9Nseu873K7V4WBm1ApS8XHR7U
	 j+7nyGJjTtAlRvAsaeHxPZVBDtvuCIq9KdZwUFLNXJf9h/qUyvRmMbaJWpN9Ug8gEv
	 9LWQhaU9iNbYeUAld0gwe4BKrAhoaOr5UqWtbj8ztwRj+mvFBxNjry8JYP0+odypJ2
	 WzQ32r9LtGHHDrdsd3ZDS0ADW7qWSdQhg0MIo2NXTWu+ZVritKzVNiJRkF+diu0Ekf
	 PBbJvhdZpinVMSaZFrxfmSI/O26myAMnwFfWgAobAtKwVG7iIpRSM9GsrwDX0CYsbq
	 8ldtNaTJDc+3g==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5578d07096so151339366b.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:33:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHUyNTK2tNlkQNdV67G9ngBoqWuWes4T48M5UhiVfmURhmfDE5XzqYfYCKyJf9gvibmPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFniZii91gMSomTj0uh+5RXsretvQ9Dgw2JaY+H2Vk4ECoLOzk8
	ghv0Mo+SuzDVt22raIRh/it9T5Gf+dClkC44CMLVcX3s9CZlBs0Mnc/lCaArzGORmzlBTSTcocq
	fUFWMGZ0c4cHmI2T8gq7xYpN8zRKHfJY=
X-Received: by 2002:a17:907:2dab:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c56a36fbfabmr89979066b.18.1797499999024; Thu, 17 Dec 2026
 01:33:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123043907.20225-1-yangtiezhu@loongson.cn> <20261204065654.13835-1-dongtai.guo@linux.dev>
In-Reply-To: <20261204065654.13835-1-dongtai.guo@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:33:06 +0800
X-Gmail-Original-Message-ID: <CAAhV-H57F_yULLYvVLcogQJ3jk6cSO9L_h6B=E7Ze1c_1=BuKg@mail.gmail.com>
X-Gm-Features: Aa3M54pxM7DLplgC1n4ifTWdKb1nNPzF7b109osvtWBSsQIXr-g3jPgYyzOfIyc
Message-ID: <CAAhV-H57F_yULLYvVLcogQJ3jk6cSO9L_h6B=E7Ze1c_1=BuKg@mail.gmail.com>
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array,
 indirect jumps and calls
To: George Guo <dongtai.guo@linux.dev>
Cc: yangtiezhu@loongson.cn, hengqi.chen@gmail.com, loongarch@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Guo <guodongtai@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:57=E2=80=AFPM George Guo <dongtai.guo@linux.dev> w=
rote:
>
> On 2026/11/23 12:39, Tiezhu Yang wrote:
> > Tested with the series of BPF selftests, here are the test results:
> >
> > $ sudo ./test_progs -t bpf_insn_array | tail -1
> > Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
> >
> > $ sudo ./test_progs-cpuv4 -t gotox | tail -1
> > Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
> >
> > $ sudo ./test_progs -t callx | tail -1
> > Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED
>
> Tested the whole series on Loongson-3C6000. These tests are skipped on
> LoongArch upstream, so I added LoongArch to the arch checks in
> bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
> verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:
>
>   $ sudo ./test_progs -t bpf_insn_array | tail -1
>   Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>
>   $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
>   $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
> With CONFIG_ARCH_STRICT_ALIGN=3Dn:
>
>   $ sudo ./test_progs -t callx | tail -1
>   Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED
>
> With CONFIG_ARCH_STRICT_ALIGN=3Dy:
>
>   $ sudo ./test_progs -t callx | tail -1
>   Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED
>
> The only failure with CONFIG_ARCH_STRICT_ALIGN=3Dy is
> verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
> related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
> then, so the verifier checks alignment strictly. The program is still
> rejected as expected, but by the alignment check first:
>
>   misaligned value access off 352+4 size 8
>
> instead of the message the test looks for:
>
>   read of 8 bytes at offset
>
> Reviewed-by: George Guo <guodongtai@kylinos.cn>
> Tested-by: George Guo <guodongtai@kylinos.cn>
Applied, thanks.

Huacai

>
> Thanks,
> George

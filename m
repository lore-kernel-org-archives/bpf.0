Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141440;
	b=t/PKUXcx7/pweB+oMnMESG+rXXdYSPeMZQXsXDt36m0YpRpWAD7B//j4Z5KtM8+CGwzW
	 pfjhpZUaSqzI35ypvrqI5mvI8g4XdP8rnz+E7P0DAwkFARANoaMPrMe7ardBoMXkQ265N
	 YHtREtHGaaDTdjraclmphDhjbGWSKkLAAi1uYe947FZebBaxrC76eOo02ya3QKNl7cSA/
	 9fDXO7QTKOIFSFVkLyq53lkaDmlCQRb+qxJ5fvsAF8q8yaxuJ7aa6KEmbdODf3nOtlUk+
	 3SfJbyQKMeGsgiK0jawMlfXJ/HLcjj64m8K/nzEoMDfGryYIK/BqJhnxdwHyPQGHRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
	b=nV3Q02YqE/TiUjdemEb04ZThwQbQqeNdFLFO/Yaa8+zSamgd2LTABnaYSwKaET+7I7PU
	 MvnOlGFf570oA38Wp9/bv2PKqdkQo0Kie2hb9rBXrTJyI+U545/9SLVM9ElX0Xo8RRYX5
	 5rUl3dD3yrcBFA+C1PGdqu0xtBJXEE04SIwD7hvZ0wTOQMiDC5w3ifNgS3IXOybo4RXRJ
	 dJU38TLigU63oTckaMg0ajAFWsJ2bjQKrzN2mQnMEFzEJRxh0dvKT4ueKrkefDAk4f3Ar
	 /14LjFA78CDkSJQRRkZiOnBfMFoBcUZFfhOCKKv1sE3a8rBv4Acdi0WCQVAPQM2RqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FZDsDaaP;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BC8606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FZDsDaaP
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so15536549a12.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796141438; x=1796746238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
        b=FZDsDaaPWzbW3WhAoOa5ASfQgPz4gHjTjAvoJ38f4QPKNckrlSb9+MQWNWq/wubg/+
         A+fDnaftkMCcm6sL++EF2cfb/6f7fHs62ss3aM+n4mdvK94MJLSWIyYF/qh8EpoREPI2
         xXMSmsyUGWo5hHHlpf5Cjq8sEVni3uSGltPEAH9H069C4KEIqJw3FQJI8Ss8TqR0YOWF
         +FR7FkXEcduPIfcNxSsJcYpf5akNJ3x5LT/Sk8xTQW13whyLX1Gg1S9udLFqA+8vT5TG
         PzbTVvNB05E03t168VHobPwv8/17BjEXSfSpQcTnvvGhJzSJuj3XJ0kJlgkOAz+AmbLj
         t+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141438; x=1796746238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
        b=2GRRex73J8ZeiFdxQ9VGo6PlTZUBKu1in8sCUc6aTyO9nDph7wDruDzO6ITnNEwzAQ
         tQMh2uZtrjqXz+HioFZIlaJf5wlTQzEdo8XAeWCnc9I5yfKPTT68xLN8E+nUIHynG0Ur
         YpAeHPRUyJQV8K+gn+BpdW4xLmBK+GpfaY8Md3C+VNSSJ7JCDnULR5HvNylS47DnwNEy
         bZhh0KcucxbmRgymd94IhAm5J1SUFUVQOrvrSBpBSTfQ13ITcPX+26hmofa9iGN0oHGj
         5Rlau666fXkkYEJDfOnD114jepSiV4QNRg9XnImiTEXm2hex/gkAcHqjyPu+sN3z05Jh
         AvcA==
X-Forwarded-Encrypted: i=1; AL+hErGX3kF0TOC9rFNhW0tzeua0Iep+PYpt0KccruNW6WzvV1HveJWrzu/U4xaKgYlnuIO8+ys=@vger.kernel.org
X-Gm-Message-State: APuU4Z++KqwrB0Ag1WBm3N0FbTW1EWY+TmWNz3Y5A/4ezLtIBCo3JQzQ
	hxGlIvCSj8MX2j5DrbwSk2TiRCon8B2B45fnbt49beMyylZCc1C+Q6vmdXL4xVZofgG9UMnT8Gm
	+42KtcMc=
X-Gm-Gg: AZFdTZcQk2wQhcjmW5oFUrt1vbQcBEAMx8C6B0Byp2DtX9NxMgK9luBqjM2j+s1lfoJ
	N4AJuNmhMI+Wa0rxYA6EsRm0vDY5jut3Rtcq3MwtkQqO0Gb+T0LP6Iqp3OfWV1HLMsjEU1CPQrq
	6XQi++GQ19Cklec7EHO0M6l01XsJmhabBpfFlcpZTHU/HQdQfKcj6kleTfnh2amCEP1DlCZocn1
	0p2XiXtm3f+QOOPmLCr893H0vRjrP9SfZouPJGBxPCYJcx5CWi+sM5WTfnKyTz9XeePaurSnX3q
	AhQBpj8d5hEfvyG+tEVTw2cj7Rnl5nFB8W2yOaEh154hoq+/3+BexzRVjwf86kgPZC64orx+B9t
	3eU4emGdGIfiNXXj1l9pFQdvM4HGl7O5li/sw5BoW3lUnRo8GzhdQDQLp2247VJS8rIUQ8HngPZ
	PIM6PzbUiomJjruUPc1rQ8UO3al04uTu9h3jWwXRJ25P956JPouxiwrLSik5ds5zjm1ATE4imDU
	lxyCMGA5rCotD8KCbuZ0H9HC/zDL/SpPEHrBT43VEYuwZCCF3CfhVX03/RJN7e4TvfPD5FphKZB
	qcuIPDLcuq5TbDotRkQPXEDDpl3R5QJ1TiXBWXY/UqEI3oZGDxi/y+XujxSbWa5P3ayeF9GYAlX
	KJRWuMbkvmKGcMh4YoVa3NVLoOswCrCrMQaL8PqWRLaQEMh/tYoZLahXe5sPeh0Q=
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr99816461f8f.7.1796141102295;
        Tue, 01 Dec 2026 08:05:02 -0800 (PST)
Received: from ?IPV6:2003:fe:ff05:c900:ea9c:25ff:fe6d:4397? (p200300feff05c900ea9c25fffe6d4397.dip0.t-ipconnect.de. [2003:fe:ff05:c900:ea9c:25ff:fe6d:4397])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm60412749f8f.46.2026.12.01.08.05.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:05:01 -0800 (PST)
Message-ID: <3585827c-eb4b-49ed-9a5f-317586d227aa@lukasstockner.de>
Date: Tue, 1 Dec 2026 17:05:01 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] powerpc32/bpf: don't fold MOV into instructions that
 use dst_reg
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Hari Bathini <hbathini@linux.ibm.com>, bpf@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
Cc: Naveen N Rao <naveen@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
References: <20261122194205.218543-1-lukas@lukasstockner.de>
 <20261122194205.218543-5-lukas@lukasstockner.de>
 <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Content-Language: en-US
From: Lukas Stockner <lukas@lukasstockner.de>
In-Reply-To: <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 11/28/26 7:32 PM, Christophe Leroy (CS GROUP) wrote:
> 
> I think you should do that instead:
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index bfdc50740da8..a2ec60f2f5da 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -355,6 +355,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>              insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
>              src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>              src2_reg_h = src2_reg - 1;
> +            if (src_reg == dst_reg) {
> +                src_reg = src2_reg;
> +                src_reg_h = src2_reg_h;
> +            }
>              ctx->idx = addrs[i - 1] / 4;
>          }

Good point, that's actually all it takes to handle this correctly (assuming everything else
correctly handles src_reg2 etc, more on that below).

>>
>> In particular, this also happens for zero-extension MOVs inserted by the
>> verifier, where "r2 = r1; w2 = w2" becomes just "w2 = w2", so the actual
>> assignment is skipped.
> 
> What is w2 ?
> 
> Are you talking about the zero extension added by commit 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests") ? Maybe I missed something in that commit which was after commit 19daf0aef84f.
> 
> Or you are just talking about the /* special mov32 for zext */ ? This one is normally skipped by insn[i - 1].imm != 1
w2 here is notation for the lower half of r2, so "w2 = w2" is supposed to be the special zext mov32, yes.
insn[i - 1].imm != 1 only checks the first instruction (always mov), the case that crashed for us
was a regular mov (imm == 0) followed by a zext mov32.

> 
> What about that instead:
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index bfdc50740da8..842498efa414 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -352,9 +352,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>          if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
>              (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
>              BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
> -            insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
> +            insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
> +            !insn[i - 1].off) {
>              src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>              src2_reg_h = src2_reg - 1;
> +            if (src_reg == dst_reg) {
> +                src_reg = src2_reg;
> +                src_reg_h = src2_reg_h;
> +            }
>              ctx->idx = addrs[i - 1] / 4;
>          }

Looks good, but it also needs a bunch of extra fixes because some of the code below
doesn't use src2_reg correctly. For the zext mov32 case, it only zeroes dst_reg_h,
so if dst_reg != src2_reg due to folding, the actual move is dropped).

The review bot above also flagged more cases (and a jump corner case), so I'll
follow up with a v2 series that has all these fixes.

Thanks for the review!

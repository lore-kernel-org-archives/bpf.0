Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798833671;
	b=VBtlHLRUPse11mf+io8gSVgIYzIPoTh2wBMMWMgkLmaNj23ZWJSjm4156JBnsxepIy7M
	 Io4BRYe+pOmOzv0EFo+MoGUmLCJuXqiljombI3qZKKRnDkUs77cDfoyNRDXEYciFBfL+Y
	 KzS3gVjPyN1RgXdZQ97ja/BnFqtruNlVAwMs4z9HAnhAOUmB1vqahsncJU4JDcMRow5QZ
	 2cgoi+Sp0Hgn24Pk1aV1OI+JcQYR5iG9q1uLnQiHiiUVfWrxO6bbUPrcXYfPmuEqfVKTl
	 IIhn0v2DvaMUDa07QoAqk3v2TblU3bmGp9NRAdHGoWnisWZQG8gngdXNSsALDY2F1bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
	b=lFVhHosySH1SYbf4DqLql60Bg2fSCA2XaOcqkWl2gjoBZRhD/hveCPd+Ukj9yKK/cbUP
	 IA6JZ0A9xw4OW1XZy6deV8vNhAPRw/fitzKEMJTRhsE8f6Z3YbKGgttPrlb4oyS8ZBAIp
	 H20QBIy9oqYsURkTxxGa+1omr032/v+z2K31Y3pYvJRAjod2hC2UOsQYxw057djD8WlcU
	 oScWd7mZRN+NtG6DKfEWfEak8oGtOI0Eebzt1iol0s4EQ9sSWsJGNugyt6BmmBd6nr5Dg
	 Ya1ILtffVhyrOUkAQ3/nodUPClu+JSR9nrystEDRB9fJca7JhvWx7iJqBBvw37LLvng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=Aqw3Mimq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F416C606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 20:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F416C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=Aqw3Mimq
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so4838208e0c.3
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 12:01:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833670; cv=none;
        d=google.com; s=arc-20260327;
        b=BNdFeeWkrU/bfgWHTVQRuwPT/mRqyCKwKbvwPp1pw/mA/cfMHd/AY3dSbVz9MFBk5q
         tHi6v9Xv4guEM2eNRQK1agflp1JFXVyLj6DgtkHMBh1DoxBCv4Q4ajEXCxuNauarhuRU
         1PuMr42Np5qxpJbc4pMzBbQ+Io2OAZMJQyRiRvySS8j23PKDlAk3dTrjlWLASiTbNJi+
         FHusyvp8VmmPBanCMhWab14Mri5m0Dm+WzvG84iCqiP03G1spuXwqiEkC5+5y+tNMSdi
         UyKnIe4m72XTwIkvo+5KQ81l6FcKJ5XcBHIEyq4axB1EEklk//N7V3QSmWeBqrMVwflI
         RLDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        fh=KK75FKwUItEhM/lj+fT9J+HRIPq5JnMnXcXcRX7KYns=;
        b=GH0A7zweD0z1zSwuQLcC1iDv1ogT5esiYsEyqaNm3HbUimzfYKNEVMazY1/RvngPAF
         V/1VZrGeTBdpD5Qvu/4McJic6OWrS0crTyOLQ41UIfFB+VdYjOvWlpv9M3sI1y/leGls
         SP+l7oXw0ZdhQKfafCF2qm8Cv81z7wa8+XVx2qKN8JJmu7PpNLjEhQAlmcrJTy2gzFM0
         QNlAaHc+R6aY90l/1uRVy8U+G+SPWrJXPdXXbLuHvOHOnPkknG91zrhH1QCts4k7vG0z
         62Gjg0q0WymqsTIs+a3taxSdTR2XeI85f04UbtJQktzZLGx+uFoAz3inVljRzV/lKl9W
         ocQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833670; x=1799438470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        b=Aqw3Mimqgqu7ME7UkXoPvgVS9FZzGd4RJKS0HoEDdHEnjbLMxRRnZ8EjtLmvrUqlor
         yISQbg8jNuCPnPP7WCF9ogNDhOY68/q+tyxems3rXsTeyomyjpRjBGEVcKF7NxYKySmH
         79WSmCyKaz1JOLiB0zjTcpx5zUu7QxT2UnwqQHjqfw2Mw471s2YSOLtwdhoHLgndcQlr
         hCuhnwh3fCeE5lnozZO31C8zQLcYBQxx3IenSTM7OWLvunDNqj7ZonjrsR9qkn+T4AC+
         9UB3U3jV/C0Fk1lvA3Zs0auKVGu+GNf+Fwo1+e55rQevpVAGfVbOFXi1n7FyxxaTz8MB
         4bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833670; x=1799438470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        b=E8+EUlZTe7AznwLHQQB8XtZBo7cUV3HXJ8Iw4pZ1fDGzXmYi/xS8ogXhgm54Sea0u+
         ucVx3u10LWwVZjRc0azCz3k68/84ABtKgT8rfAamqeHw14OY3Q2zZ5hIFfRZSxsuSWDo
         /55WUTExCXvsrXWoy63kptaSEFWw8JrditwkA75KG18KstlPx/Z9VWVX3tq7jMta3BaX
         h63hrRcDDaWWLe+F14PVRTcWEipK9EzqMXbxnotyM6s/tdPLV/smK6siGe7olJBaI2ka
         8D9EGYGvyGWsIU84rntW5FTxyXSaRmlpA/y6FfyOlaV/EeFuQeqpv3RTP8dObP5KreEG
         3VeQ==
X-Forwarded-Encrypted: i=1; AL+hErH2oWhE9M2Cd/cukinLshGyVe/mIFKDyq56/FmHP7SHsTZWUvQfgfJdd2ubKjW97alVQKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVxqqWrqyWRT5+o6r1/1Ki691X8MXVGnKpdtrc8BMYQA51BwO6
	vLDUlu3JG/DvFC2xRJgRy4QEvvOB39zn8P5Qnqe/g8DQADW4sjTYw5geVenLAsDNw99rJ+lGrNN
	bB2pZFKzHYGIFTBBLpUqd0ImFhobdC76tSh8Vy/7J6w==
X-Gm-Gg: AZFdTZfu7rEf8XIT3F07GfzaKkGe0lTTndMonMwSq4pvhDInra6Ul2VMDkHzCpstG+T
	KHh7T4tVA782yYh5eCl4OAoURV2ABhp8zdGKVdjYbCO5j0BPRGZTE9mBwd+xBYeyLagZQ8Mq7uO
	8Z7GCZfb0O/F7hVowwd8J0nnBmt+ic8wUm05ycssBEyrm7gru2o3N3HNupNJaZz0ZWMN8VqQ6Yf
	kvrl8d/VI1eluLWkiMybCvHa41SxMFJPqAUwsVlV9h4Xd24arvVWYrjRMr/cpVqFcJ3m18DcGIZ
	WOJzVJaIbVy5xWgAYPncdA/+LNwbg1/OdqNe45BCZNPBrudFnbsRaLp/kdJX+0JvJ5NGKLC9ZtD
	IsHonqqp7+ZQc+XnwVlrYST4edFr2zqek2hzvuaoUAMqXcz2TR+kZS3r3JQ==
X-Received: by 2002:a05:6122:6603:b0:5f3:5bf8:74f4 with SMTP id
 71dfb90a1353d-5f35bf8760cmr1447179e0c.23.1798833669941; Fri, 01 Jan 2027
 12:01:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-4-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:00:59 +0100
X-Gm-Features: Aa3M54pMFq_COLOFhvHDR881n8XoSbcoQ9J11en9JoOHHGRuCIIqH8J1tcWY9X8
Message-ID: <CAM1=_QSP_67tW-oAQ0ewU5KA9PMz08Zo0KX8K+t_Hk=tXW1ndw@mail.gmail.com>
Subject: Re: [PATCH bpf 3/3] bpf, mips: Do not write to HI/LO right after mfhi
 and mflo
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:02=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:

> +/* Two instructions between a read of HI/LO and a write, if ISA mandates=
 it */
> +static inline void emit_hilo_delay(struct jit_context *ctx)
> +{
> +       if (!cpu_has_mips_r) {
> +               emit(ctx, nop);
> +               emit(ctx, nop);
> +       }
> +}
> +
>  /*
>   * Mark a BPF register as accessed, it needs to be
>   * initialized by the program if expected, e.g. FP.
> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 8f3c556c1252..94a8a34e5d1b 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -511,6 +511,7 @@ static void emit_mul_i64(struct jit_context *ctx, con=
st u8 dst[], s32 imm)
>                 } else {
>                         emit(ctx, multu, hi(dst), src);
>                         emit(ctx, mflo, hi(dst));
> +                       emit_hilo_delay(ctx);
>                 }
>
>                 /* hi(dst) =3D hi(dst) - lo(dst) */
> @@ -526,6 +527,7 @@ static void emit_mul_i64(struct jit_context *ctx, con=
st u8 dst[], s32 imm)
>                         emit(ctx, multu, lo(dst), src);
>                         emit(ctx, mflo, lo(dst));
>                         emit(ctx, mfhi, tmp);
> +                       emit_hilo_delay(ctx);

A single nop is sufficient here, since the addu before the next multu
fills one hazard slot.

The two-nop helper is correct, but perhaps emit_hilo_delay() could
emit a single nop. Then callers can invoke it as needed. This would
allow existing instructions to fill the hazard slots and save up to
two nops in each 64-bit multiply sequence.

>                 }
>
>                 /* hi(dst) +=3D tmp */
> @@ -548,6 +550,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>         } else {
>                 emit(ctx, multu, hi(dst), lo(src));
>                 emit(ctx, mflo, acc);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* tmp =3D lo(dst) * hi(src) */
> @@ -556,6 +559,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>         } else {
>                 emit(ctx, multu, lo(dst), hi(src));
>                 emit(ctx, mflo, tmp);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* acc +=3D tmp */
> @@ -570,6 +574,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>                 emit(ctx, multu, lo(dst), lo(src));
>                 emit(ctx, mflo, lo(dst));
>                 emit(ctx, mfhi, tmp);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* hi(dst) =3D acc + tmp */

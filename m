Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845829;
	b=Zf4PrAsh0b3eQDAPPSfxzwiQfb/TugdqGrUge++8wVbpzE79/vgPwUo7hYFH02N6hqSS
	 LadiqWz0VXOXLtrD/UuUfzToIPFJ4jYoJ6oal1PRQieV+F1q8MkNgxUmjLs3n1hO0A1v6
	 QXGJZD5RzJ2FujMhm3YVzsznM6EtS/fXQCiT/eaYg6ILS9btOCcWGT8NMPlQNpENaKLIR
	 osYirfY8VSQ4M1ehsp4bAe1uorVK3suDHK/fC1YtNKeBPXAPq1/ree/K1VW1wZ4BarAxV
	 MQGoHsFK0f0aazEU4cu0671+QZVz4KAcSCy+1pWPspfsQzAILzM0AXiLo3l8xmd2qUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
	b=bWca+ZL9rDmnLIZrt3F46gi1HmSBOKubGY3ZCHDyl3DnsE1hBpK9YAa3NQgCaFbqFwR2
	 IBtmIRtpKnwZiXJTWD82/iEPE96YZNh2hC5n0Gp4MxeWL5YC8iNCtUC8BcPELO73Mvw1l
	 EZ3Yt0hsavr3lqTI7/0jOflxH45ExyOMXmB+KQbqF5QlOV2uDM0v4lI8kKuGHguh1m0Sp
	 wOmrfeBiD2TdPRgYVv2sTxtFZMSCJoG2GrafgwyAoenx7UKVxqZIghLr3BFkwRSqZcwTU
	 iHid6Ao8WqJD9/I2YvTO1P2YQCv66Oi4glUmcu/fHH2Kw9r1Yw9jRpgpJU3Ef+lpHiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2509F606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 23:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2509F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so3108233e0c.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 15:23:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845828; cv=none;
        d=google.com; s=arc-20260327;
        b=K9pXwFeaf+djAkPAEob5fkK0OKr3SMTNQiuIjyAPNqRQVoaJfKgD+1U8EBiGE0ic2f
         GjksiTE+RFApnquQnSHqrd2Li24kExuo7oWTuVPtfdHMiEdFiQPG/4w4JJ2E0hDK1tHp
         01Wqeiucx//Lm49ngV0Bx3SAU1HtO2NZLSMrowkGWiUN1YVUsIyFjGLbbREcmHUftxp/
         /LUF3+5bk9FRK+yQQszovuoY/6TpvLluCfkJ3uRqOoLbiNrcO3LDU3bJUrSlG1NWFCkK
         GPrxBVmvZM5g7QwK8sC6/6OTf9Mvv4yB0g5ac0AXe2Sfhmo6d0IT/MuDJPacEY2NeXp/
         gn3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        fh=9XXCYUyXcMd6VWjtBgcN0usZgrvpGj97bTVvD745ISA=;
        b=RLDYvqYu90PNGUfn2ngXV6JO2pqQm1WZ0CzR4DGCOo9f5iDVMRvhDC+1KNhe3Xh+Nt
         ktKcceoi+RkyLpnBHILLjCK/s4D+tZFt0VfiRcxLi0IijEZW8icIGx8Zo9q4mrixvif9
         mmfyoKcu3lPLr7nOOa+kwUg5kXTkHsq9ZbH5DOkE4I+D9XSy8nhcOAQ+Rw/HHervKJZP
         l15rkAHclQyBtYqlpB5HlkGaRGOvDKZ2p6OVGhiJxfKK6XwLjCUhlQyzxDwuyrmMYusx
         OTZqwDOTvdFdugiAa0985aQZKj0bCjXWjTgy1k1Bd5cLDfEgMamEih3OBfzl78RR9Iev
         +t/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845828; x=1799450628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=mnI8UYEg0kfba5CxykGt+V5OYBT6A0zTGahkeTaKJPIqiHZIc1peZVmmoKYS4TTlYu
         OkZK5K67KzwlLrNulwwE0ju6Xq6NHOI6fyVM8ZzVt+uG84qtXYxE3opNxQ2zyWmTRfvM
         jMPYEmOy7roWXmYcYYkrkScSXGyV6wUVhVQtFITAUttSLf3e7CsBnywa9zvpy2PUWBll
         mXn3vyZOQxPPsjryOBptbZOeOUwQGlp+RnwwzFPwRiKnjPjYyNEVL6JK2NXwyU6rPmXE
         DCM1j2V/7MwJm8kXjqFOuMo06iR/AbFweE4kUES6GYgTK+zJa+7Jg95ExDlcEp7Qd+lV
         MFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845828; x=1799450628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=Ah56AZGKSu6nfbxvDczk6t3jlNp3ri/ytgcUlNvz5IpR/hiaQFrcIZfX2sJb+EBZ58
         ZKAN0eaD7SuoMJG5PPC19IJG3R1l1DF/S7wMgQYuf3SzfDMYtp4UwQmGYk2cM386Lie8
         F4gVE12DK7s5kRUySCkt/looh7z8+PWpruDmF0JLHaxkryMj8satAEcshnji0jjupe8L
         7lnosaeJauJbIECzp2BK+weDpYVm96SVBIyrOwo3GiJ8rs4YtyqPCa4GS7Ut+ejDQ3CE
         moe6ZWsYk2a6h4YgF3NO8XqOlLgRUvyVqF/6QUsofMldYslbDujD8DJK+2upATQzcdtA
         T4kg==
X-Forwarded-Encrypted: i=1; AL+hErFtE+C/PuAhDI/yWs7ENB/P1EVAmRqyknblhSOJQXmnKVtOZJzK0O2vgU2lVBdrbkXHiN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFewGTuRr3qKcfjf4xG7dVD3U3bI0VXGBEBJ9b033aZesufWCr2
	Y8T/CBX6Vv7p2YF7jIXKX8VwrrAC/riWlZSI7figbdVnf4azTo2R9ETQXBFXsLhLJstHd7hhXcU
	uF11ani/n5Fof4AaO3a1ICtowwXbyiPMOfRCCWQ8ANw==
X-Gm-Gg: AZFdTZcMaZlXkqVjV7qtsU7KQuzxkAEXTgNew3GHD3hlPbE1Yv7tvkKSlrSIhB0JCKJ
	VmltNVBOO5l8u2Du3RoKl1ZkD2xPzDf1xYV7h7U9hfjScd8c45dEuntjf1vTCAO0j/vgIGfz1bO
	6GeTdW5F83anlH0doQy2iUOhUd5TfL1MKhbF8R68Cfme9DxHffq4XOxf+kjNt0HdAFVq51a9DsM
	83h5Tljff4dPKQSRPcA6XGobsexbQHxw0mp4JJjMod+Lh5/JLDv1Ms3qE34LMH1ihn0p2Moa53m
	DwfDDjeb4uJVE2oDEFWfc6LVlktS8FqZhJ1uGYLwbgtxwbEPI6safbE0GFhBd7dtJ1O5c6GX8VX
	dgrBD0lc+LfyaFhdVnMMKwDFu1bsIBDJD5J4xG0CVA2+qDcMI8mgrfZjZjA==
X-Received: by 2002:a05:6102:2909:b0:7db:2009:e9c7 with SMTP id
 ada2fe7eead31-7ddbffe48a4mr8827593137.9.1798845827944; Fri, 01 Jan 2027
 15:23:47 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-2-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-2-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:23:37 +0100
X-Gm-Features: Aa3M54pnMMp0jl4exeVlQyoF7nYUs8-s5FnC3AlqhYcZkL9cuqi7HSfbxlb-oyk
Message-ID: <CAM1=_QQTkysHVjj5mtc08uYRKc8CNMNHbmqikp+70ue5FMT_ww@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register
 on MIPS32
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_shift_r64() writes the low word of dst before the last use of the
> shift count. When dst and src are the same register and the count is less
> than 32, the count is overwritten and the high word is shifted by a wrong
> amount. For example, r1 >>=3D r1 with r1 =3D 0xffffffff80000001 gives
> 0xffffffffc0000000 instead of 0x7fffffffc0000000.
>
> Copy the count to a temporary register in that case.

The example involving r1 is confusing. What exactly is count? I assume
you mean that (r1 & 63) < 32, rather than that r1 itself less than 32.
Please clarify this in the commit message.

>
> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mipsel
> (malta, 24Kf) with BPF_JIT_ALWAYS_ON=3Dn: 55 test cases gave a different
> result than the interpreter before, and none after.

What are the 55 test cases mentioned here, and which test suite do
they belong to? What does "different result" mean in this context? Did
the tests fail before the fix and pass afterwards?

There have been several bugs involving register aliasing in different
JIT implementations. Please add a selftest covering this case, if one
doesn't already exist.

>
> Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
> Cc: stable@vger.kernel.org
> Signed-off-by: Utku Erol <utkuerol71@gmail.com>
> ---
>  arch/mips/net/bpf_jit_comp32.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 01f1fec7d9b7..49b74c28b93a 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
>         u8 t1 =3D MIPS_R_T8;
>         u8 t2 =3D MIPS_R_T9;
>
> +       /* lo(dst) is written before the last use of src */
> +       if (src =3D=3D lo(dst)) {
> +               emit(ctx, move, MIPS_R_T6, src);
> +               src =3D MIPS_R_T6;
> +       }
> +

This can be fixed by reordering the emitted instructions instead. The
src register may alias either lo(dst) or hi(dst). Only the cases where
shift < 32 is affected. Emit the shift operation for the non-aliased
half first. This will save one one move instruction and reduce
temporary register usage.


>         emit(ctx, andi, t1, src, 32);              /* t1 =3D src & 32    =
      */
>         emit(ctx, beqz, t1, 16);                   /* PC +=3D 16 if t1 =
=3D=3D 0    */
>         emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 =3D ~src (delay =
slot) */
> --
> 2.34.1
>
>

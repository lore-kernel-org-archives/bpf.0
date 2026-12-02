Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=ll3KVxls9WFn8DljXbg8rUwlnoAOR2dHBjrR97qgEGKeUjZd86fL6ANLhHFDsbTbLPxm
	 jCT7mrQ+UBtgvJ7FPXBthYEhAu1JoV9fOSSuT7wE+QmH4siq13aVOozRC4sNwiwGOvE3P
	 +mKid23FMbvYlCVT6UDX9eKC4RqnSJLX98O2EUsj73T1iH2g+Cl//nF0vmXGkV/2MAt8I
	 ls2/SzB1t8m0wxL8Zv00qs2ypL6RplqYW/RDqm7lOD/c4pHL8Gq5yO4HDepB89rBuwjwI
	 8a0zaf3NYNO3bb2JiCrDtwXOwl3nNURsGHP3ZSKx3b68hsFQ37cjrDudZTRm08HKP+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=MLFVXZ0xZxNQ+imvKxcaTXHpPSK/uRwIpCXvlPT6LM0O6da17OnWelmvyXhIfgkbJH+j
	 EnxaIQ8KDK7Jbvo3hIrz//2tlvgSiQ0XM4Cy/yNoCMwSVuoR4I28bby48PT5YhzK6M6gf
	 8viDTfjDaTpHZrYS/vdgtAVfsMbiBMYguEafZpKGxM5XVle2hbR0b4sm8VqRm7QDbf88b
	 URreX8MyFRVJRqqJYppSFC10/gXSyil25zdQtjKLhT5emDdCU8lqr9fXWJmAQtPWK3Psy
	 TpuwY7AUw6nLrkAt3MJjpnJIaulOh/gRdrd3I29U2GJJKkzZdddA1EmyNGfp7oM3Ocg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C0606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496473b511so1541267485a.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=nBGFj4koTMTrTJ6OFEJ/TVIuY2u8m2LsN9AeA2phgc5uRmyonYsjljJwBW7dhAd4Lq
         2N2CnsCQ+JfqspH4GX+2SUexCndgqQP/hCS2pHHvPItaQ6hlJqeTt2KEgXnSmv/bhM7X
         8ubtQ0SoYn50yN6H2VCq9zPgze1mdWfoW9HJuA8TywOykCQ/Z+c4dOk1P6CuFkQO3Q6R
         9MQa7RSbtY8QgQe15TXeO/zCjbUUJ+/vRh7DMQwBlLDtCPZGfhhBzRbkM1tTAktheE+S
         x6JpsWffy8EfMhKmv1l31FyyjWUbl9/1l6UYu0yiBhyPyqcczmmNPNzOD44I+4i+LNXJ
         WsJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=Mn6CVsyw3Yx+K3g05+t7V2/UfI/dm8W30AVK4ubAnqE=;
        b=IvWQKY7Z5rrhRFI0Fi40HnfpvD7xDoKFpBKHQZ9NUEM9+ziWRw1Q0mTfhAxwtN+2lm
         FMATt2U5xJU0lNlE7cpQBRgQr4NxHUzDtrU4DkFQSRhfpbAb7Mpkiw3JgvEqJLhZd2du
         Ret89PVtbTSkjw8ld6nzhzQV6nmjgdM7YiWbNcx2Fu5t4EsT7Xko58c0I8h0bD4yNJ0M
         b9MH782Rlye2ODK5bAbHqAdHpdJ2o4Y8hb1Tn8EAL92bCPigfaNTCXr5cAh9/gfH2J0G
         jDFQlP192BWK+whR5sAzJ81em9VjoE4w97aHG76ItfIPknBP9bZKWTfMBWUoxquLZaIU
         6zmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=seC+HROm0IX7hzVZlPRwzR3Q3b2K2TCU4/BYKt2uvEUxo6qSziV2PFn8WHUsAWyO66
         mRM1CNy382mAtKivDGMaIKsYUeg/8h2tmD2E1TYccIEwyEnqwXrbo7ILce/JUyh7ZqSQ
         30lURA6xJyhHtpRk5Ze8YausoQyP70uIxA4ng1mRxNHe8HVdFmFLqN1TC8SGKaopH1Av
         h5B/HZSIxA4s8yTIK9rQam3UfBUTjezEOJEunE+b5rUs5uxNovo6INp6J6J1S4Pwj5XY
         ZJrU4Ph5JHRaiB5usxQCsNIgN2HW9Ulw72cuItSc7Uz4dlWNd5My9hMQKx2GkbTGEnUJ
         0EKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=f6WPd6AuGxzyyTy3S0MjotddU0fKIgKaD5yLnXfrsfxbOZgtHx1qKe+LRExtaoAFQ1
         QAA9SRbCZ+s1grJz1TSGoZIrj2XdvjKCXmymxXUKNSMM2xDFgx1dBtAdJ/5Ejc+zlge1
         qyBFc0QTfGp4pFPCRWpN+N6Y0XQvdDNM0tImUDBWVCiKrxrRFrL8Ep3DqWYD4G143ora
         XYKsijTEN1Uc0TwLz87MleW29GMn+NDy7vcNVEZgOUdQwv7a9EnM+yXCzKmjQUdXD0ey
         m0Cg/FSXFB4jw24Pf/080Z+sV07DUp4CXlOqQ6KnUEAEqLKLj0bfBI0Vksm4UhbrEaWn
         wyTA==
X-Forwarded-Encrypted: i=1; AL+hErHMMsev4j9rhdZqr2R+BJVb2fv6RWSKULRrgKqO2nZLF216gkDb1tpZjSr8O6p/MBQDLZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C+Zo7Fn9jCQA1HNCrHKoz5tCSIbMy5hBBt1JciZx3XEkeB2/o
	mZzkzRV5VjLzLHTaR8Caa04rOskbu7t4YnPE2/6Jj6rDU0IzJyfV3BdWygE69ZxDQDn5mN71pKl
	bsaqs/dEyf/0iGqoQP4rVLJrCwjoYTUvIjcPFoSAomw==
X-Gm-Gg: AZFdTZeC1CnnvFOhz66i/WauEHfKtUPVQa4SXu/hc95AKbwI3hloD2TRjUQ98+PdLYV
	aUQtczwYd3zQx2BGHhhj2eeXSen+K6rLx/kvowSH79IZqVcWfIHg9mT5A2fx93OjWF/A7tOlwVc
	Dj4KuTcKwS9u5T7B8cP/VESL2nwHXyXQ8GezmH3nV2xLgedHh0C2uO/oc2vTRpiIMadD2HmS3dy
	yB6QO0mRnJ4uQjUnZT16Mo9Uqdrpv8lXhzJCvtwDWmJQYPZcL2qnvHkZrIHCwJxT6/6Ge+SAVum
	32Uep0g0NydfQDTaiKKDgkyme5hAoLlNR6S958O1i0VXGsh0eMsZSgungC+m8WuO/SSsXKFYUuD
	7LwANgJOEsFJMuKnGWWeFEITUWLqJEaKB9mfwtD+1u7Gi2tc3HUVi6LpeeRw1QFwocEx/nw==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo

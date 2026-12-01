Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796095503;
	b=QxuvY3VwxaR6Pu6vOYoyp5j4UASWbpeMl/gucjF0qgpusNWmbPX0tWf6r0A2MkwJdiMg
	 NyfvOrqxyrmBy5Sel1f9OacA5UsJgf9d0EjWuyHNoyCQnyjYTmepbGMb+N7PaPVDKbZvr
	 GtzKvt/AosnxH9s0J03iI2pQ32TzX3f1EkIusECq9kG89G1oZK0d0knfk84PfGiMEY2EG
	 tIekecSosBDt0w9TZLjps4cyqy/CdJab43m1QyIazKME0lHSQbqc5tfelFCEf62ogbr6n
	 uTnTl4SGgqCUYuOkUmpWrfNAJ2TSPeqxJkfLeZXyEn/IHJjOAQDKn4Dz3wRr1JZa1dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l1pmnSnqVUAW/HQD2mWM5wzVbeLLJXPc2ok9FTOwKDY=;
	b=pxzkGXNDkPN4IhRurw+22hzeXknboEA5F2cngWra8zTCkpChB+zWScQaczfJwAanErdK
	 OfU34ZiHCNdwlJegX/gL+u/VMhUF6+/xnbhAV4wseMMi6kAUZ5RciO5FdtGMssYokAaH4
	 Nc8Ln953OELrKI2KuvmBGJiBwB0PQy4Ii/sdV5izQwZfYIm2+0cz++6yXrv4YySfcHmLu
	 ZoLypXA4kL8k2obHvkaPwMaou3ifj4sN5apnMfL2ge64UfkyB4QbZZ6ElX3VP4N1WRSpd
	 IPVQVtYFKYgUM+D1LPBhuLv0ErxRslGbX/UzewLjbsCuZjiwUKymV5jekYGsHO2VJ/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMj9bcPP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B282606A682
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B282606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMj9bcPP
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4ad5d6045d4so44256775e9.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:25:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796095501; cv=none;
        d=google.com; s=arc-20260327;
        b=GfUda24nhfVmRPUmdlWH+RsrOvwzCy8LcxqUMFSx8dK0rnNmmio2t1X5lmWpNZ9T+5
         MVBPpKpMBKIJHuqrGuBcm6giABmaJISCqNXUukhVNAnAwhqPSWh59e+y2EcpN+BcSiOu
         9jvfhqO5Eg1wJX1a/BRd/uADfEL86aigAtl89pYm/pQTAteM4pj2TnXvo5yvh9cNTCj0
         vM7OH9jeriGE0E1LxNVLFjEmxXpa77Cq07p8DtsWjt4785HiLDaOAnR+XLKHbwYHmyno
         WLBzTj7KhzkJVQaKxNoaeN3vMMGkFs50uqLnsVu3LqGp/V9leMuekrF/7GVFFj4NsSgx
         uwsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l1pmnSnqVUAW/HQD2mWM5wzVbeLLJXPc2ok9FTOwKDY=;
        fh=R80dz8RNdKjXblrWD7X4JNvZVHBJiWRHWt1KF/4OLw0=;
        b=aNMFortuyxFj8mJnBvQeM215PKWyZc7YTPGpz5mEeT21FI9wAN4bBeSYE0ceshRHqe
         7qyZ0y1OyLCJyDGwevDbOS14XYtV/iACCosm/xi/mV5BT84NkEftee6VeI+q/ufqC5Hv
         1k8yjcKTvF9C7AcRNunzhADEyrJ0CSwfXc+4zdkoYkNhI0CprJP5YScA+v0A7GbumNZ9
         5wi/thObw3WHXsOjw52CjfP0/v76mp+2uhO7Dj5oyPAKYucNjvmVf3QbYLpk7S4seCd2
         Tyj/DS/zIzo4ZJo6juL56BHi0isPp3CjqcG/LynCuOhaB69m7BQsaC0z+DC8Eh/SDZHo
         BOAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095501; x=1796700301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1pmnSnqVUAW/HQD2mWM5wzVbeLLJXPc2ok9FTOwKDY=;
        b=NMj9bcPPPoSUWxRFWeCZ+ncHmVURvRHi/SOLsMVc5VywmtKznmehKM7Wk6PZro107J
         uj2f406IYNI+RFwJNDyZsOlNf36G5l6ciZoTSDjEOVa0rkqchtizt6i9kZWIlJ8zPPUv
         aICVClDwsoHPB+4f4yuThvt/TNtIU7m/WYz3NaIKzo2CWLXGzF/D59HWG0Ul91gC7Nvk
         G1toiHTH3N/JulSYQfdDtgE3J+ZWjfd5Eu0SUtvmjRU/yebqxRah3ROETzLqtdZ2OeKy
         JUQ/P9NRa9kM93mwegn3H3fgK5R5peDUV7i7UA/8SRHhdT+QDiSt8vbLC0snu2e9u86T
         IMVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095501; x=1796700301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1pmnSnqVUAW/HQD2mWM5wzVbeLLJXPc2ok9FTOwKDY=;
        b=n2JKnoIL5dxrdx+VkCIFNISQ+Vqm2dQsw5Nz+3KxeaKG3GaritdqLjppvmizSef6EL
         yjieWJKRrT5x3uz1y4KKpD0sGM94w2w4MpOt/IG1MTP0zXZEb1cnzKeuP9vBH8QsEUsT
         BAnKY0E/WMTbfS5jgcEMm0D5QApUgYqFSNiS2oawB9lrmR9H1PhR7bvFZrxI/oxu59R3
         ZTbxUB1a7DRugEszsClmItzYll1C5OUEOtZk41XOyHV1ruNe4vcrYUakrc9z5OUbWv+i
         3nSiiqZ2iiaiIbPOlhtPJ2fv0mOWL9oAb4+mlQw9W0rX6I9QSdjGBzqAZVWnppc2ZtXM
         XSYg==
X-Forwarded-Encrypted: i=1; AL+hErEH2KAGgBwjQvIHis1Qf0OyqS0SJODKc/Lt0EbVAlrxGgEhm4mS14oCiD8DjENlQbvfdBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bk0e4dm9ONyeMHt16Mwq/pIAM/aCHnHWCfz6BOC8Ai47Wsb0G
	8URh5DebmJSV17RvI110YQXdnslOlPvaq8DL1TJrq4KSntRoeJVtO3yH/zvZAStSYwCz6BkPL9b
	hz4gTfHIlk3lNutVtfZ0Ck/Ivz6q9eoY=
X-Gm-Gg: AZFdTZd5BBAAlzMQ9WZJqe1xSAL8L/SjPOFVEX8SEeLoSvXMhnuFowNffpVb6/I2jIl
	99prDcv6MmIZ4AfM5qNbqFVBF58bRvOGOk7sT/o7Ya4gbRSuMLnSOn5O7jYnSFqmHO7mLBZzOGr
	ymSQrqEkNmKI6x7Pf+6qZHz+NI0Iqn64yhPdCm9WbbnYc7owM8Rr2si+I8i98FsTmBmPi/NnZ6L
	INdwCsdsecBGAASK9a0PRWc2lXJCGTea3HcrUWARiTYHvad9aVV/ZbiLWXrKNtex6v1K0zQW7XL
	bHZ+ZCeqtDyZmZAiBLCLfttekwxKYo/Vq9szg2gziu6eMh+6uG00go3Z1stWL0NpelmVtJEWuHH
	tm/FJssNz2GW8fHzoaxCUquWecB/xf6+DEN92njicLzk0gBVWlL+QtyrblETtouWZzDxoFc3LHo
	wf6EpLVU+0MHT1URzRMNu8pycwPklcIN994Osd0w9njov6MIj/rkIO6dA5
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id
 5b1f17b1804b1-4bb88938d38mr726887525e9.30.1796095501308; Mon, 30 Nov 2026
 19:25:01 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009024925.3169077-1-memxor@gmail.com> <20261009024925.3169077-2-memxor@gmail.com>
 <df69ab5d-bc97-4651-8668-a2b3e4bb272a@app.fastmail.com> <DN437OYZ5FGP.20VLV7ZEXQ5YY@gmail.com>
 <5f46d1c1-fdce-4f3b-9d56-675a822b2d65@app.fastmail.com> <DN4X9KVYMONH.VHKD1QED1BUQ@gmail.com>
 <03275761-8de2-41be-92fd-8e3012a87eeb@app.fastmail.com> <DN5K8Y9824AE.3GPOE0WP9ELFN@gmail.com>
 <DN6GS9V7A3HS.1COD0JUQQDHQ@gmail.com> <DN6GXEDDDMGG.16VXQP61BMM2P@gmail.com>
 <1ba7d551-32e1-4020-b898-502cd9ab8fb7@app.fastmail.com> <CAP01T74XuUQ7+SNJYAQGxhekcXDxXjPguMzj3tn3dTCrRS=0mQ@mail.gmail.com>
 <bb61ebdf-624c-43c9-bca6-04872a66efe9@app.fastmail.com>
In-Reply-To: <bb61ebdf-624c-43c9-bca6-04872a66efe9@app.fastmail.com>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 1 Dec 2026 04:24:24 +0100
X-Gm-Features: Aa3M54r-VdZO2G9KP-chV8MngxR11YdJJu9to66XeuQdRY3F6HLe7DeRswYiU5E
Message-ID: <CAP01T77idbYUqkefxu8ftz=NKUTZiiVFM_orBuk-5j8o05zh7w@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/3] x86/mm: Resolve BPF exception fixups for
 user address faults under SMAP
To: Andy Lutomirski <luto@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	Puranjay Mohan <puranjay@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Dave Hansen <dave.hansen@linux.intel.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, kkd@meta.com, kernel-team@meta.com, 
	"the arch/x86 maintainers" <x86@kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 03:38, Andy Lutomirski <luto@kernel.org> wrote:
>
>
>
> On Mon, Nov 30, 2026, at 6:06 PM, Kumar Kartikeya Dwivedi wrote:
> > On Tue, 1 Dec 2026 at 02:49, Andy Lutomirski <luto@kernel.org> wrote:
> >>
> >>
> >>
> >> If you believe that the BPF verifier can statically verify that a BPF =
program doing a PROBE_MEM access is referencing a valid (or maybe only mild=
ly stale) kernel address, then I encourage you and Kumar to drop all of the=
 x86 patches you keep sending, remove all the code that BPF emits to avoid =
tripping over SMAP, and be completely confident that the kernel will never =
OOPS or otherwise malfunction as a result.
> >>
> >> If you don't believe that, for example if you think a program might do=
 x =3D a->b->c where the *a cannot be proven to still be alive and intact a=
t the time that a->b is read, then I don't think that __iomem will save you=
, and maybe you should not believe anything in the previous paragraph, and =
maybe you should rethink this.
> >
> > Hi Andy,
> >
> > I think that part is clear to me, __iomem based rejections are useful
> > but not sufficient to prevent the problem you mentioned. I should have
> > been clearer in my earlier reply.
> >
> > That said, some of the options you outlined would be too expensive
> > (like walking a table at each access) and would just make tracing
> > programs prohibitively slow due to potential overhead. If you look at
> > the cover letter, some programs consist largely of probe reads, and
> > are often used in performance critical paths for observability and
> > statistics collection.
> >
> > Taking a step back, we agree that ioremap() pages are also a problem
> > for every user of copy_from_kernel_nofault(). My impression is that
> > exploring a region based approach, so we can isolate ioremap() regions
> > in a range and using a range check to cheaply work around those
> > addresses would be the best fit. I haven't spent time exploring this
> > option, but I'm happy to follow up separately.
> >
>
> As I understand the situation, there's a class of eBPF programs that cont=
ain memory accesses that cannot be statically verified to be correct, and e=
BPF is does not actually trust the programs enough to run them despite the =
lack of verification.  And presumably the SMAP check (or the range check th=
at avoids it) actually gets hit in practice, so eBPF can't get away with ju=
st ignoring the issue, because it will OOPS on occasion.
>
> I'll assume for the sake of this discussion that it is actually reasonabl=
e for eBPF to have a primitive that means, approximately, "read this addres=
s and produce either a garbage result or zero in case the pointer is bogus"=
.  (And that it's okay that a malicious attacker might control the result, =
etc.)
>
> Given this, eBPF needs an implementation of the primitive.  Apparently th=
e pointers really are wild enough that they hit user-half addresses with so=
me frequency and they've even hit the vsyscall page.  So I'll assume that t=
hey are genuinely completely wild.
>
> And you want good performance.
>
> And there is no plan that I'm aware of to improve the verifier and the to=
ols available to eBPF programs to get actual static verification.
>
> So I think this is a catch-22.  x86 could make an arch change (the ignore=
-bpf-smap-violations thing) that will make most, but not all, wild pointer =
reads "safe" in the sense that they will return zero instead of oopsing.  B=
ut it will do nothing to help the smaller fraction that hit side-effect-ful=
 memory out of bounds.  And it will encourage everyone to forget about the =
issue even while it's known buggy.
>

I mean, things are already broken today re: MMIO for anything that
uses copy_from_kernel_nofault(). I think a few mails ago Alexei
already demonstrated how that takes arbitrary addresses through
tracing features regardless of BPF.

>
> > At the same time, getting rid of the user space address check which is
> > feasible when SMAP is enabled, and closing the case where __iomem
> > tagged pointers are rejected from the verifier, both seem useful
> > additions to me. They do not fix everything we discussed but are
> > orthogonal improvements to the status quo, reducing overhead and
> > preventing potential mistakes.
>
> I think the __iomem change makes sense.  Those programs are presumably ju=
st wrong.
>
> But I'm not seeing why the SMAP change is actually a good idea, since it =
just papers over the issue by suppressing most of the OOPSes.

I think we are slightly conflating things again.

We already shift the cost to kernel address faults using exception
fixups for copy_from_kernel_nofault() and BPF. Doing it for the SMAP
case would be no different in that regard (in terms of the approach
taken).

So we already suppress faults where possible to reduce instrumentation
overhead, even outside BPF. The whole change in this set is just to
cover an extra set so that minus MMIO, we can emit plain loads in the
program.

Regardless of what we do with SMAP instrumentation (whether to use
exception fixups or keep the inline checks), the ioremap() case
remains open, so I am not sure I buy that all of this is tied
together, and one change papers over the other. The ioremap() hole is
unrelated to BPF, and has to be dealt with separately.

Also, PKS will not work (since it's unavailable everywhere), CR3
switches are expensive, and walking a table is also a no go for all
this (it will be no go for copy_from_kernel_nofault() as well). I
think the only reasonable solution is placing ioremap() mappings in
some known range and emitting a range check to exclude those
addresses.

>
> In any case, if eBPF needs a dynamic check for address safety, then it ne=
eds a dynamic check or address safety.  x86 has PKS, which can do this (on =
some CPUs), coherently with the page tables.  And it can be done as ordinar=
y code.  Using a temporary mm will be slow.  I don't really see another opt=
ion.
>

Yes, but we can shift the cost depending on which case is common and
which is uncommon. It doesn't mean we have to unnecessarily be
pessimistic.

If we realized the cheapest version of ioremap() check, it would pile
onto the instrumentation we already have. So applying the SMAP change
would still make things cheaper for all users, even if (some) range
checks have to be kept.

> >
> > Even if we have to keep instrumentation for the ioremap() range (since
> > we don't have potential ways to cheaply activate hardware protection
> > on such accesses), that will still be much cheaper (perhaps a single
> > branch) than emitting a longer sequence for each load instruction, as
> > we do today.
> >
>
> Can you explain what the sequence is?  I'm not really seeing why SMAP is =
expensive but MMIO checks would be cheap.

It's described in the commit log.

https://lore.kernel.org/bpf/477e2c8982a2c1f2d8cfc14dba10255cc6e49363.179608=
6624.git.memxor@gmail.com

I think the MMIO checks would be similar in terms of overhead, they'd
probably have to be there, but without the SMAP change the amount of
instrumentation will likely double.

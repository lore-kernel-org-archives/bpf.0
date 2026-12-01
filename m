Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.225.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796090828;
	b=R9CEPylezJ8pQSl1jfmAusmfqsLk14iTPjss+8p/sOZdEBweaJqdPhqSAemrt1uppSyJ
	 4/74+c+SBAOflEEUUYEwJ1JjY7jJ7tUMdrsMRoj30NcIRS8CBCeR1BRO9xkuT5e9F9yVX
	 y/0pPXSQKouW/Bx9dpM4O5wMCHOWSti6VMlErtYBebN7x2a7AyooCW/mS/0iUP/eDFxIn
	 1/wm5soZSC8ZpP/ssvQ92oQdWnt1drQqfTZ7s1wuum/2p8m0ctmtPy3I7mUtn+bbOKIFq
	 P89ukhVdniZ9pj0UuOE7KV9qLoGXTDsQU02LPYW14tjXGEJ/8rSoiK34G/WHTcXbUSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
	b=1SbBM7ge1YqP62qUVm9KnNFj2xRI09pXV8mkbV1/DG+dcXIHZ8OVC3B+dzv+Xtjcs/jL
	 jMeHvnieMlSrok7QO22XjqWX/6cNSXUFGDl5UdQRX4QTZ046BE3C+SQg/ddC0BEPjNMms
	 RAq2YLMesigOUjZ5PRvDPfrnIR1AP3xvY01sVsfoj6dZA1ZIhPrHSkG5eRtMRm4JgxU4P
	 Cw12UAbKysm6ya4aH3KlF4po3AIq344YZ33Hk3PmI7jIsoXz/t+7TATAj9l6fu5BpB8gS
	 XjoxSfTezVnwXderZPZAna+t/xcnJnqyZkVjTXBLvMKL9u5KISfFMEkw6dGdWS1Eliw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KawCCXuY;
	arc=fail smtp.remote-ip=74.125.225.134
Received: from mail-wm2-f6.google.com (mail-wm2-f6.google.com [74.125.225.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881C8606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 02:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KawCCXuY
Received: by mail-wm2-f6.google.com with SMTP id 5b1f17b1804b1-4bbb6342717so4793795e9.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 18:07:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090827; cv=none;
        d=google.com; s=arc-20260327;
        b=ApUfAj1y/SG4dWcXRDRmbY29Q0P2HTiVodz+MEvuu4Vn3GeTUEhCM35QEOiPHcYHO5
         4IP1x806vcmpRj4A//SnIGtoXsLtrNjpo/l4XeY3N+gGztF5StD77JHrdgm5bQhqNZYr
         r1sJ6vlHAqJwNl7en7rQ7Zxd6u8eJwHDRzpaUQvS/uAiTCK251/26DdC4m5Y8pNx/ErX
         Hfy6qapedf5iOLsGo72GbwLgRrtiw904uqFFCJb3xscdJmudZlEiyBkVxuSgaAi7mUJN
         q3qPMSJeUXh8U9l02qauYvkKrK/FRtWu9HQwHPumOexvx0PWTg0MDMNCA0ISgw9cVbtv
         Rwbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        fh=ih3fQ57B/6l37YEWUMSiyVQ7qDuCBc87NYEofpqx2nI=;
        b=UPulqK3/NEaP4sobogxGXLy0fCZSiCZFfVdjKx+yGFmOQneTb4q8Po87B37H22dsDQ
         R5dQKGtGAYxsWA3/LNcabvAYmXIyauWotFqc4OgMWNzgQSxWKAByrG7BcRWLBajzSLxY
         CgZx7Qp+CPrPmmaqVUW6rfEJLNfAWU7Fmda536s1ik1D9yfhWLs2IwyOmX8h0PBuTmdO
         XxInJNzsHjeKnpceoh6YsJZcTK7j+kXp46En2GLsAIBpz8rKiahtgghBjSLZjIg/pb/k
         ept80Zi28/z3AiTPUDi+vAVwYf2N94K9ZqX9/xrUxDbpSARJobo56O+zF9xrGWVDyP0I
         W92Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090827; x=1796695627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        b=KawCCXuYW2OO3TRWcYm3Zz9wO1JY0UZyEXSJRx3zx+SW8ISxTEvScf4z2Ivi9WjrAl
         cmqt1vEHq8zj/yt+7U8BJYhPuoqSHY+ut4tqJwpYEswjLP7uwQNblruR0fHiMxPMjqyz
         ZlxiH7zMXKFATlVG0hp/R7WRaKv51ytHiykwEb9S4Z/tv3GwzJNsJPmXTT7dNVX+fHhc
         LsUULyWiUtsqK2bFEB+DrtbeVV48KoP574uB+IZtT8ogNOmfC+ATH3ckpSmmfchSWkUf
         nOD0I7dy3+o0BguNMUWWNEO+CJTGMaLWMiYcjRYM+I6Y5zvDtPkXFJZPuqmQxyoWlmnv
         Dx3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090827; x=1796695627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        b=EG+Sm2U5ICNaMLSp6nXxzYul8vP4tQigKfZGNPR69iNeYQfBm0IgN2MMAPN0WxyjPc
         Hl2H6iCwOUreQd6QONF9jagTt7kFkZHxGPeUk59Mpg0Hiosae0zRpcb9RMiL0t7yBVyL
         mEEJ1+SjgmyRur2loK4rV6ScGymh6tpKByK/wuhr3zo6GriIH/deTen40I9V6SVMkslt
         s996h7XXWdd0Vh8/LAewOmZzqaaCnWGvCiO9A92k8KSwcjY+mLtmgcJnO6XnQqyMKREK
         6/fg7l/97nySUtPDFRrU4+jNy9ncNm/wjivm3LPazTu+GnefsoLiEbxcTvTd1WTQ96V+
         juZg==
X-Forwarded-Encrypted: i=1; AL+hErEeMN3idt3E31TVGQaiCAbP+6hOk403oWDldzz5JnYJ6HdybhycV6d9JGWT9c1UsezIoKU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SuaBpem0SvVtxpCelUVVZ0Sj+rGeafyEkoO43LWA2NKiYmqCy
	o/PGUYs8s587oycyScc3ZCSNPGloFI7YZyeA77elvXvZEPAimDFja+iLlFQqXhEWBY8c8CsMWkL
	6zZzqUqGDer/aPV9WsfHrQgShQD9Kv9Y=
X-Gm-Gg: AZFdTZe45zewWL0KXC2E2iSyHfjQ+VPB3Gjizya10XlI8pC25TXVH26NQSp1nXI9SJ/
	3vO6ic2GbfNofbfKMvLDkd1lKaduytuTVrVnJ6A0lWfw0UL22OpEFn/M3ME/FiS+3iDI9MT/Eho
	oY2r+LKusMjnotHNI+jq+pF0png78KZft7/HT+V9mgsGAEVk4ZyNg9wI3DIZ54Om/urPN13bTBB
	GoFsL0kTwGuqTDfqDv11qYJC0C1Sg6ZZc7IKy9TY/eXbYVKFtlzqlqRHbzoanLa22B+7O3A4fnk
	+OYiFXe/qwpJC9/ym5x6nJYD8Nkor0cQnwhGNnclbmgVJGadu/VUIpk6kD/KfV46BG4fqqcvvAF
	751pj6mv3ivuweup4iOb+LWD5XsPcsKQpEpf5PXSDorgm1ORdWqAUm3/HXPB+wJo0g+8S2pdpkY
	4Fv+ns+VWmzI/rRpO5RlcAwKN8l2M+DE8vT3NNSY0sfegT237jeoklhP0q
X-Received: by 2002:a05:6000:4304:b0:4b7:6d41:f12d with SMTP id
 ffacd0b85a97d-4b76d608a13mr45687596f8f.27.1796090826657; Mon, 30 Nov 2026
 18:07:06 -0800 (PST)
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
 <DN6GS9V7A3HS.1COD0JUQQDHQ@gmail.com> <DN6GXEDDDMGG.16VXQP61BMM2P@gmail.com> <1ba7d551-32e1-4020-b898-502cd9ab8fb7@app.fastmail.com>
In-Reply-To: <1ba7d551-32e1-4020-b898-502cd9ab8fb7@app.fastmail.com>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 1 Dec 2026 03:06:29 +0100
X-Gm-Features: Aa3M54rYlSHdyV49MHWY3xqG-yXHjEFTe9XHdJSA7OFnlojq_vYxExo8M1EXyS0
Message-ID: <CAP01T74XuUQ7+SNJYAQGxhekcXDxXjPguMzj3tn3dTCrRS=0mQ@mail.gmail.com>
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

On Tue, 1 Dec 2026 at 02:49, Andy Lutomirski <luto@kernel.org> wrote:
>
>
>
> On Fri, Nov 27, 2026, at 5:55 PM, Alexei Starovoitov wrote:
> > On Sat Nov 28, 2026 at 1:48 AM UTC, Kumar Kartikeya Dwivedi wrote:
> >> On Fri Nov 27, 2026 at 1:18 AM CET, Alexei Starovoitov wrote:
> >>> On Thu, Nov 26, 2026 at 09:30 AM Andy Lutomirski <luto@kernel.org> wr=
ote:
> >>>> Okay.  So maybe there should be a nice patch set to *fix* it.
> >>>
> >>> [[...]
> >>>
> >>> The main point that it's orgonal to this patchset.
> >>>
> >>
> >> I was wondering whether one concrete improvement could be to emit BTF =
type tags
> >> for __iomem annotations in the kernel, then reject accesses on BTF poi=
nters
> >> formed using such walks in the verifier, so such programs would fail t=
o load.
> >>
> >> I think in practice, at least for BPF users, this will close the issue=
.
> >
> > That's a great idea. Much better than Andy's 1-3 options.
>
> Alexei, I've genuinely tried to engage with this patchset in good faith.
>
> If you believe that the BPF verifier can statically verify that a BPF pro=
gram doing a PROBE_MEM access is referencing a valid (or maybe only mildly =
stale) kernel address, then I encourage you and Kumar to drop all of the x8=
6 patches you keep sending, remove all the code that BPF emits to avoid tri=
pping over SMAP, and be completely confident that the kernel will never OOP=
S or otherwise malfunction as a result.
>
> If you don't believe that, for example if you think a program might do x =
=3D a->b->c where the *a cannot be proven to still be alive and intact at t=
he time that a->b is read, then I don't think that __iomem will save you, a=
nd maybe you should not believe anything in the previous paragraph, and may=
be you should rethink this.

Hi Andy,

I think that part is clear to me, __iomem based rejections are useful
but not sufficient to prevent the problem you mentioned. I should have
been clearer in my earlier reply.

That said, some of the options you outlined would be too expensive
(like walking a table at each access) and would just make tracing
programs prohibitively slow due to potential overhead. If you look at
the cover letter, some programs consist largely of probe reads, and
are often used in performance critical paths for observability and
statistics collection.

Taking a step back, we agree that ioremap() pages are also a problem
for every user of copy_from_kernel_nofault(). My impression is that
exploring a region based approach, so we can isolate ioremap() regions
in a range and using a range check to cheaply work around those
addresses would be the best fit. I haven't spent time exploring this
option, but I'm happy to follow up separately.

However, it seems like a bigger change that will require more discussion.

At the same time, getting rid of the user space address check which is
feasible when SMAP is enabled, and closing the case where __iomem
tagged pointers are rejected from the verifier, both seem useful
additions to me. They do not fix everything we discussed but are
orthogonal improvements to the status quo, reducing overhead and
preventing potential mistakes.

Even if we have to keep instrumentation for the ioremap() range (since
we don't have potential ways to cheaply activate hardware protection
on such accesses), that will still be much cheaper (perhaps a single
branch) than emitting a longer sequence for each load instruction, as
we do today.

Does this seem reasonable to you?

>
> --Andy

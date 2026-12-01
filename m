Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156218;
	b=MP+BM5nNLCobiG6lxgnynugQclAJ/6jjApeDMCIVoYtOMV4cwwaFBvUp6r6LPvmVlZ2P
	 KmhBTgQiEDQOV60ItEevHqaEGEElK9oKEhNoMJPNEhuUrdpcM2TPK9Ya+aOU6eMcG4ZNN
	 6YbfLwU+M88K6chHjjX3t19QeteedWWQ6kDAzttAV2mcPYO2zLJKipgvg1b1+2GhLDGEB
	 0Hjw8WrqTm9KjBgRt7kQe08eDICiKrxAp3Xwu0X+/pAIWQjp0/OxtaIOcbzmcOo/ONoAH
	 DryhH3k2MnOzl0p1RjXDgx0A3SfF/5i7nU6ag9MIq9rT3wovPradYJ36cJhP7Lr5EmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pzxWaJt87B1c9RRHNEM3Ek0Bsfvisdap+jdCCwKaWjg=;
	b=5MNqaVqbf0Ajkz3I57C5E/v4+eo0tWjSpcFMZL2KJrfr934YlQaSMpey9Zcr/K5irGzq
	 qGPdhqWK1CWHU/bkH6/BZ4dgR7hYy5PyAaUr+OU+W9AYUmu9ztLjL7gKLB5k50C6D0fE2
	 /8iIr2+L84WY/imQzgxhffSxQ8P8pR+9XhVmSSLZJgm5Aaz+UDkTIyHl/fjtIUof0/2Ee
	 wfn4OxBFyDpEqY202FvZkjiQqgOWNmtOnA3CN1wLzpoYQWvnLcoeip+Ypjemp7KaGoX0y
	 6L66MjEcrnS5nyTZ9g1pWrnzbDxnIzm9fS7giFCV8u2eziLZKTZZ+9zl9gwwD3gsNTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep0QGGpW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC41606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 20:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC41606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep0QGGpW
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbae12ef5aso14320015e9.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 12:16:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156216; cv=none;
        d=google.com; s=arc-20260327;
        b=pybql9nuigF8+11M/FnY8X36RBjnmY7Lv49/4WywPWqmrsyiHmz82YGpPH/f+mIQIL
         UyTFonBZnoG1QoXQgykWRUbT/n8Qz+OEnEVoFSmc5Tttm5QySpfyC27NxDJUyxZNGZnm
         5mdI5vTkiZv/5kAHJ85nIMhooKSj0dLxXygWjpOFtvBqMqfsZLP8gNlRmJRlAtXgT5ij
         qRfQv14w4gF4B5pH4Xd9IjkT9Olk0NspE5cbikUEaVEobBI6LEcFoO9pnxEvD6HJo/TX
         QzAuTBcyprxkG60a7JaZyYAYImgMKral0Kvvpxuug5GM7JIjW3QsyMJcsbbyS25f9zwY
         ls6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pzxWaJt87B1c9RRHNEM3Ek0Bsfvisdap+jdCCwKaWjg=;
        fh=njSJDXypfN3EmKSMp+TzvZuTVcqcNGjO/aH9ZxdhQ5Y=;
        b=E57LSKMQr3osK5uALz/CdROPbgr+jg2VHlom86EwN6DXN4eFhMbHASI17ifKiw7Btw
         mjMBEzvTEO/DecbDxW2Hjy94GmX68gyRgo9URy1XEMo5LzuOMJjTtuV6bjt/G39fwryq
         66LYQSuzsh/2Ig4bWRYGBIuGJrGhM/xtI33ncCv1pOk63WLSUZhciQt428sR15DxFn1m
         trVb7ZpnIqOJS1eE1dd6zyKPm/gV9KxOFQOixM5/0PXpcHxIGTQCqMbuuumB1ltVpWkA
         S24O3r6TfBdFTA3jxSeXt9N9Yl2DVofDhG8Uo9TAyCC3oQfIU8Fv8rA4aByqaiWFMKOE
         L8mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156216; x=1796761016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pzxWaJt87B1c9RRHNEM3Ek0Bsfvisdap+jdCCwKaWjg=;
        b=ep0QGGpWD0i1+cRLxk6YyiFSyCcnQ74DlYOiYsHUqCcwAoYpKPg78aTYoToSnlRS/m
         AXKxSB44K1rhM4FTgAey8u6gTGH5QHAoAeE7PlECAB/dSsZyKpNE5NIPQ0djQITRvAGp
         n1L2uo3nCAgxqWrO1qOP9MO7uE28TTxeN0OhO4w9gL9GQb17wpw07nAIpfBq9MSFbqkr
         bIaNnVfVEtXZS2hEeDvC8sSYW0ZOFcU3a1mgWe3YY3jKuhE2J1IN4k9LATyTOHX8ty49
         Mg5jyueJywb0hZeah3Lo9tuCkEKh8kmFWCDj0wi7d+iivwZ3a+x3qVWvkvx6glKxHoP2
         kEYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156216; x=1796761016;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzxWaJt87B1c9RRHNEM3Ek0Bsfvisdap+jdCCwKaWjg=;
        b=xGqdfXJp3J4225dWASiiqVBapqcqqFO9QDwE7fkMmlanmpLNo3Z9gPOdMP1ADjPkWQ
         eoFRg6EqSE8nr9rVBe46h2Ea2MJGRJDt2Mg6F9LEentRcgspHDqj/KjopJCQSOMoUMjE
         HRyAm2ZeAxnkrkWfcexyCK8v7xe3scslR/l6LFisu4opviptrvYYeXLFlogfspNvulNa
         Z1HvjKsUfV/a6MJzLZ9QveE9qAG2iFFwl17N2JEW/YOyGk2889nTD/om9dUojhiN0i2U
         JpoVH5U4UzGyKpkw/f+9Yl2wTFNrrShIWadaG3gb3r5VQXqv4/D9RPLNUE3wNgkBO/uT
         9tzw==
X-Forwarded-Encrypted: i=1; AL+hErETLBwNgtmE3pqzX5AG9stpGVUtoTX13+0Juc88UkRXRVVwjBO8Br+4ZQBJ+yDWtniX8T4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z/CekHozVwsbA0KpNdeelh4S5R0KK3gp8u7xy1vSHlaQP31af
	pOvu10QlDcVUEUqkEE2qCf5xoOFf971pjxhIZqY7Bgpp9/gpLwEUQKp+keFQf7SdamO+zTRxoe+
	lpLSAeNgRymAyv98Wzvhh2M6LDw4J0ig=
X-Gm-Gg: AZFdTZcDyEXM/8NksyGj1YzFAnItUSqjbRhUDuJlF8JT0F1Nllc9GKH1uvAklmnt8/r
	fBsaBtx7WocTL7QIsZmGKutGnj//f8RQ+eRvF6lewgix6ejs5m650BDhznTsUSUsQa6218KRek+
	KUoI4vhP+lHHD6xKktNbVYImmA3Jw7w/pHUixJJSXTHTfuXvy6P5JOxwqt+UknDJzizPc3wjXGd
	AJdKTT+GFNI8G/LVabJRaHDbEZMOSIQqHl134qWaiVjXDcmkEuMYviEOeLzYqQ6WzaeA4KveJe0
	G35Wn2FhXxzmRO9tgLvuEi4ftlvU6EC5ortjA1nW9jce+whgc6W4Ndq+IwdhfA1R/5fJ09VWUpg
	wHmFkCBmp7Xjp8bW3VnfNk2HXh0Qu0lNoBF1Dgh/tZA4k6ZjgER57HIGfB/inOmcGLRoHphxFTV
	H5iLwha/GGfqfJvxSsQ7x1L6E4UmGvUzJP7c1dVLTIN2XFZz+v4UxXfBvRTK/s1V1PoxAOS/fdi
	rOSE8splkS8JuY=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id
 5b1f17b1804b1-4bb8882677cmr789452865e9.7.1796156216114; Tue, 01 Dec 2026
 12:16:56 -0800 (PST)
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
 <bb61ebdf-624c-43c9-bca6-04872a66efe9@app.fastmail.com> <CAP01T77idbYUqkefxu8ftz=NKUTZiiVFM_orBuk-5j8o05zh7w@mail.gmail.com>
 <f02fb39e-30b8-4e95-b752-1dc223fd0639@app.fastmail.com>
In-Reply-To: <f02fb39e-30b8-4e95-b752-1dc223fd0639@app.fastmail.com>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 1 Dec 2026 21:16:17 +0100
X-Gm-Features: Aa3M54qENPP5Sdoi5aKRzJeRfx6wchksjDmxMMpJyFrVbQV30-UJzLg7qccS_cI
Message-ID: <CAP01T74H6zzenpo8oyc9DzOyADdU4ktkPN8CRhAV54n1RFMpww@mail.gmail.com>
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

On Tue, 1 Dec 2026 at 20:16, Andy Lutomirski <luto@kernel.org> wrote:
>
>
>
> On Mon, Nov 30, 2026, at 7:24 PM, Kumar Kartikeya Dwivedi wrote:
> > On Tue, 1 Dec 2026 at 03:38, Andy Lutomirski <luto@kernel.org> wrote:
> >>
> >>
> >>
> >> On Mon, Nov 30, 2026, at 6:06 PM, Kumar Kartikeya Dwivedi wrote:
> >> > On Tue, 1 Dec 2026 at 02:49, Andy Lutomirski <luto@kernel.org> wrote=
:
> >> >>
> >> >>
> >> >>
> >> >> If you believe that the BPF verifier can statically verify that a B=
PF program doing a PROBE_MEM access is referencing a valid (or maybe only m=
ildly stale) kernel address, then I encourage you and Kumar to drop all of =
the x86 patches you keep sending, remove all the code that BPF emits to avo=
id tripping over SMAP, and be completely confident that the kernel will nev=
er OOPS or otherwise malfunction as a result.
> >> >>
> >> >> If you don't believe that, for example if you think a program might=
 do x =3D a->b->c where the *a cannot be proven to still be alive and intac=
t at the time that a->b is read, then I don't think that __iomem will save =
you, and maybe you should not believe anything in the previous paragraph, a=
nd maybe you should rethink this.
> >> >
> >> > Hi Andy,
> >> >
> >> > I think that part is clear to me, __iomem based rejections are usefu=
l
> >> > but not sufficient to prevent the problem you mentioned. I should ha=
ve
> >> > been clearer in my earlier reply.
> >> >
> >> > That said, some of the options you outlined would be too expensive
> >> > (like walking a table at each access) and would just make tracing
> >> > programs prohibitively slow due to potential overhead. If you look a=
t
> >> > the cover letter, some programs consist largely of probe reads, and
> >> > are often used in performance critical paths for observability and
> >> > statistics collection.
> >> >
> >> > Taking a step back, we agree that ioremap() pages are also a problem
> >> > for every user of copy_from_kernel_nofault(). My impression is that
> >> > exploring a region based approach, so we can isolate ioremap() regio=
ns
> >> > in a range and using a range check to cheaply work around those
> >> > addresses would be the best fit. I haven't spent time exploring this
> >> > option, but I'm happy to follow up separately.
> >> >
> >>
> >> As I understand the situation, there's a class of eBPF programs that c=
ontain memory accesses that cannot be statically verified to be correct, an=
d eBPF is does not actually trust the programs enough to run them despite t=
he lack of verification.  And presumably the SMAP check (or the range check=
 that avoids it) actually gets hit in practice, so eBPF can't get away with=
 just ignoring the issue, because it will OOPS on occasion.
> >>
> >> I'll assume for the sake of this discussion that it is actually reason=
able for eBPF to have a primitive that means, approximately, "read this add=
ress and produce either a garbage result or zero in case the pointer is bog=
us".  (And that it's okay that a malicious attacker might control the resul=
t, etc.)
> >>
> >> Given this, eBPF needs an implementation of the primitive.  Apparently=
 the pointers really are wild enough that they hit user-half addresses with=
 some frequency and they've even hit the vsyscall page.  So I'll assume tha=
t they are genuinely completely wild.
> >>
> >> And you want good performance.
> >>
> >> And there is no plan that I'm aware of to improve the verifier and the=
 tools available to eBPF programs to get actual static verification.
> >>
> >> So I think this is a catch-22.  x86 could make an arch change (the ign=
ore-bpf-smap-violations thing) that will make most, but not all, wild point=
er reads "safe" in the sense that they will return zero instead of oopsing.=
  But it will do nothing to help the smaller fraction that hit side-effect-=
ful memory out of bounds.  And it will encourage everyone to forget about t=
he issue even while it's known buggy.
> >>
> >
> > I mean, things are already broken today re: MMIO for anything that
> > uses copy_from_kernel_nofault(). I think a few mails ago Alexei
> > already demonstrated how that takes arbitrary addresses through
> > tracing features regardless of BPF.
> >
> >>
> >> > At the same time, getting rid of the user space address check which =
is
> >> > feasible when SMAP is enabled, and closing the case where __iomem
> >> > tagged pointers are rejected from the verifier, both seem useful
> >> > additions to me. They do not fix everything we discussed but are
> >> > orthogonal improvements to the status quo, reducing overhead and
> >> > preventing potential mistakes.
> >>
> >> I think the __iomem change makes sense.  Those programs are presumably=
 just wrong.
> >>
> >> But I'm not seeing why the SMAP change is actually a good idea, since =
it just papers over the issue by suppressing most of the OOPSes.
> >
> > I think we are slightly conflating things again.
> >
> > We already shift the cost to kernel address faults using exception
> > fixups for copy_from_kernel_nofault() and BPF. Doing it for the SMAP
> > case would be no different in that regard (in terms of the approach
> > taken).
> >
>
> Is this cost-shifting or is it that you simply *can't* otherwise have a r=
ace-free way to read from an address that looks like a real kernel address =
but might get unmapped from under you?
>

For kernel faults, yes. For user addresses, it is a cost shift.

> > So we already suppress faults where possible to reduce instrumentation
> > overhead, even outside BPF. The whole change in this set is just to
> > cover an extra set so that minus MMIO, we can emit plain loads in the
> > program.
> >
> > Regardless of what we do with SMAP instrumentation (whether to use
> > exception fixups or keep the inline checks), the ioremap() case
> > remains open, so I am not sure I buy that all of this is tied
> > together, and one change papers over the other. The ioremap() hole is
> > unrelated to BPF, and has to be dealt with separately.
>
> I might believe this when I see a design for fixing the MMIO issue that d=
oesn't inherently fix the SMAP issue as well.
>
> >
> > Also, PKS will not work (since it's unavailable everywhere), CR3
> > switches are expensive, and walking a table is also a no go for all
> > this (it will be no go for copy_from_kernel_nofault() as well). I
> > think the only reasonable solution is placing ioremap() mappings in
> > some known range and emitting a range check to exclude those
> > addresses.
>
> Why is walking a table a no-go?
>
> What is BPF doing that makes statically unsafe pointer loads so performan=
ce-critical anyway?
>

Tracing programs are often attached all over the kernel, often in hot
paths. ns-scale overhead can often degrade performance, so no, walking
a radix tree or whatever clever thing we come up with to determine
whether a page is mapped before accessing it will totally not scale
(esp. when there are multiple load instructions in a program). More
often than not it will be several cache misses per load vs one.

>
> >
> > If we realized the cheapest version of ioremap() check, it would pile
> > onto the instrumentation we already have. So applying the SMAP change
> > would still make things cheaper for all users, even if (some) range
> > checks have to be kept.
>
> Again, this needs explanation.
>
> If the whole kernel were designed around this use of BPF, then there woul=
d be a subset of the kernel virtual address space, controlled entirely by p=
redetermined set of bits, that was guaranteed to only contain normal kernel=
 memory.  And you would mask or check those bits, and you wouldn't trip ove=
r SMAP or MMIO.
>
> Obviously the kernel is not just a BPF execution engine.

There is already such a feature in the kernel,
copy_from_kernel_nofault(). The whole PROBE_MEM thing is supposed to
be an inlined version of that.

>
> >
> >> >
> >> > Even if we have to keep instrumentation for the ioremap() range (sin=
ce
> >> > we don't have potential ways to cheaply activate hardware protection
> >> > on such accesses), that will still be much cheaper (perhaps a single
> >> > branch) than emitting a longer sequence for each load instruction, a=
s
> >> > we do today.
> >> >
> >>
> >> Can you explain what the sequence is?  I'm not really seeing why SMAP =
is expensive but MMIO checks would be cheap.
> >
> > It's described in the commit log.
> >
> > https://lore.kernel.org/bpf/477e2c8982a2c1f2d8cfc14dba10255cc6e49363.17=
96086624.git.memxor@gmail.com
>
> I read that earlier, and I read that again, and I consider it to be truly=
 bizarre.  I've written programs in quite a few real programming languages,=
 and, in *all* of them, you do the equivalent of this instead:
>
>         struct *socket s =3D sk->sk_socket;
>         struct file *f =3D (socket ? s->file : NULL);
>
> You may spell it differently.  You may rely on some language-specific imp=
licit behavior.  You should almost certainly use your language's concept of=
 an atomic (relaxed? acquire?) load -- most modern languages have rather st=
rong opinions about data races and you are violating the rules.  Rust will =
not even allow the racy case to compile!  But what you do not do, in any la=
nguage where exceptions are actually heavyweight exceptions, is this:
>
>         struct file *f;
>         try {
>             f =3D sk->sk_socket->file;
>         } catch ( page fault ) {
>             f =3D NULL;
>         }
>
> Heck, in plain C you can't even write this code unless you're targetting =
Windows.  Why is BPF so special that it should redefine the rules of C to e=
ffectively make that transformation, and why should BPF's users be able to =
rely on that transformation *and except to get extra efficient code out of =
it*?
>
> (In most cases the developer *wants* the crash when the mess up so they c=
an learn that their code page faulted and fix it.  I'd be slightly more sym=
pathetic if BPF's behavior was to abort and report an error on a page fault=
!)
>
> Also, in any of these cases, unless you have some other protection, you a=
re vulnerable to another thread/CPU freeing and possibly even reusing the s=
truct socket or the file after you have found a pointer to it.  Maybe there=
 is some protection in this context; maybe there is not.

All of the above is correct, except that normal BPF programs already
deal with trusted pointers and have obligations to NULL check, etc.
when manipulating kernel objects or calling helpers, etc. on them.

The class of accesses we're discussing in this case is different.

When tracing random parts of the kernel, we cannot guarantee whether
pointer arguments at a given function are valid. Static analysis does
not scale for this.

The next best thing is isolating faults for such accesses. The user uses
their discretion to decide where they will attach a program, and knows
that the memory will be valid to read at that point (how? well they
reason about kernel code just like you and I do), except that the
verifier cannot really determine that, or rely on their word, so we
have this sequence to make sure such loads do not cause faults or
oops.

Hence, essentially it's inline copy_from_kernel_nofault() for such
accesses. I must have repeated this several times by now.

The contract is that if you make a mistake and make invalid accesses,
you read garbage or 0 on faults. In practice, the user uses their
discretion to attach to a location where reading data from the kernel
object will be valid.

And again, as I've repeated several times, BPF is not the only user of
this facility. Tracing infra uses the same idea to read kernel data and
print it on tracing events.

I hope that helps.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295896;
	b=bZWW5TGJws8cAuo3/A6egwCN+Po5w4+UcGjF5oh02dcCMRFjro2n1K6qoP63CCKcu4O3
	 CFpUJaRL8rJbhzIuJYs+jV7ICVhiqUArc10LizGOUBpsQ0EN6KLtyRTED/OqC2Z+ACE5X
	 Q7CxRVTWopJGFyWRFhLZIXQw3tIeHCqyMg1VmPnVi44Lf3j1/kDJ4psTUSJL4o4Z8IC5d
	 CibSTBsXKo+4tUWYG8VjdzPbOZowg1XqvciDX7OLORQkI784zeGUbjSUtLEPmXo0QFkLG
	 PQT0Amvm8VbmEVOOrf4z3xJzZ431OIcnp2PwSelwNU0bk1YtRtTyUJXB9IkaPVPudxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295896;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	b=kLYBi7FNZGuyyLCQRioiAJ1AXUFsorlJcBTpZI77dle2OV0ykRKFWBodLv2eJIKXGj6X
	 dPt88djYlOcTfnrd980bRLALeZ8adE8tIPQ7g7da2/3me31TWjfljnJLm2JFGQHEXXwp9
	 HavxXhAfrARY0HY0BBcd8G2szBBIZ/Oa99BXeGOsSZ3Or/y7f1O34fTiYzixvqbbH2hTD
	 hoVRMX62gIRPXp/1uUHe23AXfmRTVN+QMGwDxAtOv2tXh7kE9ji9YqK3vCJwD0p/3T+Mt
	 7EylVlbrekyKrmfa4Sq0eTUtsKc/QQIF9VIK2SHNgXGEAo5XcKZYTRKlYmkD+Bk0zYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JF/iakXs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F13606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCE21F01565
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961ed97bcso23152685a.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuaI4g7AwQbiEhlLWcCXUUWuTdbQZEEKtjSSBPg/cNulBSikRaYbm/nFEwA9HjKn+l0+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sx5rooh+az/YLfJLr7SzJRfxAWE+5LoQaAORlGBgi6BYVHPQ1
	WBjSoDRmXuZi/crQGgr+rp34em0fOkStYxTv9VtMJJ7vhwbTye58/0j6L7K/7HcbPIeXyIDjbOt
	CnV9jwIp1QAaATTsm3Zxyr5SaFglIrBY=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for=
 the
tracing subsystem. Shall we apply them to 7.5?

Thanks,
Song

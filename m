Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295258;
	b=CdxLZmPFYRNZ6ZKbVTOC32y0aMPBnNm98b4ZHR0pdqcug7YAiztdJyp4NuO/KOc/hvLB
	 +kDcJH63ieacGamqd2cpDRLjToO9U0sFmjojNfOTH0s6VPLeqabnL43P3zsAjAh1uw5w/
	 Mt3kOasPg7He2rNMFjcfBS2RiHvPU1ub5dZZAl2LLUktQVUyx1+2PIlPkoOsyvCj0/Raw
	 Rfs5j3iFfM8Jn18VSwJOj2KKftdgJqVg0UTxdHSTzl3L/wBXbBYXdDP2B/l/sWaW6R1fL
	 87gyS/ZIDKYb/lI2+fPa9F0MsrOSh+VFvF5ZnZ3RihnRlAAcqOiMuyTRs285HEC0XDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295258;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	b=z2y8DcX4iNoq9kK0PDs/8kKCyJR2PF99jSmAXa5jy9v+2bM++DZ98+Bvf7P5boXOFX6D
	 t0N53q+Ui4DO8l4CdHJ3NI09JNPuRh3INHry5XkEhRprZZi7Ysr2PkRYbc/I0CjSRJI62
	 pHbTxCFoTGUY805wfwEX91vblipsIMkIZPo1Wpi9peVp/6HrjbFuCUkhMtHE0bq/gtjsK
	 vIAGHpYlynA7SRqL7MbSGEKewhYU2FhLAY5Ul/LRlAv22Ca+FNU9dHX0cQ752FD8r8zHL
	 eZp74M8z44lQ0CBUV9+REc0gdlsFqL4Ox49PI0/Pj4QsFmwSD4Jw7vgxJjNA+cpdr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3P11yaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43417606A32F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3P11yaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3391F01567
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295257;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=n3P11yaEFCiMg8MsjHUCJUPqqGxekqjQlMGV0ApdgMc4EURkzHdF6efOlszyj5EGO
	 ipBd6TlB9/SUB6alZZYxUMT2wzkTQbC1pbbxzonZGn+E80cwh3DLuz3KVlAC6IkiSY
	 FFD7sMQCeerGrXemhRmINtNqmuZyq9Do0ABzZGsBhtM0qTveog8aKVSNojkTXDypEb
	 xOoEM04SMfEToEoKU/XPzfr05WVx+p6lkxQfu5hGI6wmwgaH7AirRTSfecuiLBuqq7
	 g2tHjVb4tc/lmvo0u4bBLxmnOQSAXyVOqLG6/NzQO7vQZTURsQa3shQRywq9VsYZyM
	 0tCoOyXDIEafQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-945e6d9ceeaso20420785a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:40:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGUaDUvLT085yR5cmkKC+qXHomBWBJBjKskd3KegpbaX8n2ZPQEmRMPjSvdBGkWKo82yOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z951lOzAq4kXjmV3TQ6tB9fGNNiG5J4ldytUKp18YeA0hNpqwCH
	QpGJZwJA5fg5q0ljrYeZ7p+8l7uzUUKAtTBkW83LLZWfWsAq33EuEJizat7d4wYDLidBoc3/NKS
	7fOuKxBVoN+SVBU/XX8XSV/AQxeF+2cQ=
X-Received: by 2002:a05:620a:44d4:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94caea9f512mr105055085a.51.1797295257144; Mon, 14 Dec 2026
 16:40:57 -0800 (PST)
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
Date: Mon, 14 Dec 2026 16:40:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
X-Gm-Features: Aa3M54rbNiZCEQQQaUMllq_CYC6ksXeJZkoH3G58Izpif5TFpS3kc3YktOCgX3I
Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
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

Sounds good. Let's try to land some changes via subsystem trees.

Thanks,
Song

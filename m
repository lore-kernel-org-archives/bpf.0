Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274109;
	b=YSmjBkh7x3kvsSHXdcwa2JlcixwmOguOzm4ep35Ylxmx+9DoPWPcSTuchxdtBkSV4Oen
	 BOuP71YkSh8zyJrPl8B4tfUPeNJGg/0sHN3Kdr4//cmZLA58cONviFW3xfA+598YiJLzr
	 2uc7XxV9pYRLB4NCgU2acK5b+Db/MbOLksfnXpSawy5UBiwkgyAKn2rTYkjsxgHIUFGF2
	 IW/KGq7UXmGK5tdfPwP8TvuGHV/TXJEZscm5S7eKLWB7cU9PBmP0JjsN5OvQPdaVgnZks
	 MHy0ODme80Giox48GftCB9LHCNCFi9Y53Kt4/seOI0rhg9pjnFkWJBvY7MaXc4XKovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274109;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=O245A8Rw1tDylJKaeDQCvmEN+l/BEtqw5/HOgcHk/EQsumjVCVxbqeV5cP1uzMEjmbiM
	 zwxMVmuBLAN4rTJOX2mfHTLdOg654TUNZ8cJ/caxs1Wg5WHUovSUUBv4JPbQGWRmNcz2K
	 i28HBkRzy+zn03q+qUCbvz7XyR9LKkYiVD5jpq/CGZFxdV66/QOXTxmQ6xVHGVcuHjFFH
	 GXzVwE2vDWrABTh7aL8bDfcFXvI3EMYuBUCtB2BCc0Y0gQvNYm7m+4nIULDk5Cv0qlxXV
	 gEnyE5ytbX5cVHg3X7uyBV4wJJxA9QQVha2jwyvKeWdUEvF7XNMkoBewef0HB0Y3qHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531E9606A33A
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3700C1F01577
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274109;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CCjU9r9HWUlgoAcWQWBQkY6dc2qsaCODsDOngI57kllvo/dZ7Rcbd6uaNo45Ootjx
	 oEqnmKOeQ0k4uq8sWGBjlRX5RgQzxTgMxcnnj/+6fLzIhIGOjsadKHoIusfD9qk5LD
	 6vlNfCZBcESWxV5YDqwrnVQ99KyYBTp/bO7W4a/1q2h17ZcyH/0be3W+dPSyHfK1UP
	 bIyVocxdAJW+COskXB6DlEGFbdSnb+S+1tk6Y1DP9DwQZ1+KxWsmw3vzSTNjyw9Dh0
	 5etPWKsA9yi3oNkU/N0RpZf8X4b+4fOjfCye47Nm/H2aqjn5UZdT0ArRw0Q2j6YVyZ
	 rogpsybvGhq3Q==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f22a8515eso305216185a.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:48:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJ2zREdA6Gn8nO7WINV8/535dZdnWR9QXH3e1+B0S+w+chi6lLrVhetWycBqjDzFSC0fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rx8cxj0+U5U/y+kre9mQeQHehzBrxR/lM1n/bKBHPb+z2dYTr
	maYqDwhokNrw2jRcZIOgA+kUit0WDW2RmlXnF3wf4dRjpJG8VHLV6ACtujmtcdrwZPsxw3+EdlJ
	nAHSFsVxYmjE5Btbaeb+Zpiyy6PUD3ls=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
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
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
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

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song

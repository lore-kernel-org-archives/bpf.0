Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007102;
	b=lqWxUftT5qHt3/PJlKqvEDg7lThzwSo0e3kGAjA2nN/QFf8STavhfGTO8Ks6ZPLfR3jT
	 /z+d4JvWgojig9QIQhTnCmYRJxJHrSJBBMDjQuFIudS3wuZ4QA/ooZUzpHwwawYb5Lsqo
	 aMPANn5lH6vZfdSLBOE5aVZz2RJ/ewUmngywXG3/YmFL6blP47+iu0MWJ4ZTiZ7zltN2F
	 JWAKZsV3jUSLm+sEfwa/J6qyrneQc9g8SKjtiFyx2dsau7FfI9FwKJs/pbzl92eJfpQHe
	 hP7h53RncwIL+fTK8hveym/RC84cZN/6HP35BZ7BKhaZj8dg9uLmvU/D/x454DuHECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
	b=xZtGX9uNp53TaJDR604mQB4ek0I3z8DO4P2XQSJVTXHoP/eq2NMgzlSUC4nuBHGArqmE
	 KBRtZUMsdCnK16NIPIkiuykjNy41WZDC5LpSpsVVZKlq+Aw7zKGMhVlWFPFVAw7kP5yqH
	 AeyjTRTN9FBnchnF4hBkRH97rFV+yPbtk3aMgj6rykh1R6GH1Ij3759PbhOz9hfqmWcNa
	 MMopMOgXFeYuEm41cIeXp+yxfw+0lC9qargy9lkZLIdDi6a/g02FucK6UEkfr9diw/E/3
	 svKkqRFiok3oSqbolDUgH2YzsGM2UUQ/b/vawWj1UgBWmTbzB+S7le/zoD/PS8EC0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AFF606A33A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AFF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10618895e9.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007100; x=1797611900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=oD86HquEdjsyvWfR/ZhqfV8Xwv3D/vuZHuLD4aOVkyrvAwI6rU4KQ1hxTGdVNSsbGU
         pV0QToe6KD2spgNxRvdxwjsvQjS8OciOus2VB9m/wShTTnazhXXyDPvM3Rfi5HGfF56s
         0ybROR84jZM7F1w+xKf/WTcjWZ9TYll5Nj7Nb52xfPR6H/DY3FcHcequzD7KjFIQFJWm
         EWXlmUJ/c7kPFCWsbMc13Lj5snrTbuo0eeUD6fg7dXMVHJfDXH3Rz0kd/pH5yI6B7dj3
         m80RoJugnk9luYhqLDbEx5gOraoAwGBL/qET5q/YPx0udIAADq+9LBINsjEndYG/x8jZ
         EWfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007100; x=1797611900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=cTgwVTWMB7aS56DiJ7nNI4fg8bF7rVKavvhRnF3gHygyQSzV+11Us1VRn6LSGb0JHB
         EuhTm7+WD+KOu5yUcCo96BvEartDylTmFkBcyms/swql0Z5e55zxAmIzh4afT7wcdrlN
         h3L1xU5TKA1cc++xE17L+zKW5IbKS07mUADiD+cGweJMCRxt6asWFkftkgQj3Hx1u58J
         A91A6hgJVwf/1v9z3gPjsdP113uu0HDWVhdbxBy8h4Lp+Wlb/QMKTFNrnP9ZFXRfm9Fg
         6zTawpYR3Iyn4cVtzfnazOySOonrfJESPBbln6df5eijtZ6BTuvLYWXDCiwudJV4vZ+y
         mHAw==
X-Forwarded-Encrypted: i=1; AL+hErE/qvEkD6VF7bo2yiv0bIre/03o9S5KZ4NYZTyakpNY6Eii2smyKyYhJwhxtzIt4Q1b/wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z88HS8NOWlT09F4YagdeW4CKB2f8Z1kuhiP29BjHl110q88tXut
	QRVSOIZjtoUWyBY8sfmverMmJBfngczi1OrWQPfUNsqXFGXYZVW8brCW
X-Gm-Gg: AZFdTZepDt+eVnG/PP6f+wz/c7deivi7JtgzQ5x1KZSBrcx4C2Nmkk9L78i0zlNt6jW
	fxH/d4/067GGFovTDHFTm6acz1yeHvw1dr1y8YwIoqiXRQFLyDo1rebeVeJlsm0lFodSvV70nde
	i+JCw5MhDX4TzBUdmzWA6vdhQszneYNvKwITlf7j9Nl6f9RTS30/Vgifkf4k4F7sAo4f57vHlU1
	LejtjxJpjwGLvjEpgE8Phjfk9EpLecJskJDbo5Goo5pjsRa15/F2CBo1sabfLIBOEaS/wgTQzz5
	lM1S/ccbYlgbm/08igz32TLerTNA5Ae9z5uZZsNojSNE3HJdYpEGuXoFMiV/vlLtWpxg9AsBoVI
	avTFvYodGu0absN8gpgf6wjOr/+87/mguGbMpE+iFIj6PGsRNYf1419XT+M4V/hDxQYr1mAGtaY
	74jHO1l1QtK2VbfgZR63oH1oCcgtR989TrMSVhCIouMq6rAKcv/L0mTeqaLtA3eNbS/2xBcEIeh
	JWtTq1RTZnjAARL/J8olEoCnH8qpsy6cYMJiunszVeruwxTqRrWhlUEX2k5LMIFfXxeg0LY/UPq
	RBd6yBIA7FXu2uMY41R/a6l+P0r3rUgPQEUi4tNhvygIFF6fdQjg4HnxNsLq6FNAgA==
X-Received: by 2002:a05:600c:3f18:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc279a1a21mr56619805e9.1.1797007100279;
        Fri, 11 Dec 2026 08:38:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm49102275e9.11.2026.12.11.08.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:19 -0800 (PST)
Date: Fri, 11 Dec 2026 16:38:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, Christophe
 Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)"
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung
 Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261211163818.108a6263@pumpkin>
In-Reply-To: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
	<20261210100636.08ecfdc4@pumpkin>
	<CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
	<a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
	<CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 10:32:26 -0500
James Houghton <jthoughton@google.com> wrote:

> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wro=
te:
> >
> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
> > >
> > > If we could make "runnable without an mm" compile-time enforceable,
> > > then I could get behind the static analysis argument. might_sleep() is
> > > a useful preexisting analogue. If might_sleep() could be made
> > > compile-time-enforceable, then we could make the current->mm check
> > > compile-time-enforceable too. =20
> >
> > I think I'd also prefer a compile time option here, but perhaps
> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > turned off in distros and mostly used for debugging, while
> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > and by kernel/configs/hardening.config, though the default is off.
> >
> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > itself, as both the current->mm check and the object size check
> > deal with runtime detection of usercopy bugs that can lead
> > to data corruption. =20
>=20
> Putting the new check behind a Kconfig (that generally =3Dy) makes sense.
>=20
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>=20
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.

Hiding it behind EXPERT doesn't seem right.
Isn't that usually used for options that are likely to break things.
Can't you just make options like HARDENED_USERCOPY enable it.

David

>=20
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)
>=20
> > =20
> > > +static __always_inline bool uaccess_should_fail(void)
> > > +{
> > > +     return uaccess_without_mm() || should_fail_usercopy();
> > > +} =20
> >
> > I'm not a huge fan of mixing these two concepts here and think
> > keeping that in the caller is more readable:
> >
> > @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from,=
 unsigned long n)
> >
> >         might_fault();
> >         instrument_copy_from_user_before(to, from, n);
> > -       if (should_fail_usercopy())
> > +       if (uaccess_without_mm() || should_fail_usercopy())
> >                 return n;
> >         check_object_size(to, n, false);
> >         res =3D raw_copy_from_user(to, from, n); =20
>=20
> I agree. I'll fix this.
>=20
> Thanks, Arnd!
>=20
> James


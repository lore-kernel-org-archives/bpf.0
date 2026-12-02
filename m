Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=CSQixQcpxpxpCwoiY3W0686MYpQRaPIDrpjzNCHu5W6Lkpwe1fHq0MzUn8jo34uxHcLE
	 xfvadE0rNNNDrkGLD7c2c3ECqP1MqKrGMW1sUjxYBL5K4OjgJVPdt/9qIzf/Ea0i8A8DX
	 IAY+1wRZKy70JHPZE3MU9zaueTGSh5w+okq9pVUzXDrktw5yaa0J60hD1p4RM+7mHPXYG
	 m/4zgG2ONUXkqnZMq8XrOlNOBUlQf+Pi0CjBJwygo8g67Dlj52+8gdJxRcSWYyRBq4uRx
	 j8sxoRkuD8F76ON0/Vkkv19iSM5RyotgABN1FiXUCkot5GByjrWUP6OncAFDiM7FvRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=VRCV2HjIC+IrhRwMHYrZCXgqRDihGJvXZFcb9qyXUn70mhkr0wjqjunVJZizDEycMVJs
	 yXXctWU/HO+WEwrqS+v38Bj3OqGA8RL/jm95+2qjIPhEKAkjqKFPB8g08/Eu32P8HcWOh
	 6tr1H6hKyHBjRX1kCEhGJ//RfdGjxQO3u4elNRi/ZjcyZTsXK4XZepmylN0v/8GI5S+Hk
	 nhHzK529E1nqWrWsgwN0w6U1rNMz3AGup/a1b83U7RyivaUrdfk3HOXOnr2horOwL54ee
	 z2C55KfrxcDX+yJ0JTDq6vrjjCMAV+E3lDCUwEn5J3d14hFijcQfR9AVWN4fnkuhxtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B66606A332
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B66606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283467266b.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=OkhcZXgerTEDZ+eePNQTedXvpcmTchS8/h2uJF40BuMJ5M8SdP2N2aAJ94QV7vzBId
         U6Z0LwK0msOdyEkLDuJsxeI5MlgeLASJeBC0u5EeNdr1cTwpd6YrXWMN2okxdnC4FGeo
         xreOx13wJUotKN577ChRtXs5htDNPvpqR5y3XAtRLncx9uqXOaL+ksvWqtZVbzEWtM37
         UU8FlZvvLYnXyI3FUgxxwLZz8f62CuaSle9j7Q6EsfvVzgXAIpi0GfOKzz7z1bTe/qSE
         vrGwAbBsBjOgnN/1eITtdDasRFdf0mo6TZ6mNd22AfyL1tw/fvpctnzpwluFUXlush0X
         AVKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=WwfWeOPvv5Sf8AWD6dGj7PcAqlHQgq6C0VNVpMN9mOg=;
        b=XPx+XXaKhDkCeJvyzvDXxlgxjM0BQ0iWEM22oXD0s4lADUVMB3hHcoCIfI/jPY8bx4
         Q7zugYf3ayBk+OtvqNGDG1nd0Wm/u5SIoRd5NPsmsiE/b1XmjctSaP7f/FPi469VFr/7
         gNXyrmITmomOphpWeDPWnWSa7/1ewSiRQxM2ZXB52zzeehBGUpEEmvu+svlgC1uTcdMN
         QzCyMR8ukH0fZHQOSEFO/p6vPi88kI0NHE0CippzjcCVlDrB2N6j0A4WyVQlokgqSwwX
         q1tRxdu0rKhOlk5r5WpbuvGNRkLpQfilH4LU/ZymV7AVpPxU5MmpGt1BH2E0GsbFS0HC
         X5Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=MEdpjdSaRKM/woC61j1fOuOn7QQ6ePtColk7TLg40CyAyPrwA+A7nGAozPDoU8rPH9
         89TMSE1P2p8/SGOW8Lwvxvhr8It1IQJLkf+qXfGJJU/+yC46GQ8YcFgaLDGiqRroOI/P
         ziAURhVILF5C7BVTH1zLzHDdlJ3D1YY91ZJyjx8BFLX9Qnry/y46tOpbxXQ0sOGznJXb
         0As8OYOB/jUN2jRmB7OUxRo9OHgDN1FeRvqNp0FwmjTjGOVtn7QRnXsO9NKOBPENiAiq
         mL6Z5RTQtZTDcKRlxbPImjTAwp4q+EEzkDu+5FDXVXIncoXc6yPsMAy7/aHyDseltysf
         rc7w==
X-Forwarded-Encrypted: i=1; AL+hErEtw9YpRom51V2C4Ul0j2aahTpkqHPAndCuXodtu+qMgEAu/zsXuYhDG/oy82yaYqm8Zlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xsP+YQmzhFu7nrK7xWdmKA7XoyN/lAv36+y/sem10jBx7zUew
	scys8nIucAZVdGQdPpkJVsPr5DXJDiPVHOplXGK/I6YGuyXZnavYdvjS1tnZIOAKeQJ2lMsT5ie
	Uw1uvwt6xF0f47CCvYggCgSdSWgWmiJjwhPb5ej1g
X-Gm-Gg: AZFdTZc/+sVq0TcDqo96JEXEKg8DbOF503AU21CeNcEUf0A3O1BL0U58ishRYAx4ICO
	bFu46eyo56QSk4/sNtiVaqxBJbn4+xHerkQMyzYa5Pt/05k0vs7Wtd6mFFuV+vHH9GpwISnw95f
	OdrtDOy3uXXKDJIB8Ny3lBqtWFhWlAleZGH/WlMPQRIStTMsfZVtzhk/XZkjG1QZiNOK7wYQRSa
	mlMjXb61orqKaQO0jCWMQs1hUs7D5udhE7BQ5l7DkTZXH8YHAuStYsoZ69XIlfdq/nsHqt4esGn
	COvAJyQHVrv7shEAkO/qJTAgKZTAqxQY4rMON7nnEvBzGlUGbMCWor+bkxON+ab05IayQ7i1Z/T
	hcRr6b+8hn54ExS92chzFBqXkbNiNzArnLhLgCvQVu1ohHZJOgU5jZxxEBUymXjcormDPexr5p9
	F7BnbuW2fsqRdythnpRjsHom/N+24+bzaPMd2eZp4+BwXA+/jb8AEoRCw8vF9slUKgB+Zq5T7ci
	Uosy5uu
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!

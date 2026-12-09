Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843001;
	b=SMiomgHq1h8RJC5hNH+nJfhNjV4Qt7yHJhVC8VSBO/T6daGsU2KJNTy7mWc8BMfMRFj0
	 FirQedkAR0kU+9DkAhekGWVl8uElNLQq2Q1Lh49MUkvB846Zg1nY9XvIrgYdbTPkLIB5r
	 Ciy9vFSQEyvIFTmJTfuL/1xs9FGVIbSJnwZ9mBJUgAztUOjlWO44IV8F5BjWs7YFoBwHx
	 JxBa3MUKGniKS085EMhumkYhWDdRO8cpPywmUi9fDOMrEi0FSSfSQ+XfXEf2MIvLhZ4Kh
	 p6Hbo2YwfJZ4XboGrV9t1hPhboSKZi6SgIN7oH1bKppf5LYgygpUg9gz2no1tB0509w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=bVxqrlQo1PgkoyxRoB0vhqmhb/9uTBskGSF1L/U5NOf2RVKFySrxy1xaJ84uzmUz12PH
	 Nr8B587cRnUGGZ5O5+tbmgcwJwnzdo55tYeGHjp6HH6l6OwaRKSMi3DTU/yK9+shH06BP
	 nTzfadv/M23fZvM8YFh4ybHJPuUDiitG5/P4hdnby0XXMTkeJ7Te/MSXXX54KxEAviwfk
	 1mPWaEDieKIeazBl68Zm39eZovTYNzed33fZ0if/V6sIVIuxzCcmYAY6hNaAzDvSc4nMC
	 fmJHoC1uvgTRuHkqXzHNF0jxTliF1xrIecVvOzTI6srKmqYiN4xvKD2XorvzZbszGvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458C3606A681
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458C3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so182788166b.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=bZuEOG5/doEhFf5dtlRR6/yTXxgmTYkl5wdD6YukeujUBNfYMiCRuUNs03Jn0mosBc
         78jpO/l0NF+oZ7UnVBE4N2wOsWWKfDgQ5mLBLgGmagO8BPa5CtMy6trQJ91jryn6LeMR
         4ppbTJ3kfayzIEuPYWBqEkScyt3lYtyifvb6F3+HgwFpMfzO485XdDeILYd16mXCz8aJ
         aQYyUxWgBxLh7gGMbKYlbD9fXqEnbwrcxNiHbASF40DzhkElhsZE4J68YmMaeT2fygkl
         nJ7+1/6lB7Y3pR4PDILLQfvKIIzoIgFrdkthCAVji1kM5ei8qSdktt+0xBcQ6tOlLWkD
         LsXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=i9DXrzlIc1ojOhqF6DVJhPYvZtFJNpe6bvDTPb8DxP0=;
        b=EX3aQknET2WJw4vBn5u4wLAETcxTtBTKwiF8DmIX3CtO1i/T+ElAREiHRuScX3mhyT
         jcPLKTh4YFmH5op3jaipNbKSYuqAFo3+H3SB1Ql1Z8heVIwws6Tx8MYUZro9taWxbvvN
         DbkGFWZZFzreRppJNsKCB7G1N981R1bLd2gE9UYcmHkcQjoGfKVT4YI1FsxK13Wr88xU
         3ndDxmoPfGKwo+88cTk8nKD/IkI33ShbdM2DHRIEtvVdFQabIH+7R1+7ISf2/9ndWMOD
         PwrezhBArILLhHpozPrzkZSQ5tlldQt0pBq9YBrLxBHrCHd6Be6ugUnBkPaGDtnRwlM7
         uoAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=1vhziPkyNqqKsSbJAU9vBGfLsj+9ZXmOusWaKLOXYh5kuAwHpDM6Cs5hJILvp5EJSD
         B40SqnieOZyv6yU/t/MLhlGlnsbum7Q/v2HXpYX+jZTwL5DShl7RyPrsDWUT/TlkaDyf
         f0UpU+xaz56OTIsaFsdO1zbotCH+d/q6vGoDFucaa2ZVKoMdFVJyT7tqxDzc86fiXBGD
         /9D2yrNqPaNiDsVzunzR7j9y3HSRPVujzgQ5DGAfJaJ42638XGyxY7nUwzbbWrv7jdZj
         LarkbuRzBgsNycyY+WdFDAJF/+kz/b2+aMzK4MTKluVTnQ3DlEfWEshMurAdaL5vdJKB
         kJjQ==
X-Forwarded-Encrypted: i=1; AL+hErH/H3zBXDAknv0ErSSTM1JJ733VZHM/KsRs1kSeKsM8ioeZAWSB3V+eirHiaXcxjMcCWac=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSQQZ1ZjyiKgyDCttaHKbs2msKktkpJ6AGZKMocc6BUpEZO/nZ
	Tey2TJcrI6e+6JYGSMUfEgkSUzazquIbvmHxfliNmjX7Zl8r9vEi7JGLWNCwX5dYTDOEcR/hGFd
	YmTxNxGUlGxKEWSg1i1rCfj97J0T87c8WKBA6BYwM
X-Gm-Gg: AZFdTZdVVNNXK/FsfTIFGn2UxolkoaIrGk9qImSS7kaFZB3PX3ptQRSiR6OR12xrld9
	TNpVaZrX8IcA+7e33Yk2gfIAht50Xx6RjkfDUM8kUqm8C6bdJQIzpBBDv1Ud7flMmh/89qJZzch
	wNlpE8VJixvNEsMpGGpe2B5roTwGnzRPcUm9HBgZcQJf5BKvE1drlxmQaZ+CWMbiBc0i7farImo
	n11ZR6bWHhOAQ+KUhgc4KhY8sdgFZ14jVj8Jqwi4+dKT512vnkRNjVhLGqR8pmCJp3fjIitm8w0
	sGYGztxIE+vXuxc8U6dYb43Jiyf3drx6R/LOqebyBujtugiDeC8MGK+oM/0mxnpaLUrykWQ6kk+
	Fz8B3ZWMWe5g5ORfKLZbM/My6YOWbMSWmJeqMTL6tRaT0tBhqm/4m0rKb6W4C4LaRB5QdJC3UwD
	WjPgFIeuPsRrw/jt50IILh77MQDVwfGGZt0PL3zR4x+Jz5Ey+E5q6WpIbF5sQnZAgrULC7CUSI8
	NJzU45vqPghTURu9jqNEtDiOo9whKTCrQ==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.

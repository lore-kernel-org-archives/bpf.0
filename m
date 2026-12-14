Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266327;
	b=FKY8+VGTiKnyDoRg33fNRns0Pfk8PL8+Poc64Fnp6aVUBSyWe4O1iIt+jcjKG2ZB1VUD
	 zUpEUoV5h8WUi1pujlW7HNEVASZHs/L46FN/UXKYcsH9hShrBdUYoD5Wdi4FnblaBLMYS
	 dIUdY4CRvKQuu7kXuZ074aBKXl30DmN2u9gLsjaNPJ52go567t186n1bDB9SqdCWMOWFT
	 1xrrTdEjUxXnwPry2tswu6HWk/i8M02vlh5g8unfB492Z87BDlosOCTYliSh9I+13lnTp
	 c3i70SQ+mLn3UCdlZIY4624CPEErYj6bANGMOkE+5LS7HKlOArnY0dvnTNNc+pLBfAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
	b=OJUNLECGFWAF2z9d2i0Cnl56K4WLphdXDy3EP+a+n/0bBdogSdTcG4dzGuojsoEPbZ2r
	 vIPRakfeR3xDjS/leZ0eynqC4fIaziObOEe3q0qkzzJS/IRI7BGS33AmGN40e4lkV6f2c
	 P/Tt01UXSNyBMIX7+sQKpveG1RJUTMofpiG6KGP0OdTN3SWjdZJFM80bLLdtjJ3O2/lZU
	 XjOgKL4FI3RpL3HiWwxao3nl8a3RvP+qg0Sg1xm0g3h2fXoooK8P+t/Dlty3+mVv7IVG3
	 djgAQA1R9JJYircMVgNoowXGmbVgWWZqWir+3YLOsjucZurNaj+/HXowGuy7d3+bGGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eU/nXHCa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCAB606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eU/nXHCa
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so20401cf.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:38:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266326; cv=none;
        d=google.com; s=arc-20260327;
        b=BkbkV1/9Pwd7IC2mTNlDNspTYGMoTxuTqmq8rbG9gJjk/rDwOfsJeUIEeRCZOmxWGr
         0b0UfNCBfjVBjz4pgfVBzoybgb4v27i0b2tqFkakXNt5+varFRaQ7We2aXwnvNVN/mED
         /Za0HprILmXC2j7gOIwA+TU/Fa1GlYD8EYMQBu+UJBQ8S6BpD91Fde5jG3B0YgBHakd3
         XBqgrwvS5TsiSNlM1JUpenWrsm9Hx23KNA3VsluOtBjtqBF9WbQOFij+p9aBPA9rnFjI
         /8PtLfI1vKnPElmvjH1v+d/KMNM7tjOW/XQHw+OMuUHiiKZFZ1KJ2YwiIXxftAe5HStl
         LuRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        fh=3GMKzo0C4+dzRcVgSV0rZZvcxUUs4SqCTvpXR1xeWJI=;
        b=pcKkuorpDTePT7UC0ugsAIx5tiKRRUbPiQGdaz9kK68cMUEb1hAf67HIWkCRHwGFYj
         d7Vq6shjwIkVZmcQsceDLuerEYeQjDiY48SDitLpBUbnyhv3an45xs2ic/2yBsr9fCgx
         D49vdhzr8I56rh/eWx405pppJcKEiJpPP7OO9mIYBHr7eM2qT+AcvwGT/15Uzi4Z7gNu
         5eVcmA/Eh3/iS4XnNkRfrXApyG7+agHxkDA/SxKHtduYG4ohJg20RrqEi38aXqtmNG+M
         87hBkjpwQMrO7S+++643XbqzKGSq0deuKkTZ4LEJDz3q230vCcjZzKOBiX9UxNCE5WdW
         7lZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266326; x=1797871126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        b=eU/nXHCaOFt+Drfk1Ja+3/c51IeSIFiRHOcoRY78G7rKklMOgG9Hv+kIwAHpFOhc13
         rkUm+90iqRbfgl29sooYEMRbwvNb3Ik14gN0cGx1NqXqklZ8wT02NOgxWRMgUpBtbJ6n
         YT1sOVWGx6Vc+fWll0Utn9mhLjHEL5rmAChLNFnVFu5Ff+q0L49NSQGhCiKq/usKc/bK
         f6GcNyjfbCYRfjXIaL7aCmadbnQKdkQYF7LY06M4ykSymuIbTUWPZj4wO9the1llke8k
         +XCbTvs2glAcOr6/LqVfOHhw4VlNP9XcIJ+BkoGrmBBCJsouTzD2TNH8UALvi9KIlRW1
         LmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266326; x=1797871126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        b=PuaDb1h11f1c6KtPz7YIg/SLp9LtY+xW842HU4SpQjIJNXp0RMUDdXg2SIE2/Wf1R3
         wmnU87THyf80cQYaXhUwkYSijz9VT0l4IpAm/tX07bvb0F6ckqpvztZLYNGf8uU5ddgB
         /Y6O4o8sKrF3xltFLFThrnXEqLTnAb5WPfsBP2F79JrEEcxkH12Rwsr1fCz182AUpZ1D
         A32AhSnW0UwRm9h3NNr8vNmFusppesvENjEs74/3fhZU/XQjmTsnGTGvGF6ECVj7kE7/
         6p/22NjhVf1o4QqzA8D/hlxWS12t0c+z8rYUE6RmCkwQGfhCZ9JI95MlW+1NxPSbEVAC
         6QCA==
X-Forwarded-Encrypted: i=1; AL+hErG59CBT6hE8y+zdqZrOJHnvMW6RYQys6bZzTnt+x7WO3OoGAK/GDNJxBHp8zbPVKi33DY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BHaqM+jCa1dIqB9CinOknhN67WymCSFx3ctX4MNALmmRUUmoA
	mQYd70jXhlCKosr8/91DjZGcbmKJnZOPGltlxk1BAnhEDfMOqEWxvK967ujdPwJ9kMNhtZDRJFs
	4D3K6wr4gRTiG1VfSRdeI4h/yh2LhaHe7CobLHO56
X-Gm-Gg: AZFdTZfCmBKf8oE8g+yH0ORrcGI/lNgjgTieINOyode3iH3Mj/TcLCSH02llLnD9NoQ
	zQKj2eZFBKwEOCCsAhWXHRcVFmgLG3C+BHpjN9Chk/a3AlDQwUbwS8SlP1XlM8fjX9eF0YyCVUP
	T8jFY+zsBJNgy02gxs3V7K9LXNL7s6t3t2dZipAyXdc5FnAztR3wmC7/igUWodo4Ogd7ZtoEGSs
	Fuo16JPjfepp9NITMmZTPOqVr25oIHmhp7iHBLPHBy925btXDnkUbts30Clw03p3BcS6f7WaR3X
	FZCY9LP7/T8VoAbPieT+V4lvWO3iO2/zV2zvMweTCf3BK0stmkGdhivNg3B5R+44WdKpl+qolva
	s29I6XUjRw5WBBNNzbBzX4LdR83KMjshgrBPs6ljqPP5b5SBiFsKsY7T86Pz0XkK0jlZSP4kYiB
	bEJ/5XXdE8dKhf/ch4DxMoukCBRC5NNWqYxt08OQ==
X-Received: by 2002:ac8:6f1b:0:b0:560:21c1:cbce with SMTP id
 d75a77b69052e-5602cdd7d23mr552371cf.13.1797266325435; Mon, 14 Dec 2026
 08:38:45 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-4-surenb@google.com>
 <ax_k8ttX9QFZuWpX@gremlin>
In-Reply-To: <ax_k8ttX9QFZuWpX@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 08:38:30 -0800
X-Gm-Features: Aa3M54r4Kos0URt3br7Aj6PVj7rvstk1RjyP-PwUxzMRPV2ikdK-G2UpELp0GUI
Message-ID: <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:55=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:24PM -0800, Suren Baghdasaryan wrote:
> > The BPF task_vma iterator cannot use lock_next_vma() because it can
> > be called from contexts which must not sleep and which might have
> > interrupted a holder of the mmap lock, so it cannot fall back to that
> > lock.
> >
> > bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> > the fallback, by walking the VMA tree under RCU, remembering the bounds=
 of
> > the VMA it found and then looking it up again by address with
> > lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> > hold a lock on, has to step by PAGE_SIZE when those turn out to be stal=
e,
> > and has none of the checks lock_next_vma() performs to avoid missing
> > VMAs when the address space is modified concurrently.
> >
> > Provide trylock_next_vma(), which is lock_next_vma() without
> > the fallback. It never drops the RCU read lock. Where lock_next_vma()
> > would take the mmap lock it returns an error instead:
> > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> >   iterator left at that VMA so that the caller can skip it using the
> >   new vma_rcu_iter_last_end();
> > - -EAGAIN if the VMA tree changed during the lookup and it should be
> >   repeated.
> >
> > lock_next_vma() is now a wrapper around it which adds the mmap lock
> > fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> > is now called before the RCU read lock is dropped when falling back,
> > rather than after. This is safe, vma_start_read() does the same
> > (calls vma_refcount_put()) on its own error paths.
> >
> > Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> > it cannot lock, but now takes the end of the skipped VMA from the VMA
> > tree instead of from the unlocked VMA, and retries the lookup instead o=
f
> > returning a VMA when one might have been missed.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  include/linux/mmap_lock.h | 12 ++++++++
> >  kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
> >  mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++--------
> >  3 files changed, 87 insertions(+), 45 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..cd5cf930c457 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                     unsigned long from_addr);
> > +
> > +/*
> > + * The end of the range occupied by the VMA the iterator looked at las=
t. Meant
> > + * for skipping a VMA which trylock_next_vma() could not lock.
> > + */
>
> Should be a kdoc if we're exposing this as part of the API.

Ack.

>
> > +static inline unsigned long
> > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > +{
> > +     return rvmi->vmi->mas.last + 1;
> > +}
> >
> >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> >  {
> > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > index 2ee7b3b3c10b..202c715b7a2a 100644
> > --- a/kernel/bpf/task_iter.c
> > +++ b/kernel/bpf/task_iter.c
> > @@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_=
iter_task_vma *it,
> >  /*
> >   * Find and lock the next VMA at or after data->next_addr.
> >   *
> > - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
> > - * containing a given address but cannot iterate. An RCU-protected
> > - * maple tree walk with vma_next() (mas_find) is needed first to locat=
e
> > - * the next VMA's vm_start across any gap.
> > + * This can be called from contexts which cannot sleep and which might=
 have
> > + * interrupted a holder of the mmap lock, so lock_next_vma() with its
> > + * mmap lock fallback is not an option. Use trylock_next_vma() and dea=
l
> > + * with its failures here instead:
>
> I think we don't need to talk about what function was considered and reje=
cted,
> that made more sense when BPF rolled its own, but now they'll be using an=
 API we
> provide I don't think it's really necessary.

Ack.

>
> >   *
> > - * Between the RCU walk and the lock, the VMA may be removed, shrunk,
> > - * or write-locked. On failure, advance past it using vm_end from the
> > - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
> > - * to PAGE_SIZE advancement to guarantee forward progress.
> > + * - If the address space changed under the lookup (-EAGAIN), look aga=
in. This
> > + *   only repeats for as long as VMAs in the range keep changing.
> > + *
> > + * - If the VMA cannot be locked because it is write-locked or has too=
 many
> > + *   readers, we cannot wait for it, so skip it. The end of the VMA is=
 taken
> > + *   from the VMA tree rather than from the VMA itself, which is not s=
table
> > + *   without the lock, and is always above next_addr, so this is guara=
nteed to
> > + *   make forward progress.
>
> Good to make that explicit!
>
> >   */
> >  static struct vm_area_struct *
> >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
> >  {
> >       struct vm_area_struct *vma;
> > +     struct vma_rcu_iter rvmi;
> >       struct vma_iterator vmi;
> > -     unsigned long start, end;
> >
> > -retry:
> > +repeat:
>
> Nit, but this feels like an unnecessary rename?

Oh, missed this after refactoring the code several times. Will remove.

>
> >       rcu_read_lock();
> > -     vma_iter_init(&vmi, data->mm, data->next_addr);
> > -     vma =3D vma_next(&vmi);
> > -     if (!vma) {
> > -             rcu_read_unlock();
> > -             return NULL;
> > -     }
> > -     start =3D vma->vm_start;
> > -     end =3D vma->vm_end;
> > +     vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> > +     vma =3D trylock_next_vma(&rvmi, data->next_addr);
> >       rcu_read_unlock();
> >
> > -     vma =3D lock_vma_under_rcu(data->mm, start);
> > -     if (!vma) {
> > -             if (end <=3D data->next_addr)
> > -                     data->next_addr +=3D PAGE_SIZE;
> > -             else
> > -                     data->next_addr =3D end;
> > -             goto retry;
> > -     }
> > +     if (IS_ERR(vma)) {
> > +             /* Skip the VMA if it can't be locked. */
> > +             if (PTR_ERR(vma) !=3D -EAGAIN)
> > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi);
> >
> > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > -             data->next_addr +=3D PAGE_SIZE;
> > -             vma_end_read(vma);
> > -             goto retry;
> > +             goto repeat;
> >       }
> >
> >       return vma;
> > @@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_=
vma_next(struct bpf_iter_task_v
> >       /*
> >        * The verifier only trusts vm_mm and vm_file (see
> >        * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
> > -      * on vm_file; vm_mm is already correct because lock_vma_under_rc=
u()
> > -      * verifies vma->vm_mm =3D=3D mm. All other pointers are untruste=
d by
> > +      * on vm_file; vm_mm is already correct because taking the VMA re=
ad
> > +      * lock verifies vma->vm_mm =3D=3D mm. All other pointers are unt=
rusted by
> >        * the verifier and left as-is.
> >        */
> >       if (snap->vm_file)
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 83dda71b59c4..259fa11d96b0 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const st=
ruct vma_rcu_iter *rvmi,
> >              !vma_range_is_empty(rvmi->mm, from, to);
> >  }
> >
> > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > -                                  unsigned long from_addr)
> > +/**
> > + * trylock_next_vma() - Read-lock the next VMA without falling back to
> > + * the mmap lock.
> > + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> > + * @from_addr: the address to continue from, normally the end of the p=
reviously
> > + *             returned VMA
> > + *
> > + * Finds the first VMA which ends above @from_addr and read-locks it, =
confirming
> > + * that no VMA between @from_addr and the returned one could have been=
 missed
> > + * due to concurrent modification of the address space.
> > + *
> > + * Never sleeps and never takes the mmap lock, so it is usable where
> > + * lock_next_vma() is not. In exchange the caller has to deal with the
> > + * cases which that function resolves by taking the mmap lock.
> > + *
> > + * Context: The RCU read lock must be held.
> > + *
> > + * Return: The read-locked VMA, NULL if there are no more VMAs, or
> > + *
>
> Unnecessary blank line? :)

Ack.

>
> > + * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVERF=
LOW) if it
> > + * has too many readers. The iterator is left at that VMA, so the call=
er may
> > + * skip it by continuing from vma_rcu_iter_last_end().
> > + *
> > + * ERR_PTR(-EAGAIN) if the address space changed during the lookup in =
a way
> > + * which could have made it miss a VMA. The caller should repeat the c=
all.
> > + */
>
> Yeah, again I really don't love ERR_PTR(), it's just begging for people t=
o screw
> it up.
>
> I know lock_next_vma() already does this, and actually I'd love to see an
> additional patch in the series address this for that too, but can we just=
 have
> this return an error code, and provide an output parameter?
>
> Like:
>
>         int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_a=
ddr,
>                         struct vm_area_struct **vma);
>
>         int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long fro=
m_addr,
>                         struct vm_area_struct **vma);

Sure, will change.

>
> > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                     unsigned long from_addr)
> >  {
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> > @@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >       }
> >       vma =3D vma_next(vmi);
> >       if (!vma) {
> > -             /* No reason to fallback if nothing left in range. */
> > +             /* We are done if there is nothing left in the range. */
> >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG=
_MAX))
> >                       return NULL;
> >
> > -             goto fallback;
> > +             return ERR_PTR(-EAGAIN);
> >       }
> >
> >       vma =3D vma_start_read(mm, vma);
> > @@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >                       goto retry;
> >               }
> >
> > -             goto fallback;
> > +             return vma;
> >       }
> >
> >       /* Verify the vma is not behind the last search position. */
> > -     if (unlikely(from_addr >=3D vma->vm_end))
> > -             goto fallback;
> > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > +             vma_end_read(vma);
> > +             return ERR_PTR(-EAGAIN);
> > +     }
> >
> >       /*
> >        * vma can be ahead of the last search position but we need to ve=
rify
> > @@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >        * not be there.
> >        */
> >       if (from_addr < vma->vm_start &&
> > -         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1))
> > -             goto fallback;
> > +         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1)) {
> > +             vma_end_read(vma);
> > +             return ERR_PTR(-EAGAIN);
> > +     }
> >
> >       return vma;
> > +}
> > +
> > +struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                  unsigned long from_addr)
> > +{
> > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > +     struct vm_area_struct *vma;
> >
> > -fallback:
> > +     vma =3D trylock_next_vma(rvmi, from_addr);
> > +     if (!IS_ERR(vma))
> > +             return vma;
> > +
> > +     /* Wait for the writers to finish by taking the mmap lock. */
> >       rcu_read_unlock();
> > -     if (!IS_ERR_OR_NULL(vma))
> > -             vma_end_read(vma);
> > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > +     vma =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr);
> >       rcu_read_lock();
> >       /* Reinitialize the iterator after re-entering rcu read section *=
/
> >       vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo

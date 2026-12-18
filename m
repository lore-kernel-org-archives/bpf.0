Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612142;
	b=hKhd1C8EsqXd4BsYeImvsqJsZ0tQmITXm/RLTP+MEtFsjEWsk/Ld8WSJbjZpE6HOSeRX
	 VNVd+SoBJmsHSJf5RtLpmHi4r3gCQ/i0WTYAwxdWe37NI2MEIjnt2qEUDdR1SJ4NrS4K0
	 kU1jZCfM6E4IR8iLhcRu+EyLN8bDgGntZK8l+5Lag/+lj7tWoiDV+pZEj2Ru4v0JndTj5
	 m0GsOMD5fPthwu+8ZeG51wBE+JyR9CeKinuVWIwNbCLMm0EDxa3sNgVAH6NSsLu2CZtk+
	 nf8Tv8SylN4RUgmo528oH4tB1LcT/t7YQFnRGxLn70fgHNpaoIwmc0nCSnk1qIfCxLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
	b=J5WjSTBt5adx9/c3NtCbsVwQ+owt74HscWQDY6RGO31khN5lj+IyhBC0rmjjSgYrvTSc
	 9mSNbPge95jQ9lQN1SOErzJRpSueKFkhgHZw/0FfWm7yXrhRt42UwO9xt2QvEzVtWz69w
	 zIi9w7Wbyhb+HWYrQ13xI4KZwC5Xh2JzjAGtlsMM0peXA3kr4khoV7+DGYLQVSVZzI/sa
	 EXnwcvEIKtTYEOrpmNoj5oXfszi7ZlQ0ltfK8bN9qjfELqawb9lH32ax52td2TO0eZXs+
	 Ipa4hv/AzTDpJv9VUOyvfm9tNcpmSoR30GSPtUCHPczjUbSSamU3ESw8Vg9cnhr2u5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBGE3dc8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8EB606A698
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 16:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8EB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBGE3dc8
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5605ae666fcso23711cf.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 08:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612137; cv=none;
        d=google.com; s=arc-20260327;
        b=GMIFv1zsT5v9UBVASYkss4vBL3tcLv8j2wZ1/jUO93bxOn3GOD0rwRzJYh5s2Ng1w+
         TZW1wE1vznU4Q22wQHiVzH4dY1ea9CPuq8tUaQ9Z80SKMndi9QG5A9WnoeP3c48UOPIz
         ytqV+8r3XUcJXFj5QZ1Myp3cIkWLMKnx01Fq6hEj2EF/rPXjh4WLJd5g9V+2G25HhKgb
         4n9RqCjHwRHkqM7Wjy3V6n7w1FLlj22tAkrjlmTzr0tFL2cB9lUVTlO8RcvC3dIdXIam
         L1hEB/8vCaw6fJ4CN/1gjo1xZ1LtXqZq5KngJ1N7owyi/vsMD1JQoF+Ofj9IU7co/nDe
         eykQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        fh=Sud6zuCVS9pTXuLrFvl4DKIn7hBjfevmWdnfKPdN3mc=;
        b=c/TiizZZt1ryvl0rWXmD/vBt+buCUHqZpbTHtdYCXa1OZQ3NhyhfQzoV293tz1VrZo
         MksqTNVKbIakDTFPq4jWToCFGerEOaOIrve1kUwml8qwhT3Gqow8HuosN2hTcwJM8mNu
         bxfVkQa59dptscEgcucTdrvLGarm9L4ywYlOZ+7FDRL9jSmrUoTBmhHlS4KsLQstdc+e
         UTNb2Nj7wuW+5PjvCWk/nMQy4838VolLlFU4maq2KxnzLCxmb8KqJQOhpDWogeIAiNuQ
         h4yVVqFPtY2U/h+Uw0LcE08RAYHbwzZP+NNOP0WEJ/LKwhzpesggzjo81h1xqqtsvbyS
         oGLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612137; x=1798216937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        b=cBGE3dc8qc8c1kjZthWu+f8kyYQ+hKXWhCNLPST13ylv6KjHBWl0skURPjA08RqhUD
         Xcy2oQN0iZis8ENn2P76+QeL0LNAoNU3WewTViL05388cy2Gt1vnQ/d+fhX+KldMoLZw
         ZDeQ42tmXqzPzvCh7DR9qiozmmGcJVy4wl00XZ9YiJHa6xMFjMlUtd1EiHg0lxDHtZnP
         1EdjlnnI9W5lg4wDSJaprq5DcSH4Dxfu6Xr05GUk6xQeFhz6AIVlI41RqexgiEt1lGbv
         MwLy0zRcilS7z3IL81DXF5LmUrZFXCovmvS0myahQBbcUXEubrqdRF1DTu1pM00tvqPd
         abUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612137; x=1798216937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        b=Gqb0Wy7kQCvNBfiIZg9G7pO8NgCyQpPbNSxHDl/SKkqkrNO4bPIhMx2j1FDAPPP6BR
         eeCpKaZhcTfEJsVfm9zOdjWKJ457BIxOmoceHQA4XVfKJa2jswM8EjZFHvBZPK+xknBv
         GXiQRki63pfbRZlyx5W4LFqUR7UCXYrUrjLbuKsWeF+OHzsqgxXQZ3unjOCRl6o8JP+G
         GMZVk1XSSBAgGeoxCD+jBi4dI9h9ntqYmfsuYINVX0+QSVUzOANuLbVJ92Ax9B+RVdPZ
         wpkBR/dhYQnb8MuTWz+DuBIIGBq/hE3CKv1NRxfs6ZpsPXYx5xDaBzUW4xxbSlVq8aka
         2YuA==
X-Forwarded-Encrypted: i=1; AL+hErFFFSRaMXrgbRYMp3ZKJPDV7Xfxn+rEmMpaAw3dvTIfpM1gEq3/qtet73771LqvZDtNMJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLuO74gpUa0jodNorlK4DytosIWfXUlRSZ3NdLzRzlgyLOW/VA
	ffIAp3nsouoFu6k3iKz/GttvNnypRElujoMJoFZC/ufZHkDV4qwUA1TPvBdGwYfnygsRLY7nHoo
	8nDlUtguEq5MqHGnMry/NFkcL9rq4qFtSPPGWANtr
X-Gm-Gg: AZFdTZe3EQqZl/waFaVokm4c/IVqpKPJe6nDf4K+/0zv0oie2q+Sx5hK5otIeANoJTm
	1Gs2K+PR9/GDSHxlkBcG1GlpTi/rWq6AM3O89eIEyLrlQkO4yJts024byLFiaCDraNaj82Hmtkt
	xAPfouGYTT+E9sp/pDLWaG1gZaoDjiA8BVHguF7ofm2mRJ70BAIZUzsVDG8x/RfaNZ7aRGxroTI
	EUAh+1G0F15vmQXW2L/UufspO4THXhfa5DLpnzVbzKg6IiIjsjRt31iCyacVXGDBcjnqVgEuB0p
	3MLecPJv9W2YtmhuIs3RPKWlb6oOFAWIg08+RkRgH6zxxPbsKsTdTnhCewYf4JIZM6adGbZu+eI
	UawCdeeWL3biLL1PiJmnirhtV6gyR0+8NXsoMZQXHriF4fkeXLs8uOy/l/syJeeK+1nQYGccGbB
	YbmoGRHy2BlC/Ye15/8mT4N+bRodSv20+rPT3JNQ==
X-Received: by 2002:a05:622a:a9cc:20b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-5605c3693e9mr10769421cf.24.1797612136033; Fri, 18 Dec 2026
 08:42:16 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-5-surenb@google.com>
 <ayVIlRaV61GyU1o4@gremlin>
In-Reply-To: <ayVIlRaV61GyU1o4@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:42:04 -0800
X-Gm-Features: Aa3M54r-ivbWoPX5mkVegW6KpDQXbuQkI-2bfaK2cwTe14tDVc8GQ3RB6CtTJho
Message-ID: <CAJuCfpEJUwTgEvEC_oqF+c5i8EX1oMcHWKkn0W3fy4jp-iz5KA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating
 without mmap_lock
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
	bpf@vger.kernel.org, Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:55AM -0800, Suren Baghdasaryan wrote:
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
> > the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
> > returns, have both trylock_next_vma() and lock_next_vma() return an int
> > error code (0 on success) and pass the read-locked VMA back via an outp=
ut
>
> Ah nice, thanks :)
>
> > parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
> > Where lock_next_vma() would take the mmap lock, trylock_next_vma()
> > returns an error instead:
> > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> >   iterator left at that VMA so that the caller can skip it using the
> >   new vma_rcu_iter_last_end();
> > - -EAGAIN if the VMA tree changed during the lookup and it should be
> >   repeated;
> > - -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).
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
> > Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_nex=
t()
> > before and after this patch with a debugfs benchmark over a task with
> > one-page VMAs (the worst case), running both versions back to back in o=
ne
> > kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), media=
n
> > of 24 runs over 8 boots [min-max]:
> >
> >   VMAs   before               after                change
> >   50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
> >    5023   344 us [342-346]     199 us [197-200]    -42%
> >     523    31 us [30-31]        17 us [17-18]      -45%
> >
> > With turbo off, the change is -41% to -44%. BPF task_vma selftests pass=
.
>
> Very nice :)
>
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> Thanks for doing this, and thanks for following up on the feedback! :)
>
> Some nits below, with those addressed feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks for the review!

>
> > ---
> >  fs/proc/task_mmu.c        |  22 +++++----
> >  include/linux/mmap_lock.h |  29 ++++++++---
> >  kernel/bpf/task_iter.c    |  57 ++++++++++------------
> >  mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
> >  4 files changed, 137 insertions(+), 71 deletions(-)
> >
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index c7394f80157e..023868625acd 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct=
 proc_maps_private *priv,
> >  {
> >       struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       if (lock_ctx->mmap_locked)
> >               return vma_next(&priv->iter);
> >
> >       unlock_ctx_vma(lock_ctx);
> > -     vma =3D lock_next_vma(&priv->rvmi, last_pos);
> > -     if (!IS_ERR_OR_NULL(vma))
> > -             lock_ctx->locked_vma =3D vma;
> > +     err =3D lock_next_vma(&priv->rvmi, last_pos, &vma);
> > +     if (err)
> > +             return ERR_PTR(err);
>
> Again be nice to eliminate here, but could be a follow-up :)

Ack.

>
> > +
> > +     lock_ctx->locked_vma =3D vma;
> >
> >       return vma;
> >  }
> > @@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >       struct vm_area_struct *vma;
> >       struct vma_iterator vmi;
> >       struct vma_rcu_iter rvmi;
> > +     int err;
> >
> >       if (lock_ctx->mmap_locked)
> >               return find_vma(mm, addr);
> > @@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_a=
ddr(struct proc_maps_locking_ct
> >       unlock_ctx_vma(lock_ctx);
> >       rcu_read_lock();
> >       vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> > -     vma =3D lock_next_vma(&rvmi, addr);
> > +     err =3D lock_next_vma(&rvmi, addr, &vma);
> >       rcu_read_unlock();
> >
> > -     if (!vma)
> > -             return NULL;
> > -
> > -     if (!IS_ERR(vma)) {
> > +     if (!err) {
> >               lock_ctx->locked_vma =3D vma;
> >               return vma;
> >       }
> >
> > -     if (PTR_ERR(vma) =3D=3D -EOVERFLOW) {
> > +     if (err =3D=3D -EOVERFLOW) {
>
> So much nicer here + above :)
>
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> >               mmap_read_lock(mm);
> >               vma =3D find_vma(mm, addr);
> >               lock_ctx->mmap_locked =3D true;
> > +             return vma;
> >       }
> >
> > -     return vma;
> > +     return ERR_PTR(err);
> >  }
> >
> >  static struct vm_area_struct *query_matching_vma(struct proc_maps_lock=
ing_ctx *lock_ctx,
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index 8013e3d6dfa4..bd08f0924735 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_r=
cu_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > - * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > - * has too many readers, in which case the caller may fall back to usi=
ng the
> > - * mmap lock.
> > + * On success returns 0 and sets *locked_vma to the read-locked VMA, o=
r NULL if
> > + * there are no more VMAs. On failure sets *locked_vma to NULL and ret=
urns
> > + * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, =
or
> > + * -EOVERFLOW if the VMA has too many readers, in which case the calle=
r may
> > + * fall back to using the mmap lock.
> >   */
> > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > -                                  unsigned long from_addr);
> > +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> > +               struct vm_area_struct **locked_vma);
> > +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_add=
r,
> > +                  struct vm_area_struct **locked_vma);
>
> 2 tabs please

Sorry, I fixed some but also missed some :( Need to use AI for these
routine things.

>
> > +
> > +/**
> > + * vma_rcu_iter_last_end() - End address of the VMA the iterator looke=
d at last.
> > + * @rvmi: The RCU VMA iterator.
> > + *
> > + * Meant for skipping a VMA which trylock_next_vma() could not lock.
> > + *
> > + * Return: The end of the range occupied by the last visited VMA.
> > + */
> > +static inline unsigned long
> > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > +{
> > +     return rvmi->vmi->mas.last + 1;
> > +}
> >
> >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> >  {
> > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > index 2ee7b3b3c10b..736d9b630fb5 100644
> > --- a/kernel/bpf/task_iter.c
> > +++ b/kernel/bpf/task_iter.c
> > @@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_=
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
> > + * interrupted a holder of the mmap lock, so use trylock_next_vma() an=
d deal
> > + * with its failures here:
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
> > + *
> > + * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and =
return
> > + *   NULL.
> >   */
> >  static struct vm_area_struct *
> >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
> >  {
> >       struct vm_area_struct *vma;
> > +     struct vma_rcu_iter rvmi;
> >       struct vma_iterator vmi;
> > -     unsigned long start, end;
> > +     int err;
> >
> >  retry:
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
> > +     err =3D trylock_next_vma(&rvmi, data->next_addr, &vma);
>
> Nice :)
>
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
> > +     if (err) {
> > +             if (err =3D=3D -EOPNOTSUPP)
> > +                     return NULL;
>
> This can't be reached because bpf_iter_task_vma_new() already bails on no=
mmu:

Ah, nice!
I can remove it and add a comment explaining why EOPNOTSUPP can't
happen here but I'm a bit worried that if EOPNOTSUPP is returned in
more cases in the future, this subtle detail might be missed. Let me
see if I can refactor error handling here to "do ... on all other
errors including  EOPNOTSUPP".

>
> __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
>                                       struct task_struct *task, u64 addr)
> {
>         ...
>         if (!IS_ENABLED(CONFIG_MMU)) {
>                 kit->data =3D NULL;
>                 return -EOPNOTSUPP;
>         }
>         ...
> }
>
> > +
> > +             /* Skip the VMA if it can't be locked. */
> > +             if (err !=3D -EAGAIN)
> > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi);
> >
> > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > -             data->next_addr +=3D PAGE_SIZE;
> > -             vma_end_read(vma);
> >               goto retry;
> >       }
> >
> > @@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_=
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
> > index af0f46fa7af3..84e2fcbfae9b 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(st=
ruct mm_struct *mm,
> >       return vma;
> >  }
> >
> > -static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_=
struct *mm,
> > -                                                         struct vma_it=
erator *vmi,
> > -                                                         unsigned long=
 from_addr)
> > +static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
> > +                                      struct vma_iterator *vmi,
> > +                                      unsigned long from_addr,
> > +                                      struct vm_area_struct **locked_v=
ma)
>
> Nitty I know, but still 2 tabs please :P

Ack.

>
> So:
>
> static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
>                 struct vma_iterator *vmi, unsigned long from_addr,
>                 struct vm_area_struct **locked_vma)
>
>
> >  {
> >       struct vm_area_struct *vma;
> >       int ret;
> >
> > +     *locked_vma =3D NULL;
> >       ret =3D mmap_read_lock_killable(mm);
> >       if (ret)
> > -             return ERR_PTR(ret);
> > +             return ret;
> >
> >       /* Lookup the vma at the last position again under mmap_read_lock=
 */
> >       vma_iter_set(vmi, from_addr);
> > @@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under=
_mmap_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EOVERFLOW);
> > +                     ret =3D -EOVERFLOW;
> > +             else
> > +                     *locked_vma =3D vma;
> >       }
> >
> >       mmap_read_unlock(mm);
> >
> > -     return vma;
> > +     return ret;
> >  }
> >
> >  /* Is there no VMA in [start, last]? */
> > @@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const st=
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
> > + * @locked_vma: output pointer for the read-locked VMA, or NULL if the=
re are no
> > + *              more VMAs or on error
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
> > + * Return:
> > + * * %0 - On success; the read-locked VMA (or %NULL if there are no mo=
re VMAs)
> > + *   is stored via @locked_vma.
> > + * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too m=
any
> > + *   readers; %NULL is stored via @locked_vma and the iterator is left=
 at that
> > + *   VMA, so the caller may skip it by continuing from vma_rcu_iter_la=
st_end().
> > + * * %-EAGAIN - The address space changed during the lookup in a way w=
hich
> > + *   could have made it miss a VMA; %NULL is stored via @locked_vma an=
d the
> > + *   caller should repeat the call.
> > + * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL i=
s stored
> > + *   via @locked_vma.
> > + */
> > +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_add=
r,
> > +                  struct vm_area_struct **locked_vma)
> >  {
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> > @@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     *locked_vma =3D NULL;
> >       if (!IS_ENABLED(CONFIG_MMU))
> > -             return ERR_PTR(-EOPNOTSUPP);
> > +             return -EOPNOTSUPP;
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > @@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >       }
> >       vma =3D vma_next(vmi);
> >       if (!vma) {
> > -             /* No reason to fallback if nothing left in range. */
> > +             /* We are done if there is nothing left in the range. */
> >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG=
_MAX))
> > -                     return NULL;
> > +                     return 0;
> >
> > -             goto fallback;
> > +             return -EAGAIN;
> >       }
> >
> >       err =3D vma_start_read(mm, vma);
> > @@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >                       goto retry;
> >               }
> >
> > -             vma =3D NULL;
> > -             goto fallback;
> > +             return err;
> >       }
> >
> >       /* Verify the vma is not behind the last search position. */
> > -     if (unlikely(from_addr >=3D vma->vm_end))
> > -             goto fallback;
> > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > +             vma_end_read(vma);
> > +             return -EAGAIN;
> > +     }
> >
> >       /*
> >        * vma can be ahead of the last search position but we need to ve=
rify
> > @@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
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
> > +             return -EAGAIN;
> > +     }
> >
> > -     return vma;
> > +     *locked_vma =3D vma;
> > +     return 0;
> > +}
> >
> > -fallback:
> > +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> > +               struct vm_area_struct **locked_vma)
> > +{
> > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > +     int err;
> > +
> > +     err =3D trylock_next_vma(rvmi, from_addr, locked_vma);
> > +     if (!err || err =3D=3D -EOPNOTSUPP)
> > +             return err;
> > +
> > +     /* Wait for the writers to finish by taking the mmap lock. */
> >       rcu_read_unlock();
> > -     if (vma)
> > -             vma_end_read(vma);
> > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > +     err =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
> > +                                         locked_vma);
> >       rcu_read_lock();
> >       /* Reinitialize the iterator after re-entering rcu read section *=
/
> > -     vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> > +     vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr=
);
> >
> > -     return vma;
> > +     return err;
> >  }
> >
> >  /*
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

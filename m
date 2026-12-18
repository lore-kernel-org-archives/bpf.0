Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612181;
	b=j1kP0ySIV5HxfASztQQ0K8Q5Y3QJ4cVtAHocQFSvbTmb15IMWL6gOa/G13mpLDrrKR2z
	 1xZtIFs+FwPik+jtLenLGvbFMn68VRk8y9Vyl5lNurJbYy0ZkNMkUfDUYs66VItj/Li55
	 ZXXEpZwNIpEs/xKhvUsAu/Y9dT6rqro1hwbT+BTmpa1fcKISI2o9ThO+yKBsHklJ3ouXr
	 sAwW2OdJNgSmFGwMxLeLlFVr1pZIrUQMvua7duIlk6WPPz+t6rjwJvmx6e5JvTl7J+/yF
	 e+BRYbzWW+5DBlEqWOSxZ29VUmldwyk/ujqkwvtr9gwRkohf1HLRKjbW5tIgfFUOjvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sx31I8zVkDT7dCParb1JWe4hjfbIYoT0NhxLYIBun98=;
	b=lk2iw6wGf0XM2iCbS7xPvquADi37Kh6Ed8b8/plb40wWCGvUZFd7NwSHTXFFcoe7nt6u
	 sYn++MrzGyoItNp7cJZWXNDBRXn7ZDr2ClG01vViv3jAP1d4eTXV/qaRBAKX74v0MAAeY
	 hq+hwGBIJPH/opltPh/cqUn1O1KD85FbXAxz5thCCx7UKzJaQcRJflP86/itQqXNY7rRT
	 E4daZZBhHAZYNRhhc5weSUa9GEOUVMjYqNmXTmWeT0DKD+UPcy0bmZTtaRfE2zctSJAQz
	 GBkO7RML5XtoGMbdZveY8VIZHmswy7w+57QcWIPw0O5Chwa9c7BGKSc+0a3189UoBUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f2kjpbhs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ADC606A699
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 16:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ADC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f2kjpbhs
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5605ae666fcso24271cf.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 08:42:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612177; cv=none;
        d=google.com; s=arc-20260327;
        b=G4a1GB7m8tgYKV449ENx7iagKrFJBas0WCCvuBBZiNF/hTg+4bKqkoTzmPrjFAMlB7
         djIH6UErBpWwFN1fn3StEsS/0dxPIY7/ioe3k/pVLAWQo7ShWILpyfoCZfmQzSmLztv6
         Q94fsRQCLigtdSyaLhd/l88P8rMrlZhNqT/aIqIR4Blj0mOkdTrKuC+5OiqRCoqSXMdh
         MAS8SmO/M6EwqSucZg0kPpspkAH25A3aSVjJIEAVFL4ualtCzqAryGP+ntezXSwiawBJ
         9zyyI3v8bVtad5MPoZ2y2C+UxPiOizp0+SccjIWK8UHQ9sxdDlf7uKcnQF9agimMAUPD
         EupA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sx31I8zVkDT7dCParb1JWe4hjfbIYoT0NhxLYIBun98=;
        fh=/V3Kr96QkM1oZkTfK/BEI0n1kk/781D79rlXk4q7qiY=;
        b=DuEY07XwRwt8876fxXaznZ8AUyeAimGN1IRuf9UOBG3aCGRWRBuLEEVLdz7aQJvqZZ
         7qMgKpgT2NxP0wB7GQ0HySqHVepHVLDMrIw4iG2a5mEGMqg04uY9lRG4yagd/9BsSfuS
         XizaujwSzNdzlVZekL8JhfCgohzWvTwnQMIpaV1PVDrCANosRytvbeo9JqSnD8/5O2qH
         6VbIwK6gqkrEa3w+8+b/ReDcKuMuloqi8FVrPcv0MoTIDmjlevXqXqsnoZ9a/0svueWR
         6uzh5hjOcrJQz/+DhzHdObFiJhYnaDQQHP9f0Tp/ko1zL7oTovknWmpeXDJUq9I6jnJc
         0Yjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612177; x=1798216977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sx31I8zVkDT7dCParb1JWe4hjfbIYoT0NhxLYIBun98=;
        b=f2kjpbhspezi2W3JYCfGg0/X3T6hi2Nn2aklQgjVfnFBxCnnRujf5VkXQMbViENPz7
         zt0jCzstOrOv4nCqcRbc85vd0HbmktC81PRwxWhD8x9kfZP9BD3g7NPQRTH7q9HSmNbI
         gBJAG8VWAH9Qo13F0u23Hlw4Od477PY5PcPJShnfal41vKIy9aw7S6T+WsLZhzzvccjk
         hqfUesxZvOfrb0FumScHG3XR8pIu0n6JGMJXP+qBudELfubNUNORSK9z7RtgwZtbcB+I
         +ZfnWyWNEP9cteNCaz7keW8d7cx4PF7d83mI9a8g++0Mz96z4j3UYX+diunQsSBAtvF9
         gzew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612177; x=1798216977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sx31I8zVkDT7dCParb1JWe4hjfbIYoT0NhxLYIBun98=;
        b=nMQjJf7kiYp1bNcUSYTobdlyW/v7cK+FKJlhw4rApg8eag26AKeAl+O3l8kKsxCb+g
         PadDuJyraWtxrssKhhI9zzkO0Wb09gE1KETfWwLw3+IrdM/9TthvgN9bli5Yx1R/5A6J
         SjLun9dwj4cXOw/1TlUmmk+hOC+VBDtVCH+gH5w/GbaEyTKAuGbJbrg4dy+TKnhswBCz
         3rQqiqT51xaiszFOd7p73iob8Ytljqxh7vcvWJh6kJeEXrvvOzLiHFMTAJKi+Fej9FLo
         Itv5JvubUhB2P3bthhxgZI4lA7g00t2YFBCLxcSTpmnZu99DccsN6qTe/h6IO35Z6siM
         KQbw==
X-Forwarded-Encrypted: i=1; AL+hErHp/75P1fAxWnTotr8n9IsrY/8m2OBsLbXQRCa5TQc5SpYPyaW1FzbjiWVOkeyoIFDNATc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Ex0DzyRSQls87i90Kkj5oOrgvuNTE14Unv0e0VbSLZEy3UYf
	o6Zsu22jYrY+E6FJnaU6cm5YLqFMvNY1A1ehPimhncc2pwTT1vPk7/bJyeEqyWEvMf7C8+7dO2A
	Sqc29b3oMfEzZFaGWn+rEmYsuEwQQLQc8m3vXEMb6
X-Gm-Gg: AZFdTZf6ehHFUPlZmtQMA2PnuMs0IKILJapF4OcNF+vZ1jfLbRDgXEBjfHvjzWgx3v2
	O4KkuZb5OSJlhVjMn6BVM2Z/A1yz5jlqW/7CKZR756t7uVWsHJoBlkYY/ea91cpPtCrvRwoFRrL
	I/p6dR284KjM3qy0q6thp1tizjcpgLOX/aSGnFnh7tTOxcaXY0PTXIPNAuXpJbGfol2SC9npmhb
	lhdk+IsH5Ve1UV3VVm1MOOGpnzUbOk/EfE3LH5ITQyZliBAbbnURlhhxIDIwRt5rUSoAbLDvxt2
	Q22FJVHmMO20BA0Tyj4sjJjz549sYMOOkhGS5Uck6iCqffzaKyPsDf4GN71lFzihkxpINYNbhJo
	tA4Goy0Irsg6z9X/ylL59kgMV2INoSfPBpI4GX+xnXlEynM7rZ85+GYEOfPUoLI0FMnK4ZTexS8
	Z94ItfiJFVeymWMTjJ
X-Received: by 2002:a05:622a:5814:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5605c383ee6mr10219201cf.29.1797612176186; Fri, 18 Dec 2026
 08:42:56 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-6-surenb@google.com>
 <ayVLthKiEZcEBF3D@gremlin>
In-Reply-To: <ayVLthKiEZcEBF3D@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:42:44 -0800
X-Gm-Features: Aa3M54r29ANmXiHtJ4no5rqATtXi0KUSvoA7AqtLO5MexSWVP54ZKUHaPDlAGCQ
Message-ID: <CAJuCfpGd9xFfno9sWcyKEjjFnt0v2uV4mn8hqodzZ=wb=F665Q@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] mm/vma: add struct vma_read_context for VMA lock
 or mmap_lock readers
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

On Fri, Dec 18, 2026 at 7:23=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:56AM -0800, Suren Baghdasaryan wrote:
> > Some readers prefer the VMA read lock but have to be able to operate
> > under the mmap read lock instead, and so need to remember which of the
> > two they ended up with in order to release the right one. Each of them
> > has grown its own structure and helpers for that:
> >
> > - fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting of th=
e
> >   mm, the read-locked VMA and a flag telling whether the mmap lock is
> >   held, along with unlock_ctx_vma() and unlock_ctx_mm() and four copies
> >   of the if/else picking between them.
> >
> > - The BPF stack map build ID code has struct stack_map_vma_lock with
> >   stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
> >   vma_start_read_unlocked() with the mmap lock trylocked rather than
> >   locked in the slow path, as the BPF program might be running in a
> >   context which already holds it.
> >
> > Add struct vma_read_context (with mutually exclusive locked_vma and
> > mmap_locked state) and new VMA locking APIs:
> >
> > - vma_read_context_init(), which initialises a context for an mm.
> >
> > - vma_read_context_is_mmap_locked(), which reports whether the context
> >   holds the mmap read lock.
> >
> > - vma_read_context_trylock(), which finds the VMA at an address and
> >   read-locks it, using the mmap read lock to get past a writer only if
> >   it can be taken without waiting. If the VMA cannot be read-locked eve=
n
> >   then, because of !CONFIG_MMU or because it has too many readers, the
> >   mmap read lock is left held instead.
> >
> > - vma_read_context_lock_next() and vma_read_context_mmap_lock(), which
> >   support iterating VMAs under the context and falling back to the mmap
> >   read lock.
> >
> > - vma_read_context_unlock(), which releases whichever lock is held.
> >
> > Use the new API in both places. The stack map code loses its private
> > locking helpers. As a side effect it now resolves the build ID under
> > the mmap lock in the very unlikely case of vm_refcnt overflow, where
> > it used to give up. procfs drops its private locking context and helper=
s
> > and uses the new context API throughout.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> In general nice, but I think we can do even better :) see below.
>
> > ---
> >  Documentation/mm/process_addrs.rst |  10 +++
> >  fs/proc/internal.h                 |   8 +-
> >  fs/proc/task_mmu.c                 | 132 ++++++++++-------------------
> >  include/linux/mmap_lock.h          | 116 +++++++++++++++++++++++++
> >  kernel/bpf/stackmap.c              |  80 +++--------------
> >  mm/mmap_lock.c                     |  62 ++++++++++++++
> >  6 files changed, 247 insertions(+), 161 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index e62924d0d437..54e52e17ceb6 100644
> > --- a/Documentation/mm/process_addrs.rst
> > +++ b/Documentation/mm/process_addrs.rst
> > @@ -779,6 +779,16 @@ VMA read locks increment :c:member:`!vma.vm_refcnt=
` reference counter for their
> >  duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it =
via
> >  :c:func:`!vma_end_read`.
> >
> > +Readers which have to be able to operate under the mmap read lock inst=
ead, for
> > +example because VMA locks are not available on the kernel configuratio=
n at
> > +hand, can use a :c:struct:`!struct vma_read_context`, initialised via
> > +:c:func:`!vma_read_context_init`. :c:func:`!vma_read_context_trylock`
> > +stabilises the VMA at an address with a VMA read lock if possible and =
with the
> > +mmap read lock otherwise, never waiting for the latter;
> > +:c:func:`!vma_read_context_lock_next` and
> > +:c:func:`!vma_read_context_mmap_lock` support VMA iteration; and
> > +:c:func:`!vma_read_context_unlock` releases whichever lock was taken.
> > +
> >  VMA **write** locks are acquired via :c:func:`!vma_start_write` in ins=
tances where a
> >  VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock=
 is always
> >  acquired. An mmap write lock **must** be held for the duration of the =
VMA write
> > diff --git a/fs/proc/internal.h b/fs/proc/internal.h
> > index 9af1f63258b7..22a79b9547ca 100644
> > --- a/fs/proc/internal.h
> > +++ b/fs/proc/internal.h
> > @@ -383,19 +383,13 @@ extern unsigned self_inum, thread_self_inum;
> >   */
> >  struct mem_size_stats;
> >
> > -struct proc_maps_locking_ctx {
> > -     struct mm_struct *mm;
> > -     bool mmap_locked;
> > -     struct vm_area_struct *locked_vma;
> > -};
> > -
> >  struct proc_maps_private {
> >       struct inode *inode;
> >       struct task_struct *task;
> >       struct vma_iterator iter;
> >       struct vma_rcu_iter rvmi;
> >       loff_t last_pos;
> > -     struct proc_maps_locking_ctx lock_ctx;
> > +     struct vma_read_context lock_ctx;
> >  #ifdef CONFIG_NUMA
> >       struct mempolicy *task_mempolicy;
> >  #endif
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index 023868625acd..fc1a8cfb5776 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -135,59 +135,35 @@ static void release_task_mempolicy(struct proc_ma=
ps_private *priv)
> >  }
> >  #endif
> >
> > -static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
> > -{
> > -     mmap_read_unlock(lock_ctx->mm);
> > -     lock_ctx->mmap_locked =3D false;
> > -}
> > -
> > -static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
> > -{
> > -     if (lock_ctx->locked_vma) {
> > -             vma_end_read(lock_ctx->locked_vma);
> > -             lock_ctx->locked_vma =3D NULL;
> > -     }
> > -}
> > -
> > -static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
> > -{
> > -     lock_ctx->locked_vma =3D NULL;
> > -     lock_ctx->mmap_locked =3D false;
> > -}
> > -
> >  static struct vm_area_struct *get_next_vma(struct proc_maps_private *p=
riv,
> >                                          loff_t last_pos)
> >  {
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > -     struct vm_area_struct *vma;
> > +     struct vma_read_context *lock_ctx =3D &priv->lock_ctx;
> >       int err;
> >
> > -     if (lock_ctx->mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(lock_ctx))
> >               return vma_next(&priv->iter);
> >
> > -     unlock_ctx_vma(lock_ctx);
> > -     err =3D lock_next_vma(&priv->rvmi, last_pos, &vma);
> > +     vma_read_context_unlock(lock_ctx);
> > +     err =3D vma_read_context_lock_next(lock_ctx, &priv->rvmi, last_po=
s);
> >       if (err)
> >               return ERR_PTR(err);
> >
> > -     lock_ctx->locked_vma =3D vma;
> > -
> > -     return vma;
> > +     return lock_ctx->locked_vma;
> >  }
> >
> >  static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
> >               loff_t pos)
> >  {
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > +     struct vma_read_context *lock_ctx =3D &priv->lock_ctx;
> >
> > -     if (lock_ctx->mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(lock_ctx))
> >               return false;
> >
> >       rcu_read_unlock();
> > -     mmap_read_lock(lock_ctx->mm);
> > +     vma_read_context_mmap_lock(lock_ctx);
> >       /* Reinitialize the iterator after taking mmap_lock */
> >       vma_iter_set(&priv->iter, pos);
> > -     lock_ctx->mmap_locked =3D true;
> >
> >       return true;
> >  }
> > @@ -195,7 +171,7 @@ static bool fallback_to_mmap_lock(struct proc_maps_=
private *priv,
> >  #if defined(CONFIG_PROC_PAGE_MONITOR) || defined(CONFIG_NUMA)
> >  static void drop_rcu(struct proc_maps_private *priv)
> >  {
> > -     if (priv->lock_ctx.mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               return;
> >
> >       rcu_read_unlock();
> > @@ -203,7 +179,7 @@ static void drop_rcu(struct proc_maps_private *priv=
)
> >
> >  static void reacquire_rcu(struct proc_maps_private *priv)
> >  {
> > -     if (priv->lock_ctx.mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               return;
> >
> >       rcu_read_lock();
> > @@ -245,7 +221,6 @@ static struct vm_area_struct *proc_get_vma(struct s=
eq_file *m, loff_t *ppos)
> >  static void *m_start(struct seq_file *m, loff_t *ppos)
> >  {
> >       struct proc_maps_private *priv =3D m->private;
> > -     struct proc_maps_locking_ctx *lock_ctx;
> >       struct vm_area_struct *vma;
> >       loff_t last_addr =3D *ppos;
> >       struct mm_struct *mm;
> > @@ -258,8 +233,7 @@ static void *m_start(struct seq_file *m, loff_t *pp=
os)
> >       if (!priv->task)
> >               return ERR_PTR(-ESRCH);
> >
> > -     lock_ctx =3D &priv->lock_ctx;
> > -     mm =3D lock_ctx->mm;
> > +     mm =3D priv->lock_ctx.mm;
> >       if (!mm || !mmget_not_zero(mm)) {
> >               put_task_struct(priv->task);
> >               priv->task =3D NULL;
> > @@ -267,7 +241,6 @@ static void *m_start(struct seq_file *m, loff_t *pp=
os)
> >       }
> >
> >       rcu_read_lock();
> > -     reset_lock_ctx(lock_ctx);
> >       /*
> >        * Reset current position if last_addr was set before
> >        * and it's not a sentinel.
> > @@ -320,12 +293,9 @@ static void m_stop(struct seq_file *m, void *v)
> >               return;
> >
> >       release_task_mempolicy(priv);
> > -     if (priv->lock_ctx.mmap_locked) {
> > -             unlock_ctx_mm(&priv->lock_ctx);
> > -     } else {
> > -             unlock_ctx_vma(&priv->lock_ctx);
> > +     if (!vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               rcu_read_unlock();
> > -     }
> > +     vma_read_context_unlock(&priv->lock_ctx);
> >       mmput(mm);
> >       put_task_struct(priv->task);
> >       priv->task =3D NULL;
> > @@ -335,18 +305,18 @@ static int proc_maps_open(struct inode *inode, st=
ruct file *file,
> >                       const struct seq_operations *ops, int psize)
> >  {
> >       struct proc_maps_private *priv =3D __seq_open_private(file, ops, =
psize);
> > +     struct mm_struct *mm;
> >
> >       if (!priv)
> >               return -ENOMEM;
> >
> >       priv->inode =3D inode;
> > -     priv->lock_ctx.mm =3D proc_mem_open(inode, PTRACE_MODE_READ);
> > -     if (IS_ERR(priv->lock_ctx.mm)) {
> > -             int err =3D PTR_ERR(priv->lock_ctx.mm);
> > -
> > +     mm =3D proc_mem_open(inode, PTRACE_MODE_READ);
> > +     if (IS_ERR(mm)) {
> >               seq_release_private(inode, file);
> > -             return err;
> > +             return PTR_ERR(mm);
> >       }
> > +     vma_read_context_init(&priv->lock_ctx, mm);
> >
> >       return 0;
> >  }
> > @@ -518,42 +488,37 @@ static int pid_maps_open(struct inode *inode, str=
uct file *file)
> >               PROCMAP_QUERY_VMA_FLAGS                         \
> >  )
> >
> > -static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_=
locking_ctx *lock_ctx,
> > +static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_c=
ontext *lock_ctx,
> >                                                    unsigned long addr)
> >  {
> >       struct mm_struct *mm =3D lock_ctx->mm;
> > -     struct vm_area_struct *vma;
> >       struct vma_iterator vmi;
> >       struct vma_rcu_iter rvmi;
> >       int err;
> >
> > -     if (lock_ctx->mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(lock_ctx))
> >               return find_vma(mm, addr);
> >
> >       /* Unlock previously locked VMA and find the next one under RCU *=
/
> > -     unlock_ctx_vma(lock_ctx);
> > +     vma_read_context_unlock(lock_ctx);
> >       rcu_read_lock();
> >       vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> > -     err =3D lock_next_vma(&rvmi, addr, &vma);
> > +     err =3D vma_read_context_lock_next(lock_ctx, &rvmi, addr);
> >       rcu_read_unlock();
> >
> > -     if (!err) {
> > -             lock_ctx->locked_vma =3D vma;
> > -             return vma;
> > -     }
> > +     if (!err)
> > +             return lock_ctx->locked_vma;
> >
> >       if (err =3D=3D -EOVERFLOW) {
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> > -             mmap_read_lock(mm);
> > -             vma =3D find_vma(mm, addr);
> > -             lock_ctx->mmap_locked =3D true;
> > -             return vma;
> > +             vma_read_context_mmap_lock(lock_ctx);
> > +             return find_vma(mm, addr);
> >       }
> >
> >       return ERR_PTR(err);
> >  }
> >
> > -static struct vm_area_struct *query_matching_vma(struct proc_maps_lock=
ing_ctx *lock_ctx,
> > +static struct vm_area_struct *query_matching_vma(struct vma_read_conte=
xt *lock_ctx,
> >                                                unsigned long addr, u32 =
flags)
> >  {
> >       struct vm_area_struct *vma;
> > @@ -605,7 +570,7 @@ static struct vm_area_struct *query_matching_vma(st=
ruct proc_maps_locking_ctx *l
> >
> >  static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
> >  {
> > -     struct proc_maps_locking_ctx lock_ctx =3D { .mm =3D mm };
> > +     struct vma_read_context lock_ctx;
> >       struct procmap_query karg;
> >       struct vm_area_struct *vma;
> >       struct file *vm_file =3D NULL;
> > @@ -638,7 +603,7 @@ static int do_procmap_query(struct mm_struct *mm, v=
oid __user *uarg)
> >       if (!mm || !mmget_not_zero(mm))
> >               return -ESRCH;
> >
> > -     reset_lock_ctx(&lock_ctx);
> > +     vma_read_context_init(&lock_ctx, mm);
> >       vma =3D query_matching_vma(&lock_ctx, karg.query_addr, karg.query=
_flags);
> >       if (IS_ERR(vma)) {
> >               err =3D PTR_ERR(vma);
> > @@ -712,10 +677,7 @@ static int do_procmap_query(struct mm_struct *mm, =
void __user *uarg)
> >               vm_file =3D get_file(vma->vm_file);
> >
> >       /* unlock vma or mmap_lock, and put mm_struct before copying data=
 to user */
> > -     if (lock_ctx.mmap_locked)
> > -             unlock_ctx_mm(&lock_ctx);
> > -     else
> > -             unlock_ctx_vma(&lock_ctx);
> > +     vma_read_context_unlock(&lock_ctx);
> >       mmput(mm);
> >
> >       if (karg.build_id_size) {
> > @@ -756,10 +718,7 @@ static int do_procmap_query(struct mm_struct *mm, =
void __user *uarg)
> >       return 0;
> >
> >  out:
> > -     if (lock_ctx.mmap_locked)
> > -             unlock_ctx_mm(&lock_ctx);
> > -     else
> > -             unlock_ctx_vma(&lock_ctx);
> > +     vma_read_context_unlock(&lock_ctx);
> >       mmput(mm);
> >  out_file:
> >       if (vm_file)
> > @@ -1259,7 +1218,7 @@ static const struct mm_walk_ops smaps_shmem_walk_=
vma_lock_ops =3D {
> >  static const struct mm_walk_ops *
> >  get_smaps_walk_ops(struct proc_maps_private *priv)
> >  {
> > -     if (priv->lock_ctx.mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               return &smaps_walk_ops;
> >       return &smaps_walk_vma_lock_ops;
> >  }
> > @@ -1267,7 +1226,7 @@ get_smaps_walk_ops(struct proc_maps_private *priv=
)
> >  static const struct mm_walk_ops *
> >  get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
> >  {
> > -     if (priv->lock_ctx.mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               return  &smaps_shmem_walk_ops;
> >       return &smaps_shmem_walk_vma_lock_ops;
> >  }
> > @@ -1410,7 +1369,7 @@ static int show_smap(struct seq_file *m, void *v)
> >  static int show_smaps_rollup(struct seq_file *m, void *v)
> >  {
> >       struct proc_maps_private *priv =3D m->private;
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > +     struct vma_read_context *lock_ctx =3D &priv->lock_ctx;
> >       struct mm_struct *mm =3D lock_ctx->mm;
> >       struct mem_size_stats mss =3D {};
> >       unsigned long last_vma_end =3D 0;
> > @@ -1430,7 +1389,6 @@ static int show_smaps_rollup(struct seq_file *m, =
void *v)
> >
> >       hold_task_mempolicy(priv);
> >       rcu_read_lock();
> > -     reset_lock_ctx(lock_ctx);
> >
> >       vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, 0);
> >       vma =3D proc_get_vma(m, &pos);
> > @@ -1468,9 +1426,9 @@ static int show_smaps_rollup(struct seq_file *m, =
void *v)
> >                * To relieve pressure, check if it is indeed contended, =
then
> >                * temporarily release it.
> >                */
> > -             if (lock_ctx->mmap_locked &&
> > +             if (vma_read_context_is_mmap_locked(lock_ctx) &&
> >                   mmap_lock_is_contended(lock_ctx->mm)) {
> > -                     unlock_ctx_mm(lock_ctx);
> > +                     vma_read_context_unlock(lock_ctx);
> >                       /*
> >                        * Even though we previously fell back to mmap lo=
ck,
> >                        * we try taking VMA lock for the next VMA, since=
 it
> > @@ -1478,7 +1436,6 @@ static int show_smaps_rollup(struct seq_file *m, =
void *v)
> >                        * we will fall back to mmap lock again.
> >                        */
> >                       rcu_read_lock();
> > -                     reset_lock_ctx(lock_ctx);
> >                       /* Resume from the last position. */
> >                       pos =3D last_vma_end;
> >                       vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, p=
os);
> > @@ -1494,12 +1451,9 @@ static int show_smaps_rollup(struct seq_file *m,=
 void *v)
> >       __show_smap(m, &mss, true);
> >
> >  out_unlock:
> > -     if (lock_ctx->mmap_locked) {
> > -             unlock_ctx_mm(lock_ctx);
> > -     } else {
> > -             unlock_ctx_vma(lock_ctx);
> > +     if (!vma_read_context_is_mmap_locked(lock_ctx))
> >               rcu_read_unlock();
> > -     }
> > +     vma_read_context_unlock(lock_ctx);
> >       release_task_mempolicy(priv);
> >       mmput(mm);
> >  out_put_task:
> > @@ -1526,6 +1480,7 @@ static int smaps_rollup_open(struct inode *inode,=
 struct file *file)
> >  {
> >       int ret;
> >       struct proc_maps_private *priv;
> > +     struct mm_struct *mm;
> >
> >       priv =3D kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
> >       if (!priv)
> > @@ -1536,13 +1491,14 @@ static int smaps_rollup_open(struct inode *inod=
e, struct file *file)
> >               goto out_free;
> >
> >       priv->inode =3D inode;
> > -     priv->lock_ctx.mm =3D proc_mem_open(inode, PTRACE_MODE_READ);
> > -     if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {
> > -             ret =3D priv->lock_ctx.mm ? PTR_ERR(priv->lock_ctx.mm) : =
-ESRCH;
> > +     mm =3D proc_mem_open(inode, PTRACE_MODE_READ);
> > +     if (IS_ERR_OR_NULL(mm)) {
> > +             ret =3D mm ? PTR_ERR(mm) : -ESRCH;
> >
> >               single_release(inode, file);
> >               goto out_free;
> >       }
> > +     vma_read_context_init(&priv->lock_ctx, mm);
> >
> >       return 0;
> >
> > @@ -3487,7 +3443,7 @@ static const struct mm_walk_ops show_numa_vma_loc=
k_ops =3D {
> >  static const struct mm_walk_ops *
> >  get_show_numa_ops(struct proc_maps_private *priv)
> >  {
> > -     if (priv->lock_ctx.mmap_locked)
> > +     if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
> >               return &show_numa_ops;
> >       return &show_numa_vma_lock_ops;
> >  }
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index bd08f0924735..138483a1a323 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -686,6 +686,122 @@ static inline void mmap_read_unlock(struct mm_str=
uct *mm)
> >       up_read(&mm->mmap_lock);
> >  }
> >
> > +/**
> > + * struct vma_read_context - A VMA stabilised by whichever lock could =
be obtained.
> > + * @mm: The address space the VMA belongs to. Set via vma_read_context=
_init().
> > + * @locked_vma: The VMA which is read-locked, or NULL if no VMA read l=
ock is
> > + *              held. Mutually exclusive with @mmap_locked being true.
> > + * @mmap_locked: Whether the mmap read lock is held. Mutually exclusiv=
e with
> > + *               @locked_vma being non-NULL.
> > + *
> > + * For readers which want to use the VMA read lock, but have to be abl=
e to make
> > + * do with the mmap read lock because VMA locks are not available (!CO=
NFIG_MMU)
> > + * or because the VMA could not be read-locked.
> > + *
> > + * A context must be initialised via vma_read_context_init() before us=
e.
> > + * vma_read_context_unlock() releases whichever lock is held.
> > + */
> > +struct vma_read_context {
> > +     struct mm_struct *mm;
> > +     /*
> > +      * @locked_vma and @mmap_locked are mutually exclusive: a context=
 holds
> > +      * either a VMA read lock (locked_vma !=3D NULL) or the mmap read=
 lock
> > +      * (mmap_locked =3D=3D true), never both.
> > +      */
> > +     struct vm_area_struct *locked_vma;
> > +     bool mmap_locked;
> > +};
> > +
> > +/**
> > + * vma_read_context_init() - Initialise a VMA read context.
> > + * @context: The context to initialise.
> > + * @mm: The address space the context operates on.
> > + *
> > + * Must only be called on an uninitialised or unlocked context.
> > + */
> > +static inline void vma_read_context_init(struct vma_read_context *cont=
ext,
> > +             struct mm_struct *mm)
> > +{
> > +     context->mm =3D mm;
> > +     context->locked_vma =3D NULL;
> > +     context->mmap_locked =3D false;
> > +}
> > +
> > +/**
> > + * vma_read_context_is_mmap_locked() - Check if a VMA read context hol=
ds the
> > + * mmap read lock.
> > + * @context: The context to check.
> > + *
> > + * Return: true if the mmap read lock is held, false otherwise.
> > + */
> > +static inline bool
> > +vma_read_context_is_mmap_locked(const struct vma_read_context *context=
)
> > +{
> > +     return context->mmap_locked;
> > +}
> > +
> > +/**
> > + * vma_read_context_mmap_lock() - Acquire the mmap read lock for a VMA=
 read
> > + * context.
> > + * @context: An unlocked VMA read context.
> > + *
> > + * Acquires the mmap read lock on @context->mm and records it in @cont=
ext,
> > + * to be released with vma_read_context_unlock().
> > + */
> > +static inline void vma_read_context_mmap_lock(struct vma_read_context =
*context)
> > +{
> > +     VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> > +     mmap_read_lock(context->mm);
> > +     context->mmap_locked =3D true;
> > +}
> > +
> > +/**
> > + * vma_read_context_lock_next() - Read-lock the next VMA into a VMA re=
ad
> > + * context.
> > + * @context: An unlocked VMA read context.
> > + * @rvmi: The RCU VMA iterator, see vma_rcu_iter_init().
> > + * @from_addr: The address to continue from, normally the end of the p=
reviously
> > + *             returned VMA.
> > + *
> > + * Wrapper around lock_next_vma() that stores the read-locked VMA in
> > + * @context->locked_vma on success (or NULL if there are no more VMAs)=
.
> > + *
> > + * Context: The RCU read lock must be held.
> > + * Return: 0 on success, -EOPNOTSUPP on !CONFIG_MMU, -EINTR if interru=
pted
> > + * while waiting for the mmap lock, or -EOVERFLOW if the VMA has too m=
any
> > + * readers.
> > + */
> > +static inline int vma_read_context_lock_next(struct vma_read_context *=
context,
> > +             struct vma_rcu_iter *rvmi, unsigned long from_addr)
> > +{
> > +     VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> > +     VM_WARN_ON_ONCE(context->mm !=3D rvmi->mm);
> > +     return lock_next_vma(rvmi, from_addr, &context->locked_vma);
> > +}
> > +
> > +struct vm_area_struct *
> > +vma_read_context_trylock(struct vma_read_context *context,
> > +             unsigned long address);
> > +
> > +/**
> > + * vma_read_context_unlock() - Release the lock held by a VMA read con=
text,
> > + * if any.
> > + * @context: The context to unlock.
> > + *
> > + * The VMA must not be used afterwards.
> > + */
> > +static inline void vma_read_context_unlock(struct vma_read_context *co=
ntext)
> > +{
> > +     if (vma_read_context_is_mmap_locked(context)) {
> > +             VM_WARN_ON_ONCE(context->locked_vma);
> > +             mmap_read_unlock(context->mm);
> > +             context->mmap_locked =3D false;
> > +     } else if (context->locked_vma) {
> > +             vma_end_read(context->locked_vma);
> > +             context->locked_vma =3D NULL;
> > +     }
> > +}
> > +
> >  DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
> >            mmap_read_lock(_T), mmap_read_unlock(_T))
> >  DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
> > diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
> > index f25f5585e578..3bcc2856be51 100644
> > --- a/kernel/bpf/stackmap.c
> > +++ b/kernel/bpf/stackmap.c
> > @@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unresolv=
ed(struct stack_map_build_id_ca
> >       };
> >  }
> >
> > -struct stack_map_vma_lock {
> > -     struct vm_area_struct *vma;
> > -     struct mm_struct *mm;
> > -};
> > -
> > -/*
> > - * Acquire a stable read-side reference on the VMA covering @ip.
> > - *
> > - * On NOMMU configurations, returns with the mmap_lock held.  If the M=
MU
> > - * is enabled, the per-VMA lock will be held instead.  The lock
> > - * should be released with stack_map_unlock_vma() which will release t=
he
> > - * appropriate lock.  Once the lock is released, the VMA may be freed.
> > - *
> > - * Returns NULL on failure, in which case no lock is held.
> > - */
> > -static struct vm_area_struct *
> > -stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long ip)
> > -{
> > -     struct mm_struct *mm =3D lock->mm;
> > -     struct vm_area_struct *vma;
> > -
> > -     vma =3D lock_vma_under_rcu(mm, ip);
> > -     if (vma) {
> > -             lock->vma =3D vma;
> > -             return vma;
> > -     }
> > -
> > -     /*
> > -      * Taking mmap_read_lock() is unsafe here, because the caller BPF
> > -      * program might already hold it, causing a deadlock.
> > -      */
> > -     if (!mmap_read_trylock(mm))
> > -             return NULL;
> > -
> > -     vma =3D vma_lookup(mm, ip);
> > -     if (!vma) {
> > -             mmap_read_unlock(mm);
> > -             return NULL;
> > -     }
> > -
> > -#ifdef CONFIG_MMU
> > -     if (!vma_start_read_locked(vma)) {
> > -             mmap_read_unlock(mm);
> > -             return NULL;
> > -     }
> > -     mmap_read_unlock(mm);
> > -#endif
> > -     lock->vma =3D vma;
> > -     return vma;
> > -}
> > -
> > -static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
> > -{
> > -#ifdef CONFIG_MMU
> > -     vma_end_read(lock->vma);
> > -#else
> > -     mmap_read_unlock(lock->mm);
> > -#endif
> > -     lock->vma =3D NULL;
> > -}
> > -
> >  static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_b=
uild_id *id_offs,
> >                                                   u32 trace_nr)
> >  {
> > -     struct stack_map_vma_lock lock =3D { .mm =3D current->mm };
> > +     struct vma_read_context lock;
> >       struct stack_map_build_id_cache cache =3D {};
> >       struct stack_map_cached_vma *res =3D &cache.resolved;
> >       unsigned long vm_pgoff, vm_start, vm_end;
> > @@ -337,13 +276,22 @@ static void stack_map_get_build_id_offset_sleepab=
le(struct bpf_stack_build_id *i
> >       u64 offset;
> >       u64 ip;
> >
> > +     vma_read_context_init(&lock, current->mm);
> > +
> >       for (u32 i =3D 0; i < trace_nr; i++) {
> >               ip =3D READ_ONCE(id_offs[i].ip);
> >
> >               if (!stack_map_build_id_set_from_cache(&cache, &id_offs[i=
], ip))
> >                       continue;
> >
> > -             vma =3D stack_map_lock_vma(&lock, ip);
> > +             /*
> > +              * Stabilise the VMA covering ip with the per-VMA lock, o=
r with
> > +              * the mmap lock if that is not possible. Waiting for the=
 mmap
> > +              * lock is unsafe here, because the caller BPF program mi=
ght
> > +              * already hold it, causing a deadlock, so it is only try=
locked.
> > +              * Once the lock is released, the VMA may be freed.
> > +              */
> > +             vma =3D vma_read_context_trylock(&lock, ip);
> >               if (!vma) {
> >                       stack_map_build_id_set_ip(&id_offs[i]);
> >                       continue;
> > @@ -354,7 +302,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >               vm_end =3D vma->vm_end;
> >
> >               if (vma_is_anonymous(vma) || !vma->vm_file) {
> > -                     stack_map_unlock_vma(&lock);
> > +                     vma_read_context_unlock(&lock);
> >                       stack_map_build_id_set_ip(&id_offs[i]);
> >                       stack_map_build_id_cache_set_unresolved(&cache, v=
m_start, vm_end);
> >                       continue;
> > @@ -368,7 +316,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >                * of the same ELF binary): reuse its build_id without re=
-parsing.
> >                */
> >               if (file =3D=3D res->file) {
> > -                     stack_map_unlock_vma(&lock);
> > +                     vma_read_context_unlock(&lock);
> >                       stack_map_build_id_set_valid(&id_offs[i], offset,=
 res->build_id);
> >                       res->vm_start =3D vm_start;
> >                       res->vm_end =3D vm_end;
> > @@ -377,7 +325,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >               }
> >
> >               file =3D get_file(file);
> > -             stack_map_unlock_vma(&lock);
> > +             vma_read_context_unlock(&lock);
> >
> >               /* build_id_parse_file() may block on filesystem reads */
> >               if (build_id_parse_file(file, id_offs[i].build_id, NULL))=
 {
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 84e2fcbfae9b..2091830b2b6f 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -412,6 +412,68 @@ struct vm_area_struct *vma_start_read_unlocked(str=
uct mm_struct *mm,
> >       return vma;
> >  }
> >
> > +/**
> > + * vma_read_context_trylock() - Find the VMA covering 'address' and st=
abilise
> > + * it for reading, without waiting for the mmap lock.
> > + * @context: An unlocked VMA read context initialised with
> > + *           vma_read_context_init().
> > + * @address: The address that the VMA should contain.
> > + *
> > + * Read-locks the VMA like vma_start_read_unlocked() does, except that=
:
> > + *
> > + * - If the VMA cannot be read-locked right away, the mmap read lock i=
s only
> > + *   used if it can be taken without waiting. This is for callers whic=
h must not
> > + *   wait for the mmap lock, for example because they might be running=
 in a
> > + *   context which already holds it.
> > + *
> > + * - If the VMA cannot be read-locked at all, because VMA locks are no=
t
> > + *   available (!CONFIG_MMU) or because it has too many readers, the m=
map read
> > + *   lock is left held instead to keep the VMA stable.
> > + *
> > + * Return: The VMA spanning @address, to be released with
> > + * vma_read_context_unlock(), or NULL if there is none or it could not=
 be
> > + * locked, in which case no lock is held.
> > + */
> > +struct vm_area_struct *
> > +vma_read_context_trylock(struct vma_read_context *context,
> > +             unsigned long address)
> > +{
> > +     struct mm_struct *mm =3D context->mm;
> > +     struct vm_area_struct *vma;
> > +
> > +     VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> > +
> > +     /* Fast path: the VMA read lock, without touching the mmap lock. =
*/
> > +     vma =3D lock_vma_under_rcu(mm, address);
> > +     if (vma) {
> > +             context->locked_vma =3D vma;
> > +             return vma;
> > +     }
> > +
> > +     if (!mmap_read_trylock(mm))
> > +             return NULL;
> > +
> > +     vma =3D vma_lookup(mm, address);
> > +     if (!vma) {
> > +             mmap_read_unlock(mm);
> > +             return NULL;
> > +     }
> > +
> > +     /*
> > +      * Trade the mmap lock for the VMA read lock if we can. This cann=
ot be
> > +      * done without VMA locks or if the VMA has too many readers, in =
which
> > +      * case the mmap lock is what keeps the VMA stable for the caller=
.
> > +      */
> > +     if (vma_start_read_locked(vma)) {
> > +             mmap_read_unlock(mm);
> > +             context->locked_vma =3D vma;
> > +     } else {
> > +             context->mmap_locked =3D true;
> > +     }
> > +
>
> This is so close to what vma_start_read_unlocked() does that it'd be nice=
 to
> avoid the duplication.
>
> Unfortunately here you really need to know whether or not you are _relyin=
g_ on
> the mmap lock for stabilisation to cover the rare case of reference count
> overflow.
>
> Since you already accept mmap read lock contention as a reason to fail, I=
 think
> that's a sensible thing to do.
>
> Then this simplifies to 'vma_start_read_unlocked() but with a try lock' :=
)
>
> And also you can just eliminate the mmap_locked stuff altogether, since y=
ou're
> _never_ holding the mmap lock. And that should be performant also right?
>
> So you could abstract vma_start_read_unlocked() like:
>
> static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct =
*mm,
>                 unsigned long address, bool try_lock)
> {
>         struct vm_area_struct *vma;
>
>         /* Fast path: return stable VMA covering 'address': */
>         vma =3D lock_vma_under_rcu(mm, address);
>         if (vma)
>                 return vma;
>
>         /* Slow path: preclude VMA writers by temporarily getting mmap re=
ad lock. */
>         if (try_lock && !mmap_read_trylock(mm))
>                 return NULL;
>         else if (!try_lock)
>                 mmap_read_lock(mm);
>
>         vma =3D vma_lookup(mm, address);
>         if (vma && !vma_start_read_locked(vma))
>                 vma =3D NULL;
>         /* No longer needed. */
>         mmap_read_unlock(mm);
>         return vma;
> }
>
> struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>                 unsigned long address)
> {
>         return __vma_start_read_unlocked(mm, address, /*try_lock=3D*/fals=
e);
> }
>
> struct vm_area_struct *
> vma_read_context_trylock(struct vma_read_context *context,
>                 unsigned long address)
> {
>         struct mm_struct *mm =3D context->mm;
>         struct vm_area_struct *vma;
>
>         VM_WARN_ON_ONCE(context->locked_vma);
>
>         vma =3D __vma_start_read_unlocked(mm, address, /*try_lock=3D*/tru=
e);
>         context->locked_vma =3D vma;
>         return vma;
> }

I like it! Thanks for the suggestion. Will include in the next rev.

>
>
> > +     return vma;
> > +}
> > +
> >  static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
> >                                        struct vma_iterator *vmi,
> >                                        unsigned long from_addr,
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

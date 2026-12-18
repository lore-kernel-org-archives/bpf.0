Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611667;
	b=4YEHcixGDgZcJ/JgEm+BQBJgsKbZbf12r4F6ZYK7nFwDMvbx4zYm3SCp2vFTI4Zg9N0i
	 G2gqBKQFamIV/n4Sw8r1UWcYVc3VM0HWB0rUpL10iqf6NomSs6K2DShYCwnpzw4WE67rj
	 JaLZ0BEW7jS75DCOGoJsC2gxBNqfK/aZywXiFHt7kMAcBweK/kM3BgpvOXq9t6sJ3s3KW
	 XKZ7+VL/t5JcOqynMRR41t1o6yzf0PbMahWE+O58FTRiPTQZytcU7qoHRy/81Fp07y3ee
	 ampoOeliC+QrqFX4Bx6mJj8UFCoxRAe6WvJRA0i/UhIJlb/mRObxgrP8x7vPsX5U4Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
	b=LbOTHskO2H5MFPL87YiEIdoXBG4hyTjvDcs9FvXbrGcK2xSCvgtUgfOnury5gF/7zOaU
	 zHuU6QgEVXKMHJC7NpfD6lS+ZyaBGbxqbhMhMFjpo5YHTS6GvdOXK2+jHuOwDNXnoem57
	 rQZEn6p9yYAnZdbVdFQdckKPSRLAPVWbvwgtr0XJ5SvPRuXPTlAdhPj3IeKS2o2PHE3uw
	 SbEAB1JCf7QOtMmOHM5ZqWhMnPwmej/DyvrIi5WktbTqI5oXeeGYiBt3O4r53L4u32M6j
	 WCGtzSnYXJ4PpGVgH0jGlt5+yzE1KtJxGoVmWXy774yOagYLkO23U7QUjQjFGOKIBng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40287606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40287606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560369c1dbbso23021cf.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 08:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611666; cv=none;
        d=google.com; s=arc-20260327;
        b=EGmNLIAyXadS4Vv3Uo6PFTqlovYmCGTdaZqR0jym+QkHPyx60QxIeLURHc5s3559W7
         t88XKw5skTOYIqzAM2UAjJkvpT81CbsyBPyTcP46sLUe7Lzs1eCm3KkuU+qZYz9dOyCn
         7wPxOdLXcUQF9UDwFM+KB1/OxULZqkFB5fGL82KbQM1F3tx/32wNZUktchvlTzTKkZhs
         aQoWjh9KIfuBLSBwjobUfT1bTD6lsTqZixeFc4knpaJsKZbpZ3MuBwU0lGhfc2Hq6SAV
         DVyDQaBdYryP0bVCOCX1+y/BMVS0QikXesn2kbYxG8HyX4VKTGb7+iMQn4lrsExf8P8D
         cgpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        fh=YH5/zmHfbmsVO/SbyoMWaG9vuQZqrdTkYi66XFRzZfs=;
        b=UMZrjFqD/Qv5BQijzTlgOtpHMYwjw1aLIkTcQvn4X2vN32CsrxRVUMSi0zLeSLXDpG
         zGiUaW3DT1s+PoHc57pjm/RaQVDccErXNp83emNp6vZjHXPsDWQbf80xr+ng0UqH9Cuf
         pdyNuKhVomSytUsetnqLJIQqV/MdFOYOF+iKp7KDJtqniz2SSqHPB4Rsvg5e2VghfQtG
         D24EyZjyYRldG6vVWtCKjvry1O8c6pYY6uB2bN93LvA9xUzq/2+QA7ADlhUI3Dx/wV5W
         /8JCvl3psksirz1W8tfdAd0nUy7CGDn6u3BAn7pv5ArvqCMpy9ejxuRL8w1YJr7Z8NAT
         57rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611666; x=1798216466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=ZHcCL9+uxxss1af2lgVG1kkYzOtmbqKRw0MQkSF9jVbL2PrYBovYShZz+iN+tYxy8+
         1jcqzll+itAp99FUuavnIa7Rsv7NDNm0Bt5F2IKDaHoU9O1QOZei9IXBnPO8fT2kbO7S
         mlhxyBjRRk+r/fiy742OmVgPvCzbpNaZhlx3ML3rkjCSOSUBZCo/nr+io0R3RrUKy+U1
         MVe6RAFMI/MKvtzPpKEGzc4lb0VeeHKHg95Fa9DW1VU1szwvCRRafgp3q6abfZD1q1KR
         6p/3jF8WjT/edyM3mNmz3biREDGvQMwoCC4eDAnc9rWVdJjMvdczgVCxP1oo182mKC83
         QKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611666; x=1798216466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=GZJsmhEDl6mOwc3WaUJ49P9V9B7tp+yeLLYjoQv6FpJDLCNIavddO1MnoEeou3uRWy
         EjIIeUCaj8/EinHQngkp7K9DnfDwzGoVWogGRbAMKtx6bB57z1u64S/RcPpKkP8706r7
         F2Q6p9jHcqJfS1frwbmPYprSWROqBep8DFRnN/sBGEjmHyVkn1h45iaP20QTvraoy5mX
         wq6cBCl52OeJVv8n0aPIU0EieHahuEFKJIlXDWG1n2VihvwdETHdtirZrZaPy2lBNG5H
         NhhiwmWvHO2CBu2yce5m2l0HyYLt/G/BAgKyCX6tvE1gnWN0w5TqJeUml5qxfaqMoPA5
         5KyQ==
X-Forwarded-Encrypted: i=1; AL+hErE6n9utsudOiZ2ds4aVocP/mamjffIPYqQEOrDJ/v1pkWHskYJo0LtBhp7s4rWptzNs2Z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFziMS6HdOqQq74Ccle41lBOlXaaOPBrTqBG09XORuqZq/34+9
	OqKM2icd+SqGROz090dWLi7G0NrFxCC95ElbXVRBYHq/MOazilXFL1WrOFTVVDpFwmLVA+6f95P
	poI04mzDX0czakDSmcopOM3NBgtboHi1kigszKp7P
X-Gm-Gg: AZFdTZej+BaH7K15FRdACin+C4so5gEQCMg5vE1ww/dzDRkSHKOcGFVTSUMxtcwHF8i
	eT7rtZNEN/m8uEs9xVwRzBqHTblL1gX725EsMgtiUitJ/DDxxCpv/+hggDXJD1ZxAxBXjn5U4nc
	+n89VRzbEqg6GyWolfBf8DInTnxu5HYEIHXLd6ZcfUL+34T7OByecafcXVyweO7NWj8MC3sA+l8
	qlffY4H3VovU4LMOqqC3q0O5WNWbewrXu48JSiKvtx7AeODlobedxM1omjY5s0RwAODKnzEq3qu
	NqQY8/ulUWwvxcGl93NLI5Yk1wHoo3mBGKL6+nwnXgwwr3EIFf0F88lHr+x0wiVQPqwxarhfhFX
	tBLs//dtlmniSlk6SoOCPJ/JKVoJpCjLZrdB1j3dXjNHYPg+MyitR73WG6cR9uXSndm3UEe5Oic
	3uGlcRVkWFdEl7obun
X-Received: by 2002:a05:622a:480e:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-560671b9804mr269361cf.7.1797611665289; Fri, 18 Dec 2026
 08:34:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
In-Reply-To: <ayVHNPdWoUnB2ebI@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:34:13 -0800
X-Gm-Features: Aa3M54oomYAomF81wAhPg3aIEpRiI-kSkPk07jHu-HkAzoSoVpYmgFjWF5jFz1w
Message-ID: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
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

On Fri, Dec 18, 2026 at 6:48=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> > Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> > vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> > vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> > handle !CONFIG_MMU explicitly:
> >
> > - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
> >   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU becaus=
e
> >   vm_refcnt is zero, rather than returning false up front.
> >
> > - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
> >   looking up the VMA, and calling vma_start_read_locked() only to alway=
s
> >   return NULL on !CONFIG_MMU.
> >
> > - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
> >   vm_refcnt =3D=3D 0 and returns -EAGAIN, causing lock_next_vma() to lo=
op
> >   indefinitely on !CONFIG_MMU.
> >
> > - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
> >   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
> >
> > Handle !CONFIG_MMU explicitly across these APIs:
> >
> > - Return false from vma_start_read_locked_nested() and NULL from
> >   vma_start_read_unlocked() on !CONFIG_MMU.
> > - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> > - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU=
.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> One small comment below about desired follow-up but LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

>
> > ---
> >  include/linux/mmap_lock.h | 21 +++++++++++++++------
> >  mm/mmap_lock.c            |  9 +++++++--
> >  2 files changed, 22 insertions(+), 8 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..8013e3d6dfa4 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_are=
a_struct *vma)
> >   * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> >   *
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > + * function can fail only on !CONFIG_MMU or when there are so many rea=
ders that
> > + * vm_refcnt overflows. The failure case is very unlikely and is alrea=
dy annotated
> > + * as such internally.
> >   *
> > - * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> > + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or=
 vm_refcnt
> > + * overflow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> >       int oldcnt;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return false;
> > +
> >       mmap_assert_locked(vma->vm_mm);
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT)))
> > @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > - * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > - * which case the caller may fall back to using the mmap lock.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > + * has too many readers, in which case the caller may fall back to usi=
ng the
> > + * mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_stru=
ct *mm)
> >       mmap_assert_write_locked(mm);
> >       mm_lock_seqcount_end(mm);
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return;
> > +
> >       /*
> >        * VMA seqcounts are not updated on unlock, so once the mm seqcou=
nt has
> >        * wrapped, any VMA still carrying a sequence number from before =
the
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 785ebd909c18..af0f46fa7af3 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >   * looked up, if a stronger guarantee is required, take an mmap_lock.
> >   *
> >   * Return: If a VMA exists which spans @address, return that VMA, read=
-locked.
> > - * If no VMA is mapped there or, very unlikely, a reference count over=
flow
> > - * occurred, return NULL.
> > + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU),=
 or, very
> > + * unlikely, a reference count overflow occurred, return NULL.
> >   */
> >  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
> >                                              unsigned long address)
> >  {
> >       struct vm_area_struct *vma;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return NULL;
> > +
> >       /* Fast path: return stable VMA covering 'address': */
> >       vma =3D lock_vma_under_rcu(mm, address);
> >       if (vma)
> > @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return ERR_PTR(-EOPNOTSUPP);
>
> Again, would be nice to eliminate these things, but can be a follow up :)

If what you mean is eliminatig ERR_PTR return then it's done later in
the series for this function.

>
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

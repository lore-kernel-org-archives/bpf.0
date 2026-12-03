Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323596;
	b=J61NHMgAUd8TYEvVvTDIFJRl9AcNr4hwUSGCdKC2SzC+seI/Pwej11ceuSZGbWdgralA
	 AkUPvlFDHLS8r8BWXIb0DPXVoJksszEp9GJLrdZ7O9ChyVoO9URpbftqD31fuQDpN3851
	 4Uq1ot/9gX0hGsCYtJP7c/Rb120fDR72osmoGNdnQNp6SgqNvKS6DZsUqonVLnKFDGhwu
	 ZHBmcPTMSUvkySX77Qe1qWTc9StMQShkJOJcTFsUScZwTo91UVWBmJrC5OwctgAgSb1f9
	 fk+BsGUzOyL3LG7MALU6ZydUBL1IzrcQAXpLgChSBPecz9krVpTjMEImGs7ATFT6U/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
	b=nDWbuLM3GygNjrTv9PZQ6owC74Svtioxsj+UCh0on/XGiJh9Kw8bxRAXFRPSw2ZJrb9v
	 zMKva5DhDKYkNG+z6MGiZtWA4t3UPBEgGHEO+XmQ/t+zCAINZg7sOCCFYGM8OULJiyu/O
	 LXlvjYBAIGIHLP+xM8hEfhGK9oQJXcQh1ycAKG6PwqH7UUyiLWQDGc5tbzs14+Y2mXmLh
	 mb7kHvCfB81GjfrktnKi/BqoD5G3BRPbpHuN7LZvUwsXMS+EeqV7IBu+nEL3wFyj5Oq2R
	 8ctUpguzgMUkphVVh3XsCt4/zTnWL5yHi/NMXwACeOm9MzqYMedxQmGqjbRBw7OfVMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AR7fJmUA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7C2606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 18:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AR7fJmUA
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5f67966adso777357b3.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 10:46:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796323595; cv=none;
        d=google.com; s=arc-20260327;
        b=DfMl/iclWKw6JyXa39/P86ZKXLaOpNeLKK/oI29cqVFOa09w0K06L9eR39Ui8S9T39
         uK2znNBZ8X/3AAyOj694502Y0Jc2sgJFnVy8cTu5/4meMkT4On8ARCx0u7Of9yWJhNkd
         oOeHg+9rkmojOFx1oVP8I2/V522kYYPa3kDytiRJj32JstI29nEwIAGMIwb0tKAT+y1f
         4xCbFFH9aXdM0CM29OtiAyvhAUFP7+1ipfPIiXilS1dMzGYZCyltwmfqR8Sujytu/Cvx
         UvItfhEzBH6ucvOHeN6YnyvG+09jUHxZZ3vY7R73vwdUjxwUkaceipzHiFbWUuniBPJo
         Y74g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=STUgcij196qjBd6ZkXnyN3f6QSXnudIc4oC5I6OBeNfdL/2F+wJwNWUx1H/e2zZO1k
         86GICOctSrpsNUKe4IXadG7LJeOQp0E8xcuzCd03Cwp82jxfuqKWCKVQ+zFbM1aC/laE
         hFRYzHVFKCR+EGh0TbR6S92c2pI1J1wVAYudpIBLKoG7IsIKHhxpxb9nQsY/RKwhv/uH
         oYj97nUHPiLjOPBSGyeJbTWBZtDUu2javNJZB+K3KQAGWUwTvAoOlWqZVUafHHmgrLWD
         n46i51IdWGM33Qs2de3I/w1RllkV2b/6WOAPh3BvC0IDccJWRq45geKlKLnifstfbOP9
         vrQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323595; x=1796928395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        b=AR7fJmUA2k5p7t0M5CdbDXY460EximOblqcHeOu7ks0yQur14vfkWvmz+8J6RHJWtP
         /baH1cUohkb7ewWdQMvmW4/Jj2tNLjK9jDf/z9lRhNdWt91wfvHn/OwMb4VR2qcRcplQ
         Xz2fAAJnz4iDax9SE0ZXgqyN9FmEpYmUgIU9CyFU4+Os8hqy3bmlwxf5Q1sg+Edt8Aiw
         BMmSC74+x6VCAGBu3Ctv9vQx+hGjTC3t7r+8Ix6OBIlTdqbRpMFFm29ti8EcHpCAsFWP
         7KYKQiJhl4KYq0PGx+bemhj9d8rlBFOfAwu4ZnkYPyyc5f8m+tmqipCW3WpKBjl1CIiP
         XwVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323595; x=1796928395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        b=cFq7oajMgscVW8K4XaZAJy4RGNx6xlLoZHITF07czHzsALxepiFIi7qT59O2mwfrAM
         a/KXjdX0P3UeGeSHgsl/2QuLQrJLPHuzn9N9fdpyRFDcdYu94ZEuoh5FhnaHxTqVx+9U
         SUmX+/p+r5c1ojrQGp4WvGSyJfYBnSxm1IcqNnDzHZ9zuGsJaE8t8NKF4/OXQi/FiQzV
         nqXFvvty7notstzum2NY/5f2YAAI1CWLZX5SG9ym+rotbTf5uyNcfQNZUPXMf/sSLtwK
         4MegMjF36zldkG3/4TMKRp+mKXzkPg+pW2wBjkTpFQ2iaZs6SuZtUXGZ8NSWrnrxBaR4
         dZRQ==
X-Gm-Message-State: APuU4Z+T15pxDc9G2nHwcZTvOAMrP7sNC7uf1PVan8JlnfB0OAVXPUME
	bj1DEZX4MhZ3Kw1n+5ZptOFaVGaHXLfSMa5YWiVh7zwFHBjxgE0sugLpQcAGg8SSgpuazpFxftl
	e6ve39ePojTpdXCewgWDc2ENY4Kd5c69wtsY8UvlcYg==
X-Gm-Gg: AZFdTZdfi4BFL03z004K8/8QO/JO6UGvkk2KIIWjjyZGEq5+hzQwfMc5UO+lowc3R5j
	DuKHsAAm4DttBxqL5Q24xWHekgF9cSairw2BqxeL2Ets6g8YqNR+q75GqNKLyGtRAFTEkqwXHVz
	TYs046lfM/l4wcaLChyENA3EFik40vSxpZF8AADBV1Nkc3Q41yQ+sGneE/UxeuTkbcBLGY5j2/V
	9JDIyNsbkTvMpQsmhHIKAURcneYMZp/B2bo+Ckx9K1gmeaeQS/jCVYBxaZKGyS34iWEQS0MD10M
	XY3gjv2VfptEsEk2kXoj1nughvxRJol64KPUk66H3rCq52X0sRtTifz640Upu28pDNdjkBubgzn
	49FOdduoWlP77qSRp2XZN/mh2VnOrXFwrFrYf2g==
X-Received: by 2002:a05:690c:e194:20b0:8b5:7ebc:f814 with SMTP id
 00721157ae682-8b57ebcf8cemr89500087b3.9.1796323594409; Thu, 03 Dec 2026
 10:46:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-2-a.s.protopopov@gmail.com> <sashiko-outbox-247902@kernel.org>
 <axGL-mKOujj7q7_t@mail.gmail.com>
In-Reply-To: <axGL-mKOujj7q7_t@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 19:46:23 +0100
X-Gm-Features: Aa3M54rFtBXpTr6DDvEjl1_DP9yzLL7LAOBCgXC_HqOsQXwDxk6mY0rh0MrH7RA
Message-ID: <CAGn_ity7K6XwwSbiFk-80pKKKmBsiwGUWBKn-uqa76kSthj9XQ@mail.gmail.com>
Subject: Re: [PATCH v1 bpf-next 1/3] bpf: Let sleepable LSM programs attach to
 six more inode hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:22=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On 26/12/03 01:54PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] bpf: deadlocks on iint->mutex via bpf_ima_inode_hash() on new
> >   sleepable hooks
> > --
> >
> > commit c74a8d22d2a0ea129adadaaf835239097c8412ae
> > Author: Anton Protopopov <a.s.protopopov@gmail.com>
> >
> > bpf: Let sleepable LSM programs attach to six more inode hooks
> >
> > This commit adds six inode LSM hooks to sleepable_lsm_hooks, adds three=
 of
> > them to d_inode_locked_hooks for xattr setters, and blocks xattr setter=
s on
> > inode_copy_up.
> >
> > > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > > index 1e2acb7581e70..62303210dde91 100644
> > > --- a/kernel/bpf/bpf_lsm.c
> > > +++ b/kernel/bpf/bpf_lsm.c
> > > @@ -340,18 +340,24 @@ BTF_ID(func, bpf_lsm_file_open)
> > >  BTF_ID(func, bpf_lsm_file_post_open)
> > >  BTF_ID(func, bpf_lsm_file_receive)
> > >
> > > +BTF_ID(func, bpf_lsm_inode_copy_up)
> > >  BTF_ID(func, bpf_lsm_inode_create)
> > > +BTF_ID(func, bpf_lsm_inode_file_setattr)
> > >  BTF_ID(func, bpf_lsm_inode_free_security)
> > >  BTF_ID(func, bpf_lsm_inode_getattr)
> > >  BTF_ID(func, bpf_lsm_inode_getxattr)
> > > +BTF_ID(func, bpf_lsm_inode_link)
> > > +BTF_ID(func, bpf_lsm_inode_mkdir)
> > >  BTF_ID(func, bpf_lsm_inode_mknod)
> > >  BTF_ID(func, bpf_lsm_inode_need_killpriv)
> > >  BTF_ID(func, bpf_lsm_inode_post_setxattr)
> > >  BTF_ID(func, bpf_lsm_inode_post_removexattr)
> > >  BTF_ID(func, bpf_lsm_inode_readlink)
> > > +BTF_ID(func, bpf_lsm_inode_remove_acl)
> > >  BTF_ID(func, bpf_lsm_inode_removexattr)
> > >  BTF_ID(func, bpf_lsm_inode_rename)
> > >  BTF_ID(func, bpf_lsm_inode_rmdir)
> > > +BTF_ID(func, bpf_lsm_inode_set_acl)
> > >  BTF_ID(func, bpf_lsm_inode_setattr)
> > >  BTF_ID(func, bpf_lsm_inode_setxattr)
> > >  BTF_ID(func, bpf_lsm_inode_symlink)
> >
> > [Severity: High]
> > Can adding these hooks to sleepable_lsm_hooks deadlock on iint->mutex v=
ia
> > bpf_ima_inode_hash()?
> >
> > bpf_ima_inode_hash_allowed() only checks bpf_lsm_is_sleepable_hook(), s=
o
> > sleepable LSM programs on inode_set_acl, inode_remove_acl,
> > inode_file_setattr, and inode_copy_up can now call bpf_ima_inode_hash()=
 on
> > dentry->d_inode, which locks iint->mutex in __ima_inode_hash().
> >
> > vfs_set_acl(), vfs_remove_acl(), and vfs_fileattr_set() hold inode->i_r=
wsem
> > across their hooks, inverting IMA's iint->mutex -> inode->i_rwsem lock =
order
> > and causing an ABBA deadlock:
> >
> > CPU0                              CPU1
> > ----                              ----
> > lock(&iint->mutex)
> >                                   lock(&inode->i_rwsem)
> > lock(&inode->i_rwsem)
> >                                   lock(&iint->mutex)
> >
> >  *** DEADLOCK ***
> >
> > CPU0: process_measurement() -> inode_lock() -> ima_appraise_measurement=
()
> > CPU1: vfs_set_acl() -> security_inode_set_acl() -> bpf_ima_inode_hash()
> >
> > On overlayfs under IMA or EVM fix mode, security_inode_copy_up() can al=
so run
> > while iint->mutex is already held, causing a single-thread AA deadlock =
(and
> > normal copy-up inverts OVL_I(inode)->lock against iint->mutex across CP=
Us):
> >
> > process_measurement()
> >   mutex_lock(&iint->mutex)
> >   inode_lock(inode)
> >   ima_appraise_measurement()
> >     ima_fix_xattr()
> >       __vfs_setxattr_noperm()
> >         ovl_xattr_set()
> >           ovl_copy_up()
> >             ovl_copy_up_start()  /* locks OVL_I(inode)->lock */
> >             ...
> >               security_inode_copy_up()
> >                 bpf_ima_inode_hash()
> >                   mutex_lock(&iint->mutex)  <-- deadlocks
> >
> > Should bpf_ima_inode_hash_allowed() exclude hooks called with inode->i_=
rwsem
> > or OVL_I(inode)->lock held, or reachable under iint->mutex?
>
> Yeah. I think I will add another patch with
>
>  static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
>  {
> -       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
> +       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
> +              !bpf_lsm_has_d_inode_locked(prog);
>  }
>
> as it might affect older hooks as well, not only those added by
> the series.

(A small update: looks like path_chmod and path_chown should be put
into the locked list, and maybe more hooks. I will also add this
change to v2.)

>
> And then add the security_inode_copy_up as an exception (because it
> doesn't look to fit into the d_inode_locked list).
>
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203134411.=
1092433-1-a.s.protopopov@gmail.com?part=3D1
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029190;
	b=A3PoHwMq0j3zuqIAWL9LMOFBnvHgQ2E6GvRaPtn3ZgVMLQ5cBJJ1cV9VSsp60100jZga
	 iserjj0TPYxApFDaP1Z15HG+KGqW47a111xo6hg/aXNz77FvawnhD5cXb0MCzocyD96hV
	 yjv7ic027b7NasvcGi1YZDXgHnKsnE141HfqN34bWgwsuZPmnM5Rf10EzVxl4GMZOjR/8
	 1ehr6k6zwimsYZKsUsNzSqbIkZEG5HVGN6IM45iLn25jmuOiRZbiKjwQasCFm+2fTdhrE
	 iy15LUS9P2a6ZVOBtruraqARWfLKl42H/By0ssGEEwqWGMrBOIbEZ7tStQKSp5bTtxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
	b=ZylQ3Jq2bGxdk+rfPyzYSGCFtEhBIa3/7mi/SxfGv7v9dMsk6xEDZRY773dH9rxRqeuQ
	 Nexrisjj1rH7wVD09n7aoXhSgxureGwjQWWBKWSWZpb86CCZR3OfdsjUwg6t3ctRnljVK
	 bawj9D7xouE8s8rXO/l6iCxdLVK8yaa5L1wF6QngZmX+6ikKKacQXPtaBsrFSpI3xmCPR
	 rDfn+sEKlr7ovJ4JIa+WiBjTZMS6R6cXfBSv9i1FUgZpl2gpoKXn5INiLUPYr5u1Rflhz
	 Vi+BoL7WZoEptYHjy3rBw1Cw9ZhogCHGGLYxbTmR4AiC7KYStjLmvyYGUMirt48g17Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9W1BSFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78C6606A32D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 22:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9W1BSFk
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so1105570f8f.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:46:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797029188; cv=none;
        d=google.com; s=arc-20260327;
        b=qPiWz4iNbktdzAU7dYoW+wcatTfIdGpNdhOASvxiGeGf9J9owcyWv3RW1v2mmEKWla
         BicfHrk/Pi3Sy+jRQhti3rIoBAesmdfP0VCsdRxMO1mcjj3/Rjrx7aFu+dt/7izSELpr
         EhCmWusWfFx9nNKnCFEXTBEwehtumFMp+IlbBmKdX0rX66R9mCTseBPoUZtR7AW/mY1F
         dVOBVoascGxIGwxfomLUWmXifs+brwU7/y/GMINc4yLws4A5/1DBhR85KX6lgKKdL90n
         J7loiXUT+r7dZAGP0NkTIPZueQ2IMQBD2brQR6RTsYUhBJeTXsGQacnjfTJbdyrIXGBj
         RRtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        fh=qE8KTjPlDiAnbeA8X+ANBbf94s0LZfhoiMwBjm5OrWg=;
        b=ON8O6bu25lnSkAaP1sdnphTVRObh0H04ek9VavErM3+SkqYvDEKm590mJiWNb8RVqz
         Ca/NSAgJ+S6Zt0Aq/Kjdhe05kfeU9Rsr1yGPrx70X56m8x5UILvzzrf6I+gJNGcO24zc
         1iFCZ7FBr+YznHjJ9MvZPGvUFJc0WsWY+XiPjXU7dVawtNh17nPCCR7hVpzPsIWnFG6U
         sHQfEJ+Zz5U003JAJTF2jLmQHuBfONi++7bktzFV3oR7dXZJsnqX+lJ8XkEXk9OcLayy
         8aVxyJG3badORWHGakCVuAmrGXaEQlAGvys3+kAJ7DQjUtNzcw1Mg3gXFUIndXiF49RK
         cxQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029188; x=1797633988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=g9W1BSFk0n8JXC2tBkZryC5ZuVrQxRnUD4HMw8SaQwz11uLmjDkp5sXyJKLazBMKHM
         8q8zzrpAKpvj2fVEoKZXWHaXQM/7lqvtSNkkhQjvk/sxbIwCKQQkrrTAVcDJOz5CgUpK
         ywB8frIsQ4Nuw0HdtcUMEKdxWNNVRJuRnFFN+49kHD0d+GmQQaicMo9nLd42r+3Z6yIJ
         Q/AekLl8rvSaxr+kUO/DkW6/SMDS3kw0Z1+jOy66s3YX5CVFIaIhUVuVjDlDhWq/tFnf
         AcuibTJi7fpHysKoZUEk/yLa7YOx0Je0tO138v5APFNpFzKu1UWI05dtJ9YvyCQqZW1U
         J4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029188; x=1797633988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=ks/IwnxRF6d56ZbSzOvoXveEWYWVBbnXI9wEl9cOE4xFFK0Rr+8GzccX7OcP/Z7XsK
         DtNODxG4xWJ47RUNUEU6c3cHoj6Sf82Zqi5NlOeizQrLxKI89ABoii2Q4iRkeQxb8xbL
         avsVdC+9ix6CX9SKX8QlCB5u8Hp7uA9zWMQrEZVV2nNYotPpdcAyCyqwirf02AcZUeLA
         Pg9NliRwr7x2Pb1ojVHKeVk4zNob9tC0u6GPYK7SKxfN3+PasuQulfzoPzTgBhHNXse7
         pwJ6FIZI6fmG8G2SFdynHEl3/nd6Cmv1BPNSW3W+N/NJkrR0i4bSa5JyQKgKynSw4frv
         as1w==
X-Forwarded-Encrypted: i=1; AL+hErHlciCPBIcSoJNPimj3/pLxG48+rBGS105opO6GR4Fj92QL8AFrUr70BRAXvZuNDOEUmJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jzN4rIeF3+031GvLi/59xAKPUN8rpdkmVZ/NnCXn8lSkF9WXt
	kdAF058uNDwkobszrDwcSnHbMiq1bCUnwC8wsm9oVdoPXBE5MAziyojAxg4FipNWYC70TfW+ImP
	PeSzNfVA6+B5cz1fcpbxJCqEGGZPXxrZTSQ==
X-Gm-Gg: AZFdTZcIswn+lNr1IkwU6SfVOy0YT9IrKtQ8IoauWnDc7H3GBXLgWEEWCptacO5Ntmy
	O+lG+gzQQK/YyncnZaM6PEGGTcBzpPbHi78lgIbT/2Mgtqk2WZtnqMbb/YNdK+GjjR8W70KOXy9
	46hRyS4upGDjvZTf1jnCONVzegmNZsHCNkDb9EvG3T+SgEr7Nt1CxvKBzIOMKL9yR3XE+towsGU
	bsEi/xalG3iWKWh5sd+eSl0EzzCqM92p7khHciAh6XCAUwrP/1w7ptQftMpRuZQSJFIQmAyp8VS
	jc88C02osqsjBfdk4pFy27aU8g8buw341fg0dTZDhwKMa4JkEiZ6jCaSuuOTAFDuPEsPLx18Rg8
	6ZKP0faDJLEk5pTuS+myJWZ8/sGSq1Pt9LmWWA13PCEUPtYGI0SE+NuI9bJ8F3tRAiYYziFXcLZ
	5wg1ur/mJrNtIXRtZkQeKWydtKnYobEngfCxrxdzo=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bc27a2f2dfmr88383315e9.21.1797029187916; Fri, 11 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210203257.11814-1-ihor.solodrai@linux.dev> <20261210203257.11814-3-ihor.solodrai@linux.dev>
In-Reply-To: <20261210203257.11814-3-ihor.solodrai@linux.dev>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 14:46:16 -0800
X-Gm-Features: Aa3M54oxQzGv_JX-B7hKg25AjtlQI2g-9Q9fFAcw0-ennU-IiOA75z8eRANmXCY
Message-ID: <CAEf4Bzbe=y4Xow6z7ZwA5FOiBr2Le1q8fYgQCuD+wfbiOkUUUA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 2/6] sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:33=E2=80=AFPM Ihor Solodrai <ihor.solodrai@linux=
.dev> wrote:
>
> compat.bpf.h declares scx_bpf_dsq_insert___v2___compat and similar
> names. libbpf drops the last ___ suffix of a declaration and looks up
> the rest exactly. So these names resolve the kernel's ___v2 kfuncs.
>
> The next patch makes libbpf drop the last suffix of kernel function
> names too and select a variant by prototype. Then the ___v2___compat
> names resolve nothing, and the wrappers silently fall back to the
> ___v1 kfuncs. For example, scx_bpf_dsq_move_to_local() drops
> enq_flags.
>
> Try the ___v2 names first. libbpf with that patch resolves them by
> prototype. Older libbpf leaves them unresolved, because the
> unsuffixed kfunc has a different prototype. It still resolves the
> ___v2___compat names that follow.
>
> Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
> ---
>  tools/sched_ext/include/scx/compat.bpf.h | 48 +++++++++++++++++-------
>  1 file changed, 34 insertions(+), 14 deletions(-)
>
> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 254882bd8ce6..fcbf7908defd 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -29,8 +29,10 @@ struct cgroup *scx_bpf_task_cgroup___new(struct task_s=
truct *p) __ksym __weak;
>   * scx_bpf_dispatch_from_dsq() and friends were added during v6.12 by
>   * 4c30f5ce4f7a ("sched_ext: Implement scx_bpf_dispatch[_vtime]_from_dsq=
()").
>   *
> - * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags.
> + * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags. Older libbp=
f can
> + * resolve it only through the extra ___compat suffix.
>   */
> +bool scx_bpf_dsq_move_to_local___v2(u64 dsq_id, u64 enq_flags) __ksym __=
weak;
>  bool scx_bpf_dsq_move_to_local___v2___compat(u64 dsq_id, u64 enq_flags) =
__ksym __weak;
>  bool scx_bpf_dsq_move_to_local___v1(u64 dsq_id) __ksym __weak;
>  void scx_bpf_dsq_move_set_slice___new(struct bpf_iter_scx_dsq *it__iter,=
 u64 slice) __ksym __weak;
> @@ -45,11 +47,13 @@ bool scx_bpf_dispatch_from_dsq___old(struct bpf_iter_=
scx_dsq *it__iter, struct t
>  bool scx_bpf_dispatch_vtime_from_dsq___old(struct bpf_iter_scx_dsq *it__=
iter, struct task_struct *p, u64 dsq_id, u64 enq_flags) __ksym __weak;
>
>  #define scx_bpf_dsq_move_to_local(dsq_id, enq_flags)                    =
       \
> -       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?      =
       \
> -        scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) :=
       \
> -        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?              =
       \
> -         scx_bpf_dsq_move_to_local___v1((dsq_id)) :                     =
       \
> -         scx_bpf_consume___old((dsq_id))))
> +       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2) ?               =
       \
> +        scx_bpf_dsq_move_to_local___v2((dsq_id), (enq_flags)) :         =
       \
> +        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?     =
       \
> +         scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) =
:      \
> +         (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?             =
       \
> +          scx_bpf_dsq_move_to_local___v1((dsq_id)) :                    =
       \
> +          scx_bpf_consume___old((dsq_id)))))
>
>  #define scx_bpf_dsq_move_set_slice(it__iter, slice)                     =
       \
>         (bpf_ksym_exists(scx_bpf_dsq_move_set_slice___new) ?             =
       \
> @@ -430,12 +434,13 @@ scx_bpf_dsq_insert_vtime(struct task_struct *p, u64=
 dsq_id, u64 slice, u64 vtime
>  /*
>   * v6.19: scx_bpf_dsq_insert() now returns bool instead of void. Move
>   * scx_bpf_dsq_insert() decl to common.bpf.h and drop compat helper afte=
r v6.22.
> - * The extra ___compat suffix is to work around libbpf not ignoring __SU=
FFIX on
> - * kernel side. The entire suffix can be dropped later.
> + * Older libbpf can resolve scx_bpf_dsq_insert___v2() only through the e=
xtra
> + * ___compat suffix.
>   *
>   * v6.13: scx_bpf_dsq_insert() renaming is also handled here. See the bl=
ock on
>   * dispatch renaming above for more details.
>   */
> +bool scx_bpf_dsq_insert___v2(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  bool scx_bpf_dsq_insert___v2___compat(struct task_struct *p, u64 dsq_id,=
 u64 slice, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dsq_insert___v1(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dispatch___compat(struct task_struct *p, u64 dsq_id, u64 sl=
ice, u64 enq_flags) __ksym __weak;
> @@ -443,7 +448,9 @@ void scx_bpf_dispatch___compat(struct task_struct *p,=
 u64 dsq_id, u64 slice, u64
>  static inline bool
>  scx_bpf_dsq_insert(struct task_struct *p, u64 dsq_id, u64 slice, u64 enq=
_flags)
>  {
> -       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
> +       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2)) {
> +               return scx_bpf_dsq_insert___v2(p, dsq_id, slice, enq_flag=
s);
> +       } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
>                 return scx_bpf_dsq_insert___v2___compat(p, dsq_id, slice,=
 enq_flags);
>         } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v1)) {
>                 scx_bpf_dsq_insert___v1(p, dsq_id, slice, enq_flags);
> @@ -506,23 +513,32 @@ static inline bool __COMPAT_has_dsq_reenq_task(void=
)
>
>  /*
>   * v6.19: The new void variant can be called from anywhere while the old=
er v1
> - * variant can only be called from ops.cpu_release(). The double ___ pre=
fixes on
> - * the v2 variant need to be removed once libbpf is updated to ignore __=
_ prefix
> - * on kernel side. Drop the wrapper and move the decl to common.bpf.h af=
ter
> - * v6.22.
> + * variant can only be called from ops.cpu_release(). Older libbpf can r=
esolve
> + * the v2 variant only through the extra ___compat suffix. Drop the wrap=
per and
> + * move the decl to common.bpf.h after v6.22.
>   */
>  u32 scx_bpf_reenqueue_local___v1(void) __ksym __weak;
> +void scx_bpf_reenqueue_local___v2(void) __ksym __weak;
>  void scx_bpf_reenqueue_local___v2___compat(void) __ksym __weak;
>
>  static inline bool __COMPAT_scx_bpf_reenqueue_local_from_anywhere(void)
>  {
> -       return bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat);
> +       bool v2 =3D bpf_ksym_exists(scx_bpf_reenqueue_local___v2);
> +
> +       /*
> +        * Without the barrier, clang folds || into a bitwise OR of the t=
wo ksym
> +        * addresses, which the verifier rejects.
> +        */
> +       barrier_var(v2);
> +       return v2 || bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compa=
t);
>  }
>
>  static inline void scx_bpf_reenqueue_local(void)
>  {
>         if (__COMPAT_has_generic_reenq())
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
> +       else if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2))
> +               scx_bpf_reenqueue_local___v2();
>         else if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere())
>                 scx_bpf_reenqueue_local___v2___compat();
>         else
> @@ -541,6 +557,10 @@ static inline int scx_bpf_reenqueue_local_from_anywh=
ere(void)
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
>                 return 0;
>         }
> +       if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2)) {
> +               scx_bpf_reenqueue_local___v2();
> +               return 0;
> +       }
>         if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere()) {
>                 scx_bpf_reenqueue_local___v2___compat();
>                 return 0;
> --
> 2.56.0
>

Tejun, are you ok with these changes (and them going through bpf-next)? ack=
?

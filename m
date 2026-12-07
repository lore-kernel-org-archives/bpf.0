Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650492;
	b=MSC7AXmGwL9ReW28wlfctcVHb7fhA9+B/+HQaqY+hGNORslILcwG52wvrb6VdGmYu3iB
	 LuiQ76QNLnCh35VEAtKSLFEm1whMZ9uklwFFxz1erWVFIPo3i+INmZJPen/BLQ+lhRox4
	 8txzo5LqeDN4YmfdjyS8wse4XP/u5IS35jo92NwA0tzMBrCZjDyOcwD9ctscvb7OeU2uh
	 spzyVCKu0rkSa7hiqDWtNZ4AXypx5RsWZYfvEX2BJiHJRWPieVsyL6TOCDiFAIVbUjRrD
	 DtgS0likqKnNaAWKnZ3INmYvD3Rto8DI+bTZlcz+MNvjjU7zPXRbl5tQlRyPPU9aABQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8Zg1t0V3G4URXuVN39F14BhDVwjt5aCpZZonX7O9nzU=;
	b=KVpZLH9FXAFGs8zVA5Gzk9np1XrDjGYA1S8t7oenp74Gm/j++cv72c2ILSHGZAc7sBpN
	 EvE8YBS6STDTSNYqb+ITQ70Z7I2dAXhPAYWoeM9FJ+lrI8jzTptfQI/GaBXhPAZ7W4+Ds
	 fM31FvmD8aH8A5SPhe396mFI7ZbVqs2jruewD6itPPtkisApVjyapu0O+HddytsoCQIpH
	 DmcHpczNcY4dDhXwIJYXyh+X6nAPw0/Ha06UF5Yq/3G8/suVoGeOGlWb2NOzT9lQX6mmq
	 esqu12c+BVhPGjZZKUD1rB336RsehZo485YXwYKB5qCV8a6Nw1JMahkUuInrKIrezNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ml44faXf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08924606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 13:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08924606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ml44faXf
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4e2fcc300so29473517b3.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 05:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650491; cv=none;
        d=google.com; s=arc-20260327;
        b=MsMGWcQBaJZnd0ukIG7znXjj+EbPgD5q4RGOegHzHaE4J5T2GOQUs4MV6YotqSJZN9
         JN0g1fxokzdBaOZOkRbcOcUBUWZYCpQWzGV8/qqslVCyZCbpQcdoD3uDY9wOc+zEpV12
         Kqvr119HcHfWYCOKWOfPGssGbUv29uslwIexGmeKsstEBi7C1hPblaI73Hw2xYjX2B4T
         DzLXvgDm5OSShP3jnoYNSlzl9Jw+yPAGLNbBiDPszFr2rAe9WH/eX3QMXL1NnI0ZIjGL
         XdzZO5cUOwL90iCYclPsi9vMsDxZ/6fvRtiB2RbLqGJL/daLOTQ2e/1XYHceA9gYaGyf
         lK7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8Zg1t0V3G4URXuVN39F14BhDVwjt5aCpZZonX7O9nzU=;
        fh=7lwMdkuQcGH9Kf6vaW3ryCHxVuOLZpr/558PcY+XuzY=;
        b=R0vybBM87uTwKCpaF/nKNT7yqNtfIXitAZckegNOmRe33B2WK2vA6wUyTqKtcjNVVC
         yrI/I3ZMPkfmcodRu3ons7UNMc4KaGdw15Jb0Heo7sAWYV5xGn8osTt6VDN91UzFEu6a
         Yc3+k8x/gWQrgy6gym2PaKBk5L8d948NmUtA/GIs7UYsa7L06W+BI26LNjRo2dH4qYDB
         76dUMX4U0EC9I4gsULeCHt7K/yTrv565oipIbWL0GaVjgCyblT3/lakXNm8KzMYoOqth
         IW2645QUs9HJZ6vxtoRVbp0jSTe8Lhzmeoclntz8E0q8v/tAZ8i1i3cnNtPeUXwLCxhB
         bOcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650491; x=1797255291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Zg1t0V3G4URXuVN39F14BhDVwjt5aCpZZonX7O9nzU=;
        b=ml44faXfu+3/2wc7RqpgKPo8sOljMnGehVC/ygYN9d0I+bfTqbTIaipbmtApd5i+i8
         mShyJqVC/1YoN7FE3563KgHbDXs2ob37XiNRPmjACA49XXZ46/FeDkoJUh4cqvBGW5xN
         QrIb2r7k+W+6V7LdP4WrcEWlsX/yUR2VEblkSdpXVnERNtg8if+0UxFE8+qWL0YUGaCH
         mdZAN2yENGZeyUTgFzTM2piMn+fAXS9b5Y7B43+63kQ9y8dx7XspSbWrJy/i1MA9kz6o
         Dfd3UTazwWNVxgWtLrQFR7yDVoaXC3MhMMV3iShAZHPqYbnnhXODm8XtBRs9npCnQf97
         LqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650491; x=1797255291;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Zg1t0V3G4URXuVN39F14BhDVwjt5aCpZZonX7O9nzU=;
        b=QnPff8Txd7sVt4fh2p3cLrxOU0Ux/TYRysR0HHzKlFq7KVmCqBZsnJwqcmuOYfGHGF
         lQRq5g3osS3AMi5F/QYTVXieATqmVKp6bGAojoEs0NcbUp1Y469Mr/6Qqkk9nCCge9yY
         GyXYWC+hnS2cOTv8XfQHnftRDz+fWVlQpNw0wcHSvtKp/bqk8fO/CwHQzsxnC49A/+MN
         XkRZuItVwCwptoD/rWEs2tdnGUEdraidAjNXGA6Hu9klMTsnxOO5wakvpQxVs1oj5FmE
         pemI2QU3yR2q1xiKnomFlISA23rZEZDfzor+AIEKbrooeKKeWD+FJhKp8zejfTx+OeG2
         8KvA==
X-Gm-Message-State: AB4q+uGV6keZNph123wo/8nFsIGXo1L5UHi6DLf3rCAkzI6kGdev6ffv
	5l/R7MQNFH7Ik/UPEdXyg6768oX626PXdRLxzKhthn5bMxi94jug8gh7t6uEOU4k1ykMFpXUPlf
	Nms+4J1sKO1mAg94B7BRRuyZ0cK959Ow=
X-Gm-Gg: AZFdTZcdG8UJFbCGnzD1nFq+XV7SZ5JEOOo2Jz2ylk41VXHTrza/Nd7EEuJ9Jtb+Y/n
	9OZFYatxGDxq61ii33/s5U/zXCQ9AMvXuFxATqTRQeXHh5Nallndner4XgiGrQ7d4iioP6Mn7eS
	dgFMzJlwI7N5QG6YBpPij+/0bd94iVlH208AfDCexfYoJkn4Il3KRYGiLN/Q1THgVC+bXkK04Jh
	lRHJSWBVULifGknRrgIQoW/IRJ/uB5Y16RI33ECcEFxuPfRK1S/aIModN3B8fSDbchkiPocy379
	kvVfVJb0Th2O3RWS0DndK5+50MFRbIUnBuwisgHr8rbR+TBT0A7JuemL+yxI+W2mOMwd339CjkX
	8p7jS14FWynK9fevyyyCmeWnI3pkcf5JkMVOixQ==
X-Received: by 2002:a05:690c:6b0a:b0:8b4:a39e:484a with SMTP id
 00721157ae682-8b659da7d5emr38854387b3.3.1796650490760; Mon, 07 Dec 2026
 05:34:50 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204154705.1411391-1-a.s.protopopov@gmail.com> <DNCHP7VXXVZU.31FXPPNYLFNJ1@gmail.com>
In-Reply-To: <DNCHP7VXXVZU.31FXPPNYLFNJ1@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 7 Dec 2026 14:34:39 +0100
X-Gm-Features: Aa3M54qNXV-4Xun_TUHp0_DZOyqZ2EJZp0PPQn0wnF2YCNfkS8B_333pLC8fVz8
Message-ID: <CAGn_itwvyOmj8oSw=4gijatA0viGWKNnZGOhsdzkyV5gyDJECg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] bpf: Refuse the vmlinux prototype for a
 module function
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:47=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 04, 2026 at 07:46 AM Anton Protopopov <a.s.protopopov@gmail.c=
om> wrote:
> > And one case which worked before is now refused: a caller which
> > passes the vmlinux ID while the module has its own FUNC of a
> > compatible prototype, e.g. one with other parameter names, which
> > dedup doesn't merge. libbpf with patch 3 picks the module's own ID.
> > Other loaders have to do the same. Such functions are rare. In a
>
> It's more than one case, I think.
> vmlinux has foo(a, b), the module has foo(a), the prog doesn't read 'b'.
> x86 trampoline does:
>
>         nr_regs =3D bpf_jit_place_args(&x86_arg_abi, m, pos_of_slot);
>
> It saves 2 regs, the module needs 1. Such prog works today.
> libbpf passes the vmlinux ID for "mod:foo" since commit 8f8a024272f3.
> These progs get -EINVAL until their libbpf is updated.
> What a prog gets with module BTF and the vmlinux ID:
>
>   FUNC of the module            today        series   diff below
>   ----------------------------  -----------  -------  ----------
>   other names of params         works        -EINVAL  works
>   fewer args, 'b' is not read   works        -EINVAL  works
>   other type of an arg          wrong type   -EINVAL  right type
>   more args                     not saved    -EINVAL  saved
>
> > A proper longer-term (to deploy) fix: both cases go away if
> > btf__dedup() stops merging the FUNCs of a module into the FUNCs of
> > vmlinux. A FUNC stands for a symbol of one object, so the two aren't
> > the same type even when they look equal.  Then the kernel can refuse
> > any vmlinux function ID with the BTF of a module. This needs a change
> > in btf__dedup() for split BTF and a pahole which picks it up. I'm
> > looking for comments on whether this follow-up is ok.
>
> The 2nd case doesn't go away. It grows to every name that is in both.
> test_shadow() has:
>
>         btf_id[1] =3D btf__find_by_name_kind(mod_btf, symbol_name, BTF_KI=
ND_FUNC);
>
> That's the vmlinux ID. With such pahole bpf_testmod has its own FUNC
> for bpf_fentry_shadow_test() and patch 1 refuses the load.
>
> The series finds the FUNC of the module already.
> Lets use it instead of failing.
> Old loaders get the right prototype, before and after the follow up.
> A FUNC that pahole dropped is still not covered.
> A glob that passes both IDs still gets -EINVAL. That needs patch 3.
>
> btf_own_func_id() replaces patches 1 and 2.
>
> diff --git a/include/linux/btf.h b/include/linux/btf.h
> index 6014282..510f587 100644
> --- a/include/linux/btf.h
> +++ b/include/linux/btf.h
> @@ -254,6 +254,7 @@ int btf_check_and_fixup_fields(const struct btf *btf,=
 struct btf_record *rec);
>  bool btf_type_is_void(const struct btf_type *t);
>  bool btf_type_is_arena_ptr(const struct btf *btf, const struct btf_type =
*t);
>  s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 ki=
nd);
> +u32 btf_own_func_id(const struct btf *btf, u32 id);
>  s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p);
>  struct btf *btf_get_module_btf(const struct module *module);
>  __u32 btf_relocate_id(const struct btf *btf, __u32 id);
> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 3597ba1..6312b7c 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -664,19 +664,13 @@ static s32 btf_find_by_name_kind_bsearch(const stru=
ct btf *btf, const char *name
>         return btf_nr_types(btf);
>  }
>
> -s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 ki=
nd)
> +/* Look up only the types of btf, not of its base */
> +static s32 btf_find_by_name_kind_own(const struct btf *btf, const char *=
name, u8 kind)
>  {
> -       const struct btf *base_btf =3D btf_base_btf(btf);
>         const struct btf_type *t;
>         const char *tname;
>         s32 id, total;
>
> -       if (base_btf) {
> -               id =3D btf_find_by_name_kind(base_btf, name, kind);
> -               if (id > 0)
> -                       return id;
> -       }
> -
>         total =3D btf_nr_types(btf);
>         if (btf->named_start_id > 0 && name[0]) {
>                 id =3D btf_find_by_name_kind_bsearch(btf, name);
> @@ -707,6 +701,42 @@ s32 btf_find_by_name_kind(const struct btf *btf, con=
st char *name, u8 kind)
>         return -ENOENT;
>  }
>
> +s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 ki=
nd)
> +{
> +       const struct btf *base_btf =3D btf_base_btf(btf);
> +       s32 id;
> +
> +       if (base_btf) {
> +               id =3D btf_find_by_name_kind(base_btf, name, kind);
> +               if (id > 0)
> +                       return id;
> +       }
> +
> +       return btf_find_by_name_kind_own(btf, name, kind);
> +}
> +
> +/*
> + * The address of an attach target is looked up by name in the module. T=
ake
> + * the FUNC of the module when it has one of that name. Otherwise the de=
dup
> + * merged it into the FUNC of vmlinux.
> + */
> +u32 btf_own_func_id(const struct btf *btf, u32 id)
> +{
> +       const struct btf_type *t;
> +       s32 own_id;
> +
> +       if (id >=3D btf->start_id)
> +               return id;
> +
> +       t =3D btf_type_by_id(btf, id);
> +       if (!btf_type_is_func(t))
> +               return id;
> +
> +       own_id =3D btf_find_by_name_kind_own(btf, btf_name_by_offset(btf,=
 t->name_off),
> +                                          BTF_KIND_FUNC);
> +       return own_id > 0 ? own_id : id;
> +}
> +
>  s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p)
>  {
>         struct btf *btf;
> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index b9cd3d5..2258861 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union b=
pf_attr *attr, bpfptr_t uattr
>                                         goto put_token;
>                                 }
>                         }
> +                       attach_btf_id =3D btf_own_func_id(attach_btf, att=
ach_btf_id);
>                 } else if (dst_prog->aux->is_entry &&
>                            dst_prog->aux->func_info[0].type_id !=3D attr-=
>attach_btf_id) {
>                         /* what an entry calls is a function of its owner=
 */
> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 2031c37..42963a1 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -3918,6 +3918,11 @@ int bpf_tracing_multi_attach(struct bpf_prog *prog=
, const union bpf_attr *attr,
>                 }
>         }
>
> +       for (int i =3D 0; i < cnt; i++) {
> +               ids[i] =3D btf_own_func_id(prog->aux->attach_btf, ids[i])=
;
> +               cond_resched();
> +       }
> +
>         err =3D check_dup_ids(ids, cookies, cnt, log);
>         if (err)
>                 goto error;

Thanks, this makes sense, I will reuse this in v3.

> pw-bot: cr

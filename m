Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783293;
	b=nNEehJHfJeg/fywXcXL5EiqrpqLk4NRHqCXLC0+Px8dK+rcxpZY1+Af+BoQihZZPtV0W
	 nkrpHEpn8EeVVlUECovy+gew1HWmoo4LZxvxHi7QU3NZA9CbL3TKWozHTAHZMjSu8PNMi
	 Yj1t68IHuKhEXxp0b1HIqKyLmp7AwGWgkgaiumvGzpL9+qWxtlmalKAQKmTqZIHZ8KPaX
	 Ihlni/agPZomkSilTXevSsVd+u9iyGs4+46hxNmEXHuBGyfwYJyLxLhefpMZD/ZnK4w4h
	 XEipC3eR5J1YoPJkG9UZTYdKVzmIM52vYSIOwUPOUpwjESGsbCQm5+lDInQ1oOGV/dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
	b=pUG+jO2HhBNxJxF4k7VPrDJKZWh2N3eQLkpeyenIPjLXzJomNkSrkYHqwynkrC3w0Eb4
	 NK48OaPSKxCmJJFGNqDZy3LzAGGrIfmUnJ37HmLcqAkGREeqmhgFpeYgDa0+0k8N6TWzh
	 k7dGRA50LqJQUYHYWwgq9LUHrg4cvnM1r1VW9EOcEfZjcz9UExF+gOhqWjAzy7zltcbp6
	 /rZQ/IZzHeHSAQc9PCGrfjGp89VwHpIuCj/AUIOWTfDarnV37azkgbJIZfZeVfEK30JiA
	 ZGk0eoUXNIzkVZefEK/PqnIVypFKv7/eR1USOOeaV68hXjEY6CrO4ysYTkzkN3je1Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thLtCKLy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D1D606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 16:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thLtCKLy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fc7740fcso2078377b3.2
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 08:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783292; cv=none;
        d=google.com; s=arc-20260327;
        b=aHiahYu47R9dY7TzQ1gBwUFaB0qLJ3ZNzDAmdwVbZc2M8KFnCA2hUJqQVAFKm66Ifo
         CPMYx2J0sXm9San4JmNezicsp6Qa7G+ffZ8Li5/voGfanO4lacInuGOK/z5VhYfFYWyf
         z3al1kerzj2Y0coPfcVtweko6t84jxYtZ9eZB3r2UVNkT31PVv1x+4Q3jzi7+PrnWjpJ
         GMK8nOZt2HxfzuWy321BnJaDq1b12JqC48J+cfSo0RqX801XMo/rGqA2tnTANHjrkEO/
         OspjYMKWjdGLSguyUxmzbYxFD3AgccTFbeKYjTrwCBW8K7kCkfiln8MHSnL3XnosGM6e
         pEqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        fh=q2Zfa+3ia0gzLx7kGn8kqbj0BQmejQv+Gp55mP4NTUs=;
        b=KLVXl5mlXm+f5XzUCnpnYM2+bFicsybs5nJAaUlXDHX1TzsuUy//0GzmOC1xpWCzXL
         lj8ach6xOykMLYO7/JuvZP3BVuvyZ1v47DcENz3bNFCi6n0jdps2F8P80eIwl2OPPEKZ
         Y0FX9EAarBB5cZxioeEb45LRlPcSC0lU9X9MkWlYAu4yDk2T0yjRMrww+ZKZ/DyvCS8h
         2FkbhomQ/EE0GiYNTryjNPhg9SWHRf3RyOq/7YLwrNXteDsorvJzGHwe1088eke60jqc
         HMz1q/FLiQbRyzow/kny5s8JK7YWAVD1IURlE4IQww8CB3WW/LSp/N9d80KZhB/Chj+o
         5ryg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783292; x=1798388092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=thLtCKLyhMV06t4Ftqk/5mNEP3Q3uHfPoU/sq5zNicY/vGqG63xkME4Hp9md4Gi1uV
         xf7d0WkW39thj4QIooRrvJCHj5Z5lEL1LjPHG9CA9os8ZDRR66dFsAj9FR158Vvf/ryj
         Lc2gDSfYrQ6y2FJumi7ELu1zXbCxjvGY+DWZRsyrzG3p8dUzK0XN6VHr+FrU6v0PbQa9
         nEpyik238CN3IYWjWuB0Wswj+Hm4uFkW5vQASOU2MylgnR/iK0Gh5Kcf9EFSrpD2NViG
         xqL14pkG5TNQHyWl4q1GqzgYuaat513ZfUEU950vjXa4NUYzWafxlsnSNhg539Vq75RU
         I5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783292; x=1798388092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=IDmx1NRYXUZGcYuyFYUNxTGz1eUKK9A8HGK5CPDqBZ0QismCyu1R6KZhC780f/L1C+
         BklUhnX40rZ1/OGK59KZwkMnaJyx67YyfqySyrAQKeR6HC2IjOL8FmRJnFmXyrBFnpd/
         opeLZYWDT3yy+5UiDuG/IZJnglfLFAhZpDtFydpL0Rbu4dPOSZ+FmFM1LFFl5oNvGTUb
         CALnU8kPlgG93psLRcZjQbdDasshIFDEDJz5uPgmklKQak/BBl/OClL78iqiiurksccf
         ZFtuIt8ZraKExDrIB68kh/qTF/o84JAkI0nisNi4P9xADHciW040EAFfA8ZZqXzetvn2
         ledg==
X-Gm-Message-State: AB4q+uFRIH3Cog587RuAMHOaihy8tH7bTBNmm8CNOB9oLz0MAVlP9eV4
	0H1vLwqDFaXIIxuW19lDfIvEOTPqzRyIXfhhSJbASk3gxjK1d4QGESfzEQ9fCamINg+Oh9J1j39
	379PrfDbwDc5LBy+QTDlCmvzBjBZUpTo=
X-Gm-Gg: AZFdTZdFfBkXK+HWXyxhL4mGxzj+fHhLbH82hK67g10EIxYk9Kr6PJTWUZ0TS4HU1gu
	2R4hY3jgbnANX+eM6m+cXCHNxsoq95+A/M2bhtewCRGrZN+ECdBkO7MHh5NJuAG3goL9ZioJDXg
	ucUPVmu3P8AGWBvNYdGtg6s9FmQlNCrxcZjmJp541eSADsA043W5r2RXOcWeMKZlveyFb0b4oLm
	+mby9FXuC83kKxeJ+Zwlonnalrn+ChZArSNVWFxu2KkT2tCMWBw0DloFaI3W9nI4JzPBbB8dMZj
	WDH8sJTFxQwtO4Vy/PSp6KOoFHarhIze24WTmHK2rip3S71/8gcPT8Hd3gq9VjA+kc7+4AWM7Tg
	t7vEvfE5Ln5rUJGE/t+H0A1gUm2F9xfsWG2BWOFSMVU8pG8TZAwK8CsxG12rOXMoJmsjGtws4n3
	xcEiXkOMAn7X854mc=
X-Received: by 2002:a05:690c:112:b0:8b7:f3ab:8ad4 with SMTP id
 00721157ae682-8b8e4e54b04mr16727977b3.51.1797783292004; Sun, 20 Dec 2026
 08:14:52 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219192910.1142731-5-bestswngs@gmail.com> <sashiko-outbox-279809@kernel.org>
In-Reply-To: <sashiko-outbox-279809@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sun, 20 Dec 2026 08:14:15 -0800
X-Gm-Features: Aa3M54rBiH5aFDqZqUG6VqlOomg50bCJ9jdll69ttIk_TMmURHgMsBAVDBQpM6Y
Message-ID: <CANgPUi1KomSMvJ35_hBAGBnasUYK+YBabb_rcqpoh_UemnmcbQ@mail.gmail.com>
Subject: Re: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: dead prog->aux->dst_prog check in bpf_lsm_func_proto()
> --
>
> commit 5edd86cc26feb1ba02a8f3afe3db582b6e7f7126
> Author: Weiming Shi <bestswngs@gmail.com>
>
> bpf, lsm: Reject sk_storage helpers on untrusted hooks
>
> This commit adds bpf_lsm_sk_clone_security to untrusted_lsm_hooks and
> rejects bpf_sk_storage_get() and bpf_sk_storage_delete() in
> bpf_lsm_func_proto() when prog->aux->dst_prog is set or the hook is
> untrusted.
>
> > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > index 1e2acb7581e70..c21b2280bd861 100644
> > --- a/kernel/bpf/bpf_lsm.c
> > +++ b/kernel/bpf/bpf_lsm.c
> > @@ -269,8 +269,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const=
 struct bpf_prog *prog)
> >               return &bpf_inode_storage_delete_proto;
> >  #ifdef CONFIG_NET
> >       case BPF_FUNC_sk_storage_get:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_get_proto;
> >       case BPF_FUNC_sk_storage_delete:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_delete_proto;
> >  #endif /* CONFIG_NET */
> >       case BPF_FUNC_spin_lock:
>
> [Severity: Low]
> Can prog->aux->dst_prog ever be non-NULL in bpf_lsm_func_proto()?
>
> bpf_prog_load_check_attach() rejects a non-NULL dst_prog unless the progr=
am
> type is BPF_PROG_TYPE_TRACING or BPF_PROG_TYPE_EXT, so an LSM program nev=
er
> has prog->aux->dst_prog set.
>
> For freplace (BPF_PROG_TYPE_EXT), check_attach_btf_id() calls
> bpf_check_attach_target() before switching env->ops to the target's verif=
ier
> ops, and bpf_check_attach_target() rejects extending BPF_PROG_TYPE_LSM
> programs with -EINVAL.
>
> Both prog->aux->dst_prog checks are dead code, and the commit message's
> mention of rejecting freplace extensions is inaccurate.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192910.11=
42731-5-bestswngs@gmail.com?part=3D1

Ok, will drop the dst_prog checks and update the commit message in v2.

Best,
Weiming Shi

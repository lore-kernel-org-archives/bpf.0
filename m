Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322942;
	b=ucgFfZFMTQr/76y6mW1l+gfyjgQczlqCkALWN/Tm6tkEjd0Fc7Pz8OvXIw/U2ks1i3PH
	 1RpYeRaR/WbXVJM6puOZG9+MTJEfNwmxOaFYqfMjnW6DJmDPbkYFoxkDrr6X8WNxNNyRc
	 Thnii09PtUoDRA6rpqYjwypYoGGMKHc1BxuoKDJGNHssHoE2FseqWjLBdJaDby1d8JL0J
	 cg0alrHDj+Gylh6Ltf/68fKyaZt+07/Cg346CuW74ftbywEcIpCFt61GTyN6Y/9OHDTAH
	 i2DghbIqXRJEKLT+4hR/Szxe5FW1aCcj87P2CpWTsV8N3FXuQjQQwF8Dbn5sGozp4GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
	b=CO+blYzA7rugiqU57Toa+s8+7TgCJmnsUAbIzd5QNCInvO8T1hi7tiFykQE3uXeRANYu
	 uqTnQ5c8DSYQbJJaH7U2JA2nFotjciS7mlVyzcCJW85hKsO4mzRq5FuhtcGXlJ/9/Pu35
	 y6Ppd4/AW0md8Dd6zvfCiZKgTcgUuVodEgZlBI7SgJuW2tGQKhQ4B+sIPS1SCeX7mlb7a
	 aen2qDVnNUeaDvfoFaZbBVuEpa32JEABk19dPKsGMkx6qNuORdO15lCaiXj8BEK2FBsXO
	 RNN/gW+kMHOyWzl954xRBdqEK/4e2wA7HnU6jb8D0psHG+Ycfzblugzp9b6yep9WyeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEE6606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 18:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDEE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so633945e9.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 10:35:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322940; cv=none;
        d=google.com; s=arc-20260327;
        b=lJE9UXdXv6i7Nzs6sUNESRcmhuZtHWh/LsQt7/NlREvaQ6SIbMJ5rkjwKhmXuSJryz
         cI5e7GLB8fBhr3nhqsme94G3ihSRiYdLPZNZbE7I0GYM8saxGm6OuYJlzPbZgz88e015
         Ajm+hDk/FbFGp0MIt68tKKJxgELLO2OwpyQsKlhWqOuGowD76iiBZX4C7BdnseXwzlOI
         U2d/BV262sXvflMpgV48Z9Sk0qhn+JwEVE3Tp8ScapNBTTlLxc8VznEhlgr7JFKKJK5v
         BE1vxNhKPboEcUuEhd9eeb8TIpCJRDbG3eG2ks5FtgsWBajWdrtCd62ymdbhulLBDoYO
         T43Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        fh=oSZ8jKB3kXb6smDOFIE1Jcp/Eh4OUZXxTEAo0lvn1AU=;
        b=f8K2/LpEGsxG/7nzh2n2NZXjp2F4/o/foLdj4npVP25auJpQT8LAYw0Iv8J/mfgN/j
         GRIPB6piW710DCA2SiyIEdJmK6qjDTRXRRADLV/qBkHPu/5/xbSa+aLe1hnq5QbadhRi
         6ONqNinr+19PEpsdw0addWqLBh4LyKgjyvL0X+TjzojcQf3+aur75s+zHcrFbmYNZnnN
         hgp+H1MxM0fzNklr08PALYAJNyYvmUsPgAe9YY1GguZVKtu0SHDjrguDIyK+Hjf7aF28
         cpawg4qcKz2ly9VmVbMj9mjWy7UqB8On0aZNlHoJimRBXy4XYpXUbDyi/lE27FNLT2pj
         7Q9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322940; x=1796927740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=JhYq47zeLzFG5qSJvh22TUeuTr40105pP2avaJPZpN6QKrn4qp5YWd7EpT+3HyaKGi
         hnhdEjWWcqS0Ko6b97QOjNtFJSQcZ6ENZnfABr4CgyvKmqcsjrBVwU+sOsbGY5XqnkHi
         48T9Um61yc5c05LLwRRDJ97X8h+F9NwimbKJfSGb6D6YHBNR3+KnBBZcw6v3YhL2h452
         Anzm7fx5tgFvmEsm1txxISBe53aT7g2d131NkymE/oFP9B1QwKujKOaOe34H27g9Rd/6
         MF2ZwfDTDBM9+Ov0VusFAgxZFfw0BpWGPpcI1Y5vMqpqGO3ItuXzgm00orlR8/7vRLpm
         tgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322940; x=1796927740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=TMuC6jAvf5AbPS2l/pyP02l5lm4kuH2cA/hOvJRe8eihOUxvzlaRyJu5jNxNtlLAvt
         i+tRggYXXMVCnIOlBPFj/RG6UVix6CSi1UToby6Jr9pnrdXA9CwrKPS144mi11+zOv+N
         RL8pxNfwd78hadOiiMssW9/4Gm6DCRtmSB68GTght216WY5Yi4qI/dMRVc8qSaIdFG/q
         sFApWnU2KcZjnoP5sQydn+CgsIbW/bB9MtU52QsnPuOU+thQraVjuFdNX7eujAAbD87G
         TXkfqB0SLC3h9SINo132Q2Bq54t5PZVysqG6MDa1pJHXZ1m3zn5FbYcZ0bzWgW3kf06S
         REYQ==
X-Forwarded-Encrypted: i=1; AL+hErFlVWNU8vbXgb280zxqi2OB9Ydxcj4qaqj8Y1A2CK7Il1XBJ7RveXcZdrFstBjzp5AYN60=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TPiGmdTKSl5kzFikdftF329/aH4YuQHucmUMs5lACp1X11WEu
	AedQCCGaN9mD0WEuuW/reBSDinmwV3Qt+PCe9l+kHFfjqvlB60X9k0noENbUaldbceY6NKqaE7S
	MPMagIa33VkKMDuyhvyMNuO3IORUPdEKqZnfs+ka4
X-Gm-Gg: AZFdTZeZXF2+9R7eXUXjNMioUFMpKRDov+1qP9bZmf6CYy/7Esus2lEa5PVABlvdKSa
	EjX5tP+PEvWVv4fuY0ZSbK2MzHe58wZ67uRB17FAFahz3EBimvmS4rlfVhvcfDRe1yW42q+bM6c
	DUiFWElBhRCVQs4bzoDChxbMibp8xm4YARJZ0p9eE2yebXm0WiqUsQ47+0HV1Fte8gf+TOV7b9p
	s9IDAeSNySvvTT5EW6akZpZUS7xGkplhseOZrU+A9n2b1BmGtOBElgwf8micfFL/HWexZa4lDMd
	9cPW1KLEnYoGRPQ1npWM3fpJlDkmZzTn7fm26QhTF1t833+F6fKcJPUXplYjBwOavqCPNrh1wR4
	4TnuXLQpc5mslgnmGsaorcu8LQ8LnA3rwOjNr
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr1003372725e9.13.1796322939830; Thu, 03 Dec 2026
 10:35:39 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
 <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
In-Reply-To: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:35:28 -0800
X-Gm-Features: Aa3M54prl7gy-5AUuWa8vZm52pDabTViuJpRd65mQsI_1RLV6_mTlUvk1bJ3aOQ
Message-ID: <CANgfPd_NkJDvbFj-3cjcj1xSoeO8wQuVkcs6GEtxXN9yt171SQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill()
 for proactive OOM prevention
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Michal Hocko <mhocko@suse.com>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> > It cannot directly terminate a specific task chosen by a proactive
> > userspace/BPF policy.
>
> It can with patches 2-4:
>
>   proactive prog            bpf_oom_ops handler
>   store pid in a map
>   bpf_out_of_memory(memcg)
>                             oc->bpf_declared is set
>                             bpf_task_from_pid(pid)
>                             bpf_oom_kill_process(oc, task, msg)
>                             return 1
> Drop this patch ?

Ah, your suggestion is to have a second bpf_oom_ops program, or second
hook point in the same program, which handles OOM selection by pulling
the first PID from a map.
Then the proactive logic populates the map and declares an OOM on the memcg=
.
Certainly that would work. It's a little less direct, but probably
more composable / BPF-y.
Good suggestion! I will drop this patch and include such an OOM
handler that is auto-loadable in the next version.

My main worry with that approach is that other BPF OOM handlers loaded
on the system might be invoked instead and terminate a different
process.
I'm not sure we have an easy mechanism to prevent that / ensure the
intended process is selected.
That would be up to the system administrator to prevent.

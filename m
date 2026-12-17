Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491189;
	b=wQZ2GjbTYpy+wD6otSf7I6i4Mblm10Ag3fUIrpj8RSzrKez1xM0wo2GJljUHuCmvPuKp
	 cR9P5TPwsM8SanrFefE+6xzvZ8VtjPlNRKHIZY5OiYYXy6M7+9bm4LAO3eL6WaiS3Xa6k
	 sNkjSsYjnWZxbjCApr2JDqzhrsQfyBaIgXdtT3TY05e4zbanmUd34MuaNOx4Oe0Ek7pZJ
	 rLKCCHm9MqsFa70eL37kYFRITZT12RAFB7B8+nPfexbhcqGjFz+1B+S8WtYaobnXqATsE
	 5NAOhVAqwSN2TZ9Y+wRbUixEByInmrIPL8kUewJSiFHgovYT2sV/BalhclyF7zPjC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/WxpPCTR/FyMMSk/CODWLF5gaA7YDGfa2OrOvwxUAA0=;
	b=EqK5g7eavKSSUzg9CMgJlvEpMLCGr8tFIh7XFyyysyerkxCkMx4KydvEEXvGd9jCrUaC
	 roWZdMzDpZIjzG+Si85xp8hQWofrcM46K/fRQ+xApLj5xad/nAQB12SNnaKKjV2kg626n
	 fy964fRW/8qYpcDIxtkmbAKZrwk+u1xCfEuk9/Ebsj/dUplfCVaUHLq0F4a3elJAzl9TV
	 GoblNR49fCu1pB9Hfm64F41XpZ+5m6zCt6lVzsu3GljUicpTJXrWwRNbxzjayyF5G0iJX
	 5mZS6aZzKsjHk6JWuNHsju+wPmdLeNRblnnPpGcHHTqHxf+mgZhxrY04n2hKMWqj6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1YruK6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE63606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1YruK6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4E91F00936;
	Thu, 17 Dec 2026 07:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491189;
	bh=/WxpPCTR/FyMMSk/CODWLF5gaA7YDGfa2OrOvwxUAA0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1YruK6YHFdgcYosCkpX9xoah8oJBvM1g3BrEpq2PJvFojp68RUK0TLTPcN/PKKuh
	 4+GV3bli8Oil1vIW41p3dPDHowFTclcg2mX0vdeQQvTNHLCH+wJWZrGVYIXV4aHzFO
	 Azw19+aaucs12QNmbivdO4qP2HhF4zaC96YGzQcqCscSYB6fx3u80LT3R7vrNvDWvD
	 f+rjRA/gzc/V6rFXGrE768dT/UPnhiCNJLh9GMEThzlO51PoN4dC65ZJ4FR1Xlqlhc
	 PiivJQW8IsZe3pYOl2TeBOnKWvq7u3ozDtQhw5CrXsMfS2MaeaLPqoUAPANwye13fn
	 C+2Hug4fErxlg==
Message-ID: <sashiko-outbox-274658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 1/6] memcg_ext: add cgroup-attached
 bpf_memcg_ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Yafang Shao" <laoar.shao@gmail.com>
In-Reply-To: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:06:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: bpf_memcg_ops_register() fails at boot when
  CONFIG_CGROUP_BPF is disabled
- [Low] mm: missing trailing newline in pr_warn() in
  bpf_memcontrol_init()
--

commit 45e5237b019a4d31add37455540c076205903590
Author: Shakeel Butt <shakeel.butt@linux.dev>

memcg_ext: add cgroup-attached bpf_memcg_ops

This commit adds an empty bpf_memcg_ops struct_ops type attached via a new
CGROUP_MEMCG_OPS cgroup BPF attach type and registers it during
bpf_memcontrol_init().  It also moves enum cgroup_bpf_attach_type outside
CONFIG_CGROUP_BPF and fixes the register_bpf_struct_ops() stub.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> index d8f579c285600..fd6dff150f017 100644
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +static int __init bpf_memcg_ops_register(void)
> +{
> +	/*
> +	 * register_bpf_struct_ops() is a no-op without struct_ops support, so
> +	 * this needs no guard of its own.
> +	 */
> +	return register_bpf_struct_ops(&bpf_memcg_ops_desc, bpf_memcg_ops);
> +}

[Severity: Medium]
Does bpf_memcg_ops_register() fail with -EINVAL at boot when
CONFIG_CGROUP_BPF is disabled?

mm/bpf_memcontrol.o is built whenever CONFIG_MEMCG and CONFIG_BPF_SYSCALL
are enabled, and register_bpf_struct_ops() is active whenever
CONFIG_BPF_JIT and CONFIG_BPF_SYSCALL are enabled, regardless of
CONFIG_CGROUP_BPF.

In bpf_memcontrol_init() -> bpf_memcg_ops_register() ->
btf_add_struct_ops(), cgroup_bpf_is_struct_ops_atype(CGROUP_MEMCG_OPS) hits
the !CONFIG_CGROUP_BPF stub that returns false, so btf_add_struct_ops()
returns -EINVAL and bpf_memcontrol_init() logs a warning and fails at boot.

Guarding the registration with IS_ENABLED(CONFIG_CGROUP_BPF) would avoid
this failure.

[ ... ]

> +	err =3D bpf_memcg_ops_register();
> +	if (err)
> +		pr_warn("error while registering bpf_memcg_ops: %d", err);

[Severity: Low]
This pr_warn() format string is missing a trailing newline, leaving the
printk record unterminated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D1

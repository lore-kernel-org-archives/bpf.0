Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687259;
	b=LSBo2AEtZYXlPkx+QhyUE1ZH+aX5EaF+HnyiJ1Fn6wAHNf9GvyuDGq2HJSFmtIHG87H0
	 2rcm0RYv13L+h9WiPTi0WljzyLU+GvAYcMYiep4t3RxVP7fuC95klruVuRxHKTTNkdGk8
	 aQ7BgN4a429VM6t5IHeKqUPq3g4CvW5M8Ur+ExVgG4ap0r94pYLOM8wFNl4VztqIJktLp
	 ev32fCUFSdG4yBjnbZSk2cCceNp66qx56fU6IEDxx+N3yZNSXshQprresi+zX2F3fsg5a
	 +AcxXDtwik4qy/vwB35sKQPineD34RsZdYGfyJnEnjO1J7OIHqTYkdzn5E6CkkMyOzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7kRdukxY4UE4fPtjz1IS0fI2bQMf9cI7WhCtwgVeyLg=;
	b=X4nrdcO58LFm1rQqgEw6Y/qLQBwxk30u296CBwyz/0vOrXdEXXFcB83yEePg6m9CdO59
	 5vEv7/+m2bhhVp4qtUy0WaXHr7iiN+xZxffUloRCaHH8I2bOCM8y9sfBFL1u1lsFP/m0T
	 JrIlP/J71PEz/KrZzIQeuWlnzEnT0qZsLW1KyhrDG8Esc1Z/4ENJTfOJYEpp3w1Ulf06B
	 nw/AX9MWPCw2wvmCSt+Y9gxbvU16hKoEi20YV1JQC3gEAI/BBrC+7PoOROSBPRtItdkFN
	 xaj/hHarKXZ0mYrJLxDh+dWzCxTiIf2/zC/ZT7EPLbTHqRMx53qrEWuevw1DfSEu7HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZL14d6ST;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD48606A32D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZL14d6ST
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2541685f8f.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:47:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687257; cv=none;
        d=google.com; s=arc-20260327;
        b=Qgl6VWSWmv+ijPxrntgLQ5eyZR0qLPr0zagie7Pj8AxkGX1mnWMx4yRDjDzymflE82
         3SgDfxritHYXFNlgvdlMVMZqepefZkUoP33fvJDQO6QVIcnf+G7tZCLxZhYFAfDGLty7
         4lgfwEpFJxDSmgjeJaubPbNUyxKnoeunLF7EG3p+Aq1/PcGNmH4CxDFILoGub9ctaFSx
         mBqJNNJmNUXGVUukcTpZABYLDTT2GHia0UGdZoTBGObJQHQrSN5e3zNM/1jwh7Z8YWpb
         1tO91MKMrdrPikohVCDu6idnK6977Cq6mMFljv9aU2Ec40+wA1UpG4/BeEoqLqgJAgfP
         dnUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7kRdukxY4UE4fPtjz1IS0fI2bQMf9cI7WhCtwgVeyLg=;
        fh=80ojVMXNOe4KpwRD5U1bfU+8yjOCbzBUhFePlpF4h1c=;
        b=MkPvBSuH3Con7sHNBjmEzXbB0AS/Jh0RJbSSrsEkjp3bBkqWiexBeYUlU8fb5epV//
         IYw6YZue7jogTzC6U9xBPBInlS6sk2qvq5UeOi/Swpp/6tI0YQBRsZupyuG0wf8Vpzzq
         3UG7EFuI1n6577vkE7qGqAUujDRiS7aNbsnqn087bnaltyqFheT831/Iz+jdaISaFpIw
         3pIx8J5b/6wZ3mdgOt5kzNez9/8H+kyz3Qm/7S1vAumMcmnrAUib/j1Ul9RXACEIWf83
         HIvODy5XzePAMuPMPAK9Jgm4KQqYuhYjvRGF+nMYH1l/8/om1Lw6z0TITstZAvi8G97+
         unfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687257; x=1797292057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kRdukxY4UE4fPtjz1IS0fI2bQMf9cI7WhCtwgVeyLg=;
        b=ZL14d6STIzO+NRSq5yZpZKdQkLpFEoHgDoCMcoZ+SOqMQSEhkPuOKG9vjeJGV0zAap
         tjO8ACJTIHCYusZCeDO3+1vvk1nfyJtDHuz/MjbFR1pkxg0yoT0i1zmlGs2mNVmRDmWz
         fu/OEdMqqTdC6TCyetGJhqP22HX8Q8K7QkC9jWvV0NsHZ42PXLoQBBLAJS2pLMqYKhiO
         mQID/9mBWxN8heymCnS91YXM95i+JCH1zv2N3cANn1AYVgNc4GdSQfLh3JRzwhl1YICG
         iwLIemXvJysiCMbhCfiJZCKu20SPXEAGSfdgR/0drCbhjF7joL/p39ZEMuOWMQSLl5+Z
         yxNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687257; x=1797292057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kRdukxY4UE4fPtjz1IS0fI2bQMf9cI7WhCtwgVeyLg=;
        b=a1lcFDx0yxuI0mCBYHkJoAUAFiGBtZgAVGasfB0QFrcUBFawOyNLQ9qIQZH+zK8gR3
         4rK+x1pChsyRnwzMOgzXr/XUGW5yI8moD+98COqm/IbljrpklTn3M0uP4mzvKEcjQfAM
         1I83egNaTY27/Gpb/BzmnyFozJj9kj+1PN5/Q3hk/1BC22NrKycsSLlXlHK9GCY7zofm
         +HXfNKlpHqwBEQo7Kv2u2rRirLyoZ4ZU/GbfhrCnegzDL+YKWcsx8Jy8HbztO3kimpXx
         Mq4kv6qOXGOVuIFk5c6SGYYTjmnIQUeFWlo7XfATaRvNK+p/1W5BvhmJB/w93QnTgh1U
         mL2Q==
X-Forwarded-Encrypted: i=1; AL+hErHtqlKH8KpJYgvO/aYv+B3C7A8DKuCueYjxi8XtFvQag2Usq8hKLSS3CnGTJDtYzHHV4aY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaRXljJGHtmKGj54iYMVg9hMIqN5LFgEmSV0DszzRBDuaUovNt
	W6yeXQhxoN5tniiUNLxvDQnuSc7E879ajv8w76+xvcLaEtOA7yxMO3wdiJceeACwsowPliBSVNa
	XjObDwRoKGBkOcTuFhbOAKKj0W97U7AY=
X-Gm-Gg: AZFdTZfEDWD9c02TPIjxyhtjyl9enmb/8pGKKWe9rATvHzk6Ah5UzdlD/THxovkniPO
	5xdZxuBUpvhgb5SIXsT34idMn8oNZODo74DpPbjQj2WrUlAEw8SM1PhLfvDsS+pfFYcKH/RT5g8
	KyTdEMcAVKQTBatmOByeBtBwFZt01tNLIgltsPRegC9ZWHJ6GEzSnE5gnt49g6GFe0UNanfqndo
	EQtEQ+ZLBz7ulCmDD8ySjknQQQO6ze+cMV3uXIxC+popTjsjpbYkJoflnuacO69vr+QdA51Ro6w
	tD7GIayBPOQVq0EJxZdxXOm72CQlJMlcUQlNJt87F+Rhbeh7UnOaxxu809Rzs8BWsIgLXuzL4M2
	7hAl1UcIi+IaMAzvlVXZtjGmHRurcqdO/8RNmdH0TA1s5x4+ILCVRM6CBcOPjs8oEloixQglbac
	jF8hRioEZoNh08lmnMb4rMR4NXY5U9+NWrgg==
X-Received: by 2002:a05:6000:4310:b0:4a7:790c:4a56 with SMTP id
 ffacd0b85a97d-4d1e909af5cmr25924270f8f.33.1796687256972; Mon, 07 Dec 2026
 15:47:36 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk> <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:47:24 -0800
X-Gm-Features: Aa3M54o0C846qEtDacJKtTMrOBaiD3K3vf5ekkNVMkibTqePAOtul17UNwRdjwg
Message-ID: <CAEf4BzbWe3=JUd2+ykuDuUHmMynGRPfegsWdMc4tH+oDS8J8bA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <t=
oke@toke.dk> wrote:
>
> When loading module BTF, libbpf will iterate through the available BTF
> IDs in the kernel and try to load them. This fails inside a user
> namespace because of missing permissions. The kernel now supports
> passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
> pass in a token if it exists.
>
> Passing in the token doesn't work on older kernels, so if we get an
> EINVAL back when trying to iterate, we treat this as a permission error
> and abort with a success return code, the same as on an EPERM return.
>
> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> ---
>  tools/lib/bpf/libbpf.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 3967572ed75c..b2cadb23dced 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -6017,6 +6017,9 @@ static bool is_btf_mod_allowed(const struct bpf_obj=
ect *obj, const char *name)
>
>  static int load_module_btfs(struct bpf_object *obj)
>  {
> +       DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,

use short LIBBPF_OPTS() macro please

> +                           .open_flags =3D obj->token_fd ? BPF_F_TOKEN_F=
D : 0,
> +                           .token_fd =3D obj->token_fd);
>         struct bpf_btf_info info;
>         struct module_btf *mod_btf;
>         struct btf *btf;
> @@ -6041,10 +6044,10 @@ static int load_module_btfs(struct bpf_object *ob=
j)
>                 return 0;
>
>         while (true) {
> -               err =3D bpf_btf_get_next_id(id, &id);
> +               err =3D bpf_btf_get_next_id_opts(id, &id, &opts);
>                 if (err && errno =3D=3D ENOENT)
>                         return 0;
> -               if (err && errno =3D=3D EPERM) {
> +               if (err && (errno =3D=3D EPERM || (errno =3D=3D EINVAL &&=
 opts.token_fd))) {

nit: obj->token_fd, why go through opts, but also let's make this a
separate `if (err && errno =3D=3D EINVAL && obj->token_fd)` check

and hm, it feels like we should unset token_fd if we get EINVAL
(kernel doesn't support token fd for GET_NEXT_ID) and retry again.
I.e., we should get -EPERM to exit early anyways.


>                         pr_debug("skipping module BTFs loading, missing p=
rivileges\n");
>                         return 0;
>                 }
> @@ -6054,10 +6057,14 @@ static int load_module_btfs(struct bpf_object *ob=
j)
>                         return err;
>                 }
>
> -               fd =3D bpf_btf_get_fd_by_id(id);
> +               fd =3D bpf_btf_get_fd_by_id_opts(id, &opts);
>                 if (fd < 0) {
>                         if (errno =3D=3D ENOENT)
>                                 continue; /* expected race: BTF was unloa=
ded */
> +                       if (errno =3D=3D EPERM) {
> +                               pr_debug("skipping module BTFs loading, m=
issing privileges\n");
> +                               return 0;
> +                       }
>                         err =3D -errno;
>                         pr_warn("failed to get BTF object #%u FD: %s\n", =
id, errstr(err));
>                         return err;
>
> --
> 2.56.1
>
>

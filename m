Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858488;
	b=i9nTnk/60+Soc/dfNt2z6k/xedLL9Xs0x33HgaxX6nr7v6v8w4JqhNRK9Y7foDRQ8gAh
	 UxZXou0f8EGFcjxmkcUMOx/ownDZtyIaSInc2fNX2fSUOeB3NSPZZsRkFxXmhHffH1IN+
	 OuWI4A0KerJrTh1jjxIB+eDO2c2bqWXYpVAzspsoxCsB1aQxtijtDysAZL3fEVeEBgWXL
	 eGAvyS4recgvpCxEB61Fv3ho7lxGWZY6HF7IFkk9yhv4dZItYCmCIi7nFYYdtepdeAlZN
	 p2uNh0x1upxbhLznaho9FOZKz4vM0bzVJb3YxU7pySeUTrnVRw9ow02aDTo1qXfV69w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Og99gmGZHWsuoNaFUe0dtFr2ivw6xyKux7iMsNb5xR0=;
	b=slOg4DkElWjEpDj0Y8dM5jADVIQ6Rf6Czm5VQHJipB1ZlU3/tQfPbfon7M0HAvygT+eq
	 n77TQjF5PceKRXWy8YWbq4S8ACNjGZoXQGve8XQ3zU2Dr+xJsPmASkHI/lllIwArDK8JU
	 lKpB+9u5lmaqacyA4dADBB8mtYcCpqbWndmu2cvsEedMBavhsoU4h05FYOIMOUb59p4U3
	 bkPp77LSGvZsm5YAvG0u0UwBfgQs+3m/LFwK7OEupzGoTcqh9Jo8B32zjAb94NupIDIih
	 TZ6ickqJXHfQbx4rZa3Ja8S4KQf76iIerxkTJqOEqlqeDRSLCNIiZxjtq/9hfdHpheA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkCTwQOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBE0606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkCTwQOU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso40574f8f.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:21:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858486; cv=none;
        d=google.com; s=arc-20260327;
        b=DuZUHMg+AQL9ilnI+GtBLTc0qkCUAIMk6RH/QHCm7jvzDZDW76aaG2zLjh8BbSlCpf
         G9e3xSHls90e4iBSjJFzfaz75MF2lOt7bIsJNQNdcZPuSs5GSRLmuF4NEyt0OG8dx5Nd
         aj7HP1PHg3gXugqW8uxMLYZMP63QIO2VmEMUbPwEYdRaBV1VLV00Oau09hAFWRAqoKrv
         m8BeXoGXmehj/K1amMKFDtpPINcE2GsyRoLGANCfvKvd/RBK+qb/9zfyo5D4xp3dzvoj
         IvWYHeVPgo5fJRMMwB7P+t4SXlr6kvUuMt6Zz6PoI7VzRFzCuxCyx3S2Zq1SKIqiAZok
         65Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Og99gmGZHWsuoNaFUe0dtFr2ivw6xyKux7iMsNb5xR0=;
        fh=gP4egAHmA6ehd0pk8VoCZYsScD8rHbIgFV2L+P+xfRg=;
        b=VH8y4YfS+UjhLXNdXsh+PrEFMAGsRC7Ue+FpJhOArB+Hafmb3CPS9IG4TC8l5C84xi
         /tQuiMkgT1xdHjxkTRYg7wM9oKdYaXUp71MhtRH1aI4e+Qb9NK9QsYj3HB1JVveIsiIC
         hGFSKkfkEZe0GJmTRo0ZjOdP85EqDtn5J52wLcJ6EvekYXefKCwxJksly3cm0mguHE3p
         yiZtvqQ7uPsXIxNfKZyhL67tmI/+hAZidCBYCDHKqh4boVHNOX/8qFA+KUPVkk2K3DaF
         Qr4cs6fqkxW8VPNvocLspS0Hyrc24VAuW8lPWFFToM7fFfh1XjLGV3YQrz2r8h3W1YbX
         iQ+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858486; x=1797463286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Og99gmGZHWsuoNaFUe0dtFr2ivw6xyKux7iMsNb5xR0=;
        b=PkCTwQOUcnEGlnBVInaUhmSKRuYxGTEps2fwZky5CYl+gHFjJ0iVaYap5vzagJKgYM
         JTMlRary3ta0zyE+FNEMq3RL8Ld4N/CGdhInwXeAAuNEyRuD4jsjb7xAspRka98r2Die
         Yw943Mnl2jQgIyVewXyc190VP04FKrPzdBfJdz49VW7xXEEMztLULop0WxWWbzCOTLnz
         eweR/XeTKsHywBNtkWewPCK79G/ctzv4BHaaAh9Z8FUSemXC0yyygjwEN8IidmwyLGUT
         elpn5i92eEZeCMFQjF82NaDiJK0e5ctsrYa0eVD13fkImVq+dv6TndIsK0UMqXdj7mLN
         wQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858486; x=1797463286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Og99gmGZHWsuoNaFUe0dtFr2ivw6xyKux7iMsNb5xR0=;
        b=QMfLeshbzGnObllDXxh7MU16eKW6aP0Kr1CysHbdil2MC2HVIT2UltWSoAjsFJQe8a
         VN4xamOTcy4cKSM/z/SjaAWsq1kPpgO+BuD9/WAwOR3u911KdfUk/NIt11QfS7Rd8uuU
         Ph0eyN+dbIAi+v+CLpHOLnGRhZad1tyrapQ9sTJIyA+Pv4M9JckMlglkYakILMBeCdR2
         13/PDApgBC5Pp4eqN8WYF2+BpRBkBgB49iu/a4UERUVhTbo7lioGXHNU/8AreM3YpVCt
         v79CpVfMXlRBs+9JttZdSxBZjPeqJQxklitMzLw48513WkSSBSuiJfNa6v3zUAeAEkST
         mGhw==
X-Forwarded-Encrypted: i=1; AL+hErHk96/y2RllhXBQeaQleJnZH2fK7BqoOP7Mob+izbyhCV/87NAIZ5OpOPC+g2N/dw6GByE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFKV7Eta0/5k148q8i5DckquTIvU+C601crReOmGJ+ktjNfxSq
	8gAZAQHdbU961o4KmqpaZ5LNo2d3aKJYj2P68Px00/nRpJJ+IqwYQVMxQI27mNZQo+kGG9zgrzv
	plT6xDbCbR4woDvU+7tnC4jeGeoU/HDXfHQ==
X-Gm-Gg: AZFdTZexLg3oCx3IdUd9GcQ9VWoXqVboASQ5lvELSPQdA4xELrABwchGYIkVqKUp70C
	pov0Xg1juecGa2GtoNlnzjdgYOhLb0aaZTxXQCRF7nb7aBZZ25vKHftoalrGljOWoI844bhnWyg
	U3PwcohzzBH+9zs8KL34q19/yoDlTp8yYr6DlkrGZCOtXJGcCMjPGM3uRm261EdcvBPZb/hrO/u
	xIzqaPyot9wJo8OccVrf+QZKOeY97lSr9FfhYpZfpd+pDZXhqPSUbqpcqLg3CuB89MhqhvW3kJt
	Y98wxpW6aM5Zok4OCATDy8+nWfMLuaF1C7yCMvBin40nyGoYQIJk1dPgW8U/uA6sQEBu/WP9L5y
	Tyk8jOhpxpA2NLKrsjT/ymToXoeezlvS2W+YHs935J2G4flJM+kbJe7e9pPp9TC9peIG2ZbVUHx
	TvHEcj6A5lRu/PShwE1w==
X-Received: by 2002:a5d:5d0c:0:b0:4b3:e5d7:215a with SMTP id
 ffacd0b85a97d-4e18af040aamr2452341f8f.24.1796858486286; Wed, 09 Dec 2026
 15:21:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk> <20261208-bpf-relax-get-next-id-v7-4-92919eb64f08@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-4-92919eb64f08@toke.dk>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:21:15 -0800
X-Gm-Features: Aa3M54o2woit9HwvkijcvucA-BHRrzvqIihS_dSgDfwZ4VThegWk212cUbtqR2E
Message-ID: <CAEf4BzbnWKoS4D5YLA3bJNbLp6VyUSA_Y6pRZ-cit4QiHA-WAg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v7 4/6] libbpf: Pass in token_fd when iterating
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

On Tue, Dec 8, 2026 at 10:05=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <t=
oke@toke.dk> wrote:
>
> When loading module BTF, libbpf will iterate through the available BTF
> IDs in the kernel and try to load them. This fails inside a user
> namespace because of missing permissions. The kernel now supports
> passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
> pass in a token if it exists.
>
> Passing in the token doesn't work on older kernels, but if we have a
> valid token fd we know we are running inside a user namespace, in which
> case access without the token will also be denied. So if we have a
> token, and we get an EINVAL back when trying to iterate, we just abort
> with a success return code, like we do on an EPERM return.
>
> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> ---
>  tools/lib/bpf/libbpf.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 761f57151c50..11768129e5db 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -6092,6 +6092,9 @@ static bool is_btf_mod_allowed(const struct bpf_obj=
ect *obj, const char *name)
>
>  static int load_module_btfs(struct bpf_object *obj)
>  {
> +       LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
> +                   .open_flags =3D obj->token_fd ? BPF_F_TOKEN_FD : 0,
> +                   .token_fd =3D obj->token_fd);
>         struct bpf_btf_info info;
>         struct module_btf *mod_btf;
>         struct btf *btf;
> @@ -6116,23 +6119,31 @@ static int load_module_btfs(struct bpf_object *ob=
j)
>                 return 0;
>
>         while (true) {
> -               err =3D bpf_btf_get_next_id(id, &id);
> +               err =3D bpf_get_next_id_opts(id, &id, BPF_BTF_GET_NEXT_ID=
, &opts);
>                 if (err && errno =3D=3D ENOENT)
>                         return 0;
>                 if (err && errno =3D=3D EPERM) {
>                         pr_debug("skipping module BTFs loading, missing p=
rivileges\n");
>                         return 0;
>                 }
> +               if (err && errno =3D=3D EINVAL && obj->token_fd) {
> +                       pr_debug("skipping module BTFs loading, kernel re=
jects the token\n");
> +                       return 0;
> +               }

it still feels unnecessarily subtle, because the logic is: "kernel is
too old to support token for GET_NEXT_ID, but we do have token, so we
are in userns, and thus if we tried without token we'd definitely
fail". Yes, it's correct, but mixing two feature detectors into one
decision.

whatever, not a big deal, I'll apply as is


>                 if (err) {
>                         err =3D -errno;
>                         pr_warn("failed to iterate BTF objects: %s\n", er=
rstr(err));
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

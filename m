Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742780;
	b=luPSAmg9a0Oq4ZHESu/yzxjFqDtJ0RL7lYYfEj+Rvddr00pDBvfeD8eF4reoa6A5DkvY
	 Nu6b+iChqdJYUVCIonT/X2rIH/DXjcDCKcSvwra2xpuuBY8Z29hmZo5YkdZbhOWjWSjAX
	 ML7pauatWyAluY6GtqU/KEB/h+HCiinT9w4jWuVOA/hKi2gCO09H3HY3e50M3pkr1fKBo
	 n+PXYWzYmOepUVM/g088PIuhmHIRBjvDx/E/kJw9PCe3nimlPTVZKbxUaReKsU8+BZPOn
	 LCYyRFDjjxQgMBA/ZN2Nv5pGMOQSNV0ptcVNUScy6ZTmnDzQOHPUi3/iM2Ksrxf5xXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DevD/+XUwOm6mifIzpXb7M9mNBwe8dDEbVQseLk/nWw=;
	b=lFUJqcj8ofyMR8vwz6f0zrS98jaknqQBD4iz9erxCHnaMLY6j4oDwrg/TIczZCoTT18Q
	 afFUr6JqWq3Diy69ftyoesrFJIHxhen1gByVtyl7lUSPH676MagdYO1x0IK00zXpOleuK
	 +u0E5vTlj3BAMb1kcKDC8uTX/1WcDIw0nzq2hVHd9LT0l1Sn7eRLNCSHK1sup0XwB9hj8
	 vTI5FXV7cuDVs5ntOcEe2psMoi78dTLwlfxMqmbPW97OJgoiOVwXNjQv7VJ+NucDUCA/H
	 Iiy2T0wu1eMoONtklA76EmuXJHoZkyukR86XyQZ7DTWjpcxqqFl5IJm9k3sgdBG+kgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw3rvuKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFF6606A686;
	Tue,  8 Dec 2026 15:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw3rvuKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DFA1F0092B;
	Tue,  8 Dec 2026 15:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742779;
	bh=DevD/+XUwOm6mifIzpXb7M9mNBwe8dDEbVQseLk/nWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gw3rvuKY5zmNS9PBLIsb2TfQDFyoGAXU5qc/1JrZYOVaNoI1Rnebwon2SGbN7eDqY
	 bUV4y3TAY2vnBn9FbEhD5v/7Sg8fBuQPw9EhqaBXVYKeyxIw34GdgUPx5/eHqCQZKN
	 69eDJBPwQ7K1abF7JdPld7sSO/wzOBRfSoIqn9vbopjF5huxabHE0dZ7rPxEdR+dg4
	 hhwDEbFgLPLs0y2BtipyVVVikWjKEHAUSj8SI0PJNkeALZV3qW/UtP8V+S+vNg12N4
	 lwwmJICkF/ZMGc2+dbpaVjLLnwyirwK5rKoj+uv1/+hk2mekotXDZg/YVTWkL80PRj
	 cUXjyp4qzxqZA==
Message-ID: <sashiko-outbox-256852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 11/30] security: Add namespace_use hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-12-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-12-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:12:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] security: namespace_use omits proc_parse_pidns_param() and
  userns_set_idmap()
- [Low] security: commit message omits move_mount_mntns() hook call
--

commit 89dbd7d7f29e35958236d801da869002cee0a199
Author: Jarkko Sakkinen <jarkko@kernel.org>

> security: Add namespace_use hook
>
> namespace_install is called only from setns() and receives the nsset
> being configured, so policies cannot use it to mediate other ways of
> using an existing namespace that do not go through setns().
>
> Add a namespace_use hook that takes only the namespace, call it from
> security_namespace_install() before namespace_install, and mark it
> sleepable for BPF LSM programs.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message mention the new security_namespace_use() call
in move_mount_mntns()?  The diff adds this check in fs/namespace.c when
target_mnt_ns !=3D current->nsproxy->mnt_ns, introducing a new denial
point and a same-namespace exemption that are omitted from the log.

[ ... ]

> diff --git a/security/security.c b/security/security.c
> index c93c94103d2e5..edef3bb3b9399 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -3431,6 +3431,20 @@ void security_namespace_free(struct ns_common *ns)
>  	ns->ns_security =3D NULL;
>  }
> =20
> +/**
> + * security_namespace_use() - Check permission to use an existing namesp=
ace
> + * @ns: the namespace being used
> + *
> + * Check permission before allowing an existing namespace to be used, su=
ch as
> + * by installing it via setns(2).
> + *
> + * Return: Returns 0 if permission is granted, otherwise < 0 error code.
> + */
> +int security_namespace_use(struct ns_common *ns)
> +{
> +	return call_int_hook(namespace_use, ns);
> +}

[Severity: Medium]
Should security_namespace_use() also be called in
proc_parse_pidns_param() and userns_set_idmap()?

In fs/proc/root.c, proc_parse_pidns_param() handles pidns=3D as shorthand
for pidns_install(), binding ctx->pid_ns and fc->user_ns to a foreign
PID namespace and its user namespace.  A caller blocked from setns() by
a namespace_use policy can still mount procfs for that foreign pidns.

In kernel/user_namespace.c, userns_set_idmap() handles NS_SET_IDMAP on
a userns nsfs fd.  When current_user_ns() =3D=3D ns->parent, a caller can
mutate that foreign child user namespace's ID mappings and setgroups
policy without triggering security_namespace_use(&ns->ns).

Both paths run in sleepable process context, so adding
security_namespace_use() checks when the target namespace differs from
the caller's current namespace would close these policy bypasses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D11

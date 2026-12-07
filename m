Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629457;
	b=Cnw7OfSwW39yIDbXG18n6SA4zQh4dwhYvWweCwy66IPaFRjtwldVVQE6B7oG7mQm+PLi
	 LYFoWDZZ/DHbxrhEDrKr1nQ+on1GhGpwUf18BDLxzhoAmF2ZvdftddpleAx6V2I0yDJcr
	 ffogBLNGs2VTGH/rPEiQK9+tZ7b/BX2Uf8TrT9P6LKq7hRVbFjPOoIzfVmFCy9fyDjOt2
	 U2uEMZuE9GV/9oaQfTUNwyJn/b3sHiLeRfL+X6tApuI4hKF/E/vc4EgV5U129XB1CZ1Tj
	 OgQOf0Ugt7QWtmz6r5nkW6n+Zr+LhhKcaLet9OAunJnj4Zrx2vvWa60uCMrIbo7QZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JYbesI1ovp7i3zgi2VE7iwjUViwALtUpbYmRSX4gObY=;
	b=uSHw+360sC2xZhc1lbBOlrEKRuF7zAb5CBX6AIyH59Hku9z9cjPJETSQhFFbiNxQhhra
	 pRwOljFXm1I3FB0FQb1amOU0ScA8OAmMtxLBzXi9u4TyxzK7oD7r1YFwUQpu7o1EExmHR
	 3g/2gWxIuc3gIdlTnSxRR1u40hS3weuy0DSWU00TXW+f3sl4Nwn8Ft61i2Y4lf5G/j4J1
	 nyqlb+GeAEeKX9Robx6uEhuHSPYiFgD3LRu9IfiN0LczGdeZ8T3N7nzXRdeJwHHFnyHQY
	 UwZ1JuaAlDpbw5AQqA2a7DvC/ankGytjwqw+waOxD2Kw6BIRYwvgzjTGn2jutdsn9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwFkbICQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB83606A330;
	Mon,  7 Dec 2026 07:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwFkbICQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C901F00A12;
	Mon,  7 Dec 2026 07:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629457;
	bh=JYbesI1ovp7i3zgi2VE7iwjUViwALtUpbYmRSX4gObY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MwFkbICQdYnmTW5qzd836G8yKE5j+y5t0vPQvdN8nj0OAZdeF7PD2lEoyObOiQlRN
	 fFlwjMNYZLu5LUb6fXuqniVAnUHQf0JOPP/U0toSugAq48x+mlKBhejmxahGV1FP9b
	 KtyV5V5bStnEJh1q7ZCqlzMrHq895/Dw6SivOxcK5wNRSNsOF1byziKxoG3PKEpkXA
	 WPiJr+th7b53dJiRdjsj4Lv9d51Ovtxn7DF4204Sw30uCthVo6RZpXFMLN/XANjWmv
	 EWVSGVA1KK8TWqWggSv4GokVDl8B5p22jRk2otXJBxR796y72XVTvPaq6Fy2zVj2Zm
	 IWACNKLmSFb1w==
Message-ID: <sashiko-outbox-253502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 11/29] security: Add namespace_use hook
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
In-Reply-To: <20261207044042.3902629-12-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-12-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:44:14 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] security: move_mount_mntns() bypasses new
  security_namespace_use() hook
--

commit 5d1cea08fcc17ad2afc9b1bfa3308e8e5a8f4bf1
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Add namespace_use hook

This commit introduces the namespace_use LSM hook taking only struct
ns_common, calls it from security_namespace_install(), and marks it
sleepable for BPF LSM programs.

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
Should move_mount_mntns() also call security_namespace_use()?

In fs/namespace.c, move_mount_mntns() checks CAP_SYS_ADMIN in
target_mnt_ns->user_ns, then resolves paths under the foreign mount namespa=
ce
and calls vfs_move_mount() without invoking security_namespace_use(ns).

security_move_mount() does not cover this: it runs only after path lookup in
target_mnt_ns, does not trigger bpf_lsm_namespace_use, and Landlock's
hook_move_mount() returns 0 when no filesystem access rights are handled.

As a result, a process restricted by a BPF LSM namespace_use policy or a
Landlock ruleset denying CLONE_NEWNS can still mutate a foreign mount
namespace via move_mount(MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE).

Calling security_namespace_use(ns) in move_mount_mntns() after the
CAP_SYS_ADMIN check would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D11

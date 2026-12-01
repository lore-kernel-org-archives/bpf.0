Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096184;
	b=Os5fJ3gaOyVeQDtYCZEGjhpbMt2gRKLOqvdZVmqvLnArmuFZyN2J/h/LGnR1HxxaSW/l
	 w4lFkAUsuyxoewF8VWh4kzIqC5ECGyPOCFhHtOFi+6BVGLtaYwFntP7JtlR3jJ9sdeuRD
	 uG3/ozp4GlrGeF+YFHt44EsTKM9pw1vDaOXc7hiRzPwI9o6l2kcnOMhOe6wqSEvSQ2Or9
	 KPhSz8DkAwUYwM/gUF7eyra1fE8YygoJ1Eos/hNvMlHtKgC39/1c4AZnXdO4mzWEwn3JX
	 7CcTON1JstmKFJasJOuUuliTUPiFUD/KCWOCMGjoIulHsarYuIe9gYu6BiKC0KA7Icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dw2/gT4ak5f0grXDZ+Ig9gpBvMsLSJZaUnOosThdD6A=;
	b=h5kFqfOC78Pj/SfeCSYklnsQMQsjOxtgPBsjoQ1bTSuWXwvaZV1WyKIegFvKCBeAuTkU
	 LrDEQGJIVPqE1P5p25NLmjHmwFlnup1cURqqTlY5Pt1JPEwC4tbATX7jUVWUfVnoFA6u2
	 hITTDZ8JFCwklAXECFWXnP+HnEuRDtmZEkwCFxw5E/moGCemywDrHgQjBb7EuXp1J17B2
	 afTq6Tf2rFmVV2QoPnpQDtkDJ/LcaV6K5D/zCjRmv9cZ2dmY5aX8MV8O0gZC/n4S8psMe
	 5rVV8znMDGXP4JW6ZXdz4MF/JForgDIwQagRzRdLErs3rix1ZTFJWrr3wMxHlry1hpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQChpq53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48803606A320;
	Tue,  1 Dec 2026 03:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQChpq53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C3B1F000C1;
	Tue,  1 Dec 2026 03:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096183;
	bh=dw2/gT4ak5f0grXDZ+Ig9gpBvMsLSJZaUnOosThdD6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nQChpq53/lswvGdF9ReKJhnpVvDjL/yphOgB0ohTSDo0ZqhWeAK29BA7qlQx5sqzw
	 rg5sHho2pqbmgQ0cqcgL9nGBTVgLy5rwGVmP+Sjp8YtoaMuMGy0K77Y4xMnjF9jyGA
	 Eea4xY4kwrzFiGpz5WPfRAlj9KE3k9PUj2A89/k+2Hwuf+kaiu7X9vlOG4dTinnZtN
	 /eC9Um+2OT7wQ2YoWcW9uciDJKoHNLt6ZGmMzd5x59qQnPp9Nzi0g5kGugV2WtZfZr
	 uRBWOaLegSomWWCaa7zTAK26FsLyp62qwwIJ2mjuQ1pX0a5zjktQYxMH3m5PN8TTRu
	 qU1MTsnZn1OKg==
Message-ID: <sashiko-outbox-242449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v9 06/29] mount: Support MOVE_MOUNT_T_MNTNS in
 move_mount()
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
In-Reply-To: <20261201031002.593830-7-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-7-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:36:20 +0000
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
- [High] fs: wrong cross-userns mount locking in attach_recursive_mnt()
  propagation
--

commit 01b19cb52ebce04625295530b64ccf410f04c2f8
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

This commit adds the MOVE_MOUNT_T_MNTNS flag to move_mount() to attach
detached anonymous mount trees into a target mount namespace specified by
an nsfs file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 1bb9f90a65239..8eea00d1dbdbf 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -2632,13 +2647,15 @@ enum mnt_tree_flags_t {
>   *         Otherwise a negative error code is returned.
>   */
>  static int attach_recursive_mnt(struct mount *source_mnt,
> -				const struct pinned_mountpoint *dest)
> +				const struct pinned_mountpoint *dest,
> +				struct user_namespace *src_user_ns)
>  {
>  	struct mount *dest_mnt =3D dest->parent;
>  	struct mountpoint *dest_mp =3D dest->mp;
>  	HLIST_HEAD(tree_list);
>  	struct mnt_namespace *ns =3D dest_mnt->mnt_ns;
>  	struct user_namespace *user_ns =3D ns->user_ns;
> +	bool cross_src =3D src_user_ns && !in_userns(ns->user_ns, src_user_ns);
>  	struct pinned_mountpoint root =3D {};
>  	struct mountpoint *shorter =3D NULL;
>  	struct mount *child, *p;
> @@ -2688,7 +2705,8 @@ static int attach_recursive_mnt(struct mount *sourc=
e_mnt,
>  		err =3D invent_group_ids(source_mnt, true);
>  		if (err)
>  			goto out;
> -		err =3D propagate_mnt(dest_mnt, dest_mp, source_mnt, &tree_list);
> +		err =3D propagate_mnt(dest_mnt, dest_mp, source_mnt, &tree_list,
> +				    cross_src);
>  	}
>  	lock_mount_hash();
>  	if (err)
> @@ -2725,11 +2743,22 @@ static int attach_recursive_mnt(struct mount *sou=
rce_mnt,
>  	hlist_add_head(&source_mnt->mnt_hash, &tree_list);
> =20
>  	hlist_for_each_entry_safe(child, n, &tree_list, mnt_hash) {
> +		struct user_namespace *child_user_ns =3D
> +			child->mnt_parent->mnt_ns->user_ns;
> +		bool cross_child_src =3D cross_src &&
> +				       !in_userns(child_user_ns, src_user_ns);
>  		struct mount *q;
> +
>  		hlist_del_init(&child->mnt_hash);
> -		/* Notice when we are propagating across user namespaces */
> -		if (child->mnt_parent->mnt_ns->user_ns !=3D user_ns)
> +		/*
> +		 * Notice when we are propagating or attaching a foreign
> +		 * source tree across user namespaces.
> +		 */
> +		if (child_user_ns !=3D user_ns || cross_child_src) {
>  			lock_mnt_tree(child);
> +			if (cross_child_src && list_empty(&child->mnt_expire))
> +				child->mnt.mnt_flags |=3D MNT_LOCKED;
> +		}
>  		q =3D __lookup_mnt(&child->mnt_parent->mnt,
>  				 child->mnt_mountpoint);
>  		commit_tree(child);

[Severity: High]
Does gating cross_child_src and propagate_mnt()'s lock_source on cross_src
mishandle shared mount propagation across different user namespaces?

cross_src only compares src_user_ns against the primary destination
ns->user_ns.  When in_userns(ns->user_ns, src_user_ns) is true (so
cross_src is false), but dest_mnt propagates to a slave or peer mount in a
less-privileged user namespace where !in_userns(child_user_ns, src_user_ns)
holds, propagate_mnt() runs without CL_LOCK_SOURCE and copy_tree()
silently drops unlocked unbindable or nsfs submounts instead of returning
-EPERM, exposing the underlying covered directories.  In the tree_list
loop, cross_child_src also stays false, leaving child without MNT_LOCKED
even when child_user_ns =3D=3D user_ns does not hold or when lock_mnt_tree()
only locks submounts below child.

Conversely, when cross_src is true, propagate_mnt() passes CL_LOCK_SOURCE
to copy_tree() for every secondary mount n regardless of
n->mnt_ns->user_ns (and chains copy =3D this with MNT_LOCKED already set on
submounts), rejecting unbindable/nsfs submounts with -EPERM and locking
submounts even in peer namespaces that are privileged over src_user_ns.

Checking !in_userns(n->mnt_ns->user_ns, src_user_ns) per secondary target
in propagate_mnt() (without mutating the source tree used for subsequent
peers) and dropping cross_src from the cross_child_src condition would
evaluate each target namespace against src_user_ns directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201031002.5938=
30-1-jarkko@kernel.org?part=3D6

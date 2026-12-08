Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742857;
	b=h+GrwHxpMk4BPEhJ1SDDWfkAmQ/v1d/qqZ2Q/xmoTCTMf0Qpv3+H5aMcepZhgWFmiS1A
	 bh1YZmfz8wHlOQQo/dMHjtSLpUlrE0jXqRNH3iglAGPoP0xV0EPdmx2qei+ukdWV4uhgR
	 4nNZB+nvLUT0y68DMbU8JwZlxuEl5+Q4C3nhcP8bMEe1LQgR8uHcACFDWHhGvRBGQLUKp
	 7SQu+5UAR+GmcHz6LpBBoZoQkISucljmSwqqc4fuu9uK8MfaENPYKzvJCkDNnSwU2EAmv
	 zxYTyYOKwCwBADHlia8FbroHumDtTqHunIm1E3WGk2cUyHtBak/yJqM83a4mE3Y/vyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yT5AcKbZO96MV/UVi/F5JVdTMaymv/VgWVPBSvxld/c=;
	b=LwPtT/vs40eO4hNmefdMA4ZMTYvZpA/ICdbboyYTqFhsps+ptGV9G/Cz5VKBd+QK6R8x
	 ULcD1XF5KbL7gITG8p0Y07rehBh/UdLQLJaKtWl+L0TBhUsWpLJdAVqJPBE/cx4YF9be4
	 vkC7M2GL5I+HQhH2aN1k7SY+kOsdG9BCsnBsM2CrIY3Guq71GEKPSm3+PXIY8FEyIPzPH
	 kjvTdjhWNf6eNcoas2gMVjfIX8NodgetxHXAHld3KppXhJYRsgTL+y6r5NpOM2xqsE92W
	 ECvi1pQJsZ2B/PpvM5829G/nDnHQnT+aaikced/BMv57BLYbk6FrtnzmaM9V4r5gxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avJKELbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA06606A336;
	Tue,  8 Dec 2026 15:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avJKELbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290B71F0092B;
	Tue,  8 Dec 2026 15:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742857;
	bh=yT5AcKbZO96MV/UVi/F5JVdTMaymv/VgWVPBSvxld/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avJKELbeL0JSGuibouGEO90RhB3kvxnoIJS2ui6q5lZrJ/ZpkmpcxurI9RTO1DMbC
	 ErKpWi2QGoVC4QeBtJ/w5wmeCk8nYw9Gt5yYc/FHYFZrCnH3tM957wB0Ussw8GA+g2
	 sTIZHNve7o/oow4CYx7GzMa8w+wemj9kGEnbOrhy8CoisPvCeIrmsrOUU0AVMQ7sk/
	 hkWr91/ScaITivjlN4BdJSCM7JOZF97qQkYA0A1myiaX/Q2gZrp1vKwGIYAT+cWyxt
	 rggHHP1ZMf417BlbmVOX4sAOUqjClI4dbJ9WfOsaloiEZ4PpSG0Lsh5jzAsEx8g9Ib
	 P4zIMYdEX+sLw==
Message-ID: <sashiko-outbox-256858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 05/30] mount: Support MOVE_MOUNT_T_MNTNS in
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
In-Reply-To: <20261208144501.1176622-6-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-6-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:14:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs: attach_recursive_mnt() leaves propagated cross-userns
  copies unlocked
--

commit b3ed05cffd720eccf9d2dd99516370a34ef8c563
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

This commit adds the MOVE_MOUNT_T_MNTNS flag to move_mount() so detached
anonymous mount trees can be attached into a target mount namespace via its
nsfs file descriptor, locking moved mount trees in attach_recursive_mnt()
when crossing user namespace boundaries.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 394feef98260f..e2f5bfa8a7fc1 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -2756,11 +2773,23 @@ static int attach_recursive_mnt(struct mount *sou=
rce_mnt,
>  	hlist_add_head(&source_mnt->mnt_hash, &tree_list);
> =20
>  	hlist_for_each_entry_safe(child, n, &tree_list, mnt_hash) {
> +		struct user_namespace *child_user_ns =3D
> +			child->mnt_parent->mnt_ns->user_ns;
> +		bool cross_child_src =3D src_user_ns &&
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
> +			if (child =3D=3D source_mnt && cross_child_src &&
> +			    list_empty(&child->mnt_expire))
> +				child->mnt.mnt_flags |=3D MNT_LOCKED;
> +		}
>  		q =3D __lookup_mnt(&child->mnt_parent->mnt,
>  				 child->mnt_mountpoint);
>  		commit_tree(child);

[Severity: High]
Does restricting MNT_LOCKED to child =3D=3D source_mnt leave propagated cop=
ies
unlocked at their root when crossing user namespaces?

lock_mnt_tree() skips MNT_LOCKED on the root of the passed subtree
(p !=3D mnt).  When a privileged manager attaches a foreign mount tree with
MOVE_MOUNT_T_MNTNS onto a shared mount that has a peer in an unprivileged
user namespace, the propagated peer copy is committed without MNT_LOCKED.

An unprivileged container admin can then unmount that peer copy, which runs
umount_tree() -> propagate_mount_unlock() to clear MNT_LOCKED on source_mnt
and unmount source_mnt via propagate_umount().  With MOVE_MOUNT_BENEATH,
this also invalidates unlocking q and lets the container uncover what q hid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D5

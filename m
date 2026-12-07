Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626472;
	b=FdqpqQBHkcQKpLnPo60SYWQHsnRsp/gvP+2eUjVWpQV9bFtmq+vcMv/1v3ytMb+RkRYi
	 mzFHo7uKW5K+nSzRWVsVmvZWYJu1rETgkrPy2sthKJ08xK2+UBuDxWMEoBE228RQ9ojPe
	 e2v30xCb80551MwYA7R2owBSj8K2/zt36ZJTUKUtAbViFUYpnAQ/g6Uo9XcKOcudHqxnO
	 +yIf2w7DxLr/uOUnqPS7qm6aqZKfLxQPBBvBfuptj/TB7VnSJHoq1DM2xv55NnuJuM/9b
	 G+aVHwx3mT/B9EVtoVx4PCjdRnLx5BlHB2Xfr4eHJAiITNyaxlJGvvW5z8/tPzlrPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ogPuCVqa+yP5LNqSC5JOTP4/RhZsJDtM72wNpjkmZMc=;
	b=CnwL/22TaOgK3htRe7vBD1hCJz/esIddsrkb59P12AMmfu0jWEWjUQd1m1k2bHGL2U3e
	 Amgr/jhr+k7ASMvFh1v6g3XVuOZEXtDAeH9kD4PBA+kPq105khKkx3l6FeOs/YLSZqpSv
	 srrxNh5N44vDyQDTgycZGklPadmHuEWcWbTjEIBupjOg7nGEzwyq2+/4INY8P3G+2UeXn
	 65IvncjqXdvVe4ixyuBjbz2Q87DzBDuudK3FTo37MzDVLkO6SLCOySFUd7aUj/GDECHz6
	 Qo00FrfWufg7rAezAmToHcHTO98+LaASimYCtIB/T9qjOrRR4d8Dp5SkAlLsqezwkXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwP483g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A69E606A31D;
	Mon,  7 Dec 2026 06:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwP483g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3CD1F0093B;
	Mon,  7 Dec 2026 06:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626471;
	bh=ogPuCVqa+yP5LNqSC5JOTP4/RhZsJDtM72wNpjkmZMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eWwP483ged101G/SCg4MFkIkh1ctV9Ksi1Iy0zyWzTQ51ey7L6+Dm4yozBB/XSASg
	 1nDAR0qPVp5NQK4IvrrPbzohZGbtQM/ppF5oJ0pQ6Nk+Jri5uVb+0OQ4133dEFGvki
	 Gygv8tHNr9uM5XsTYkBDBPqJODsQ7E9Qm1+au7BkybFnbjWyfFG2d08Np13pRFUIoc
	 xAhMI04VrcyFCr35PCxZ5d7ew/nYU9AxIJWbU7CWh29YpKkrFaAbAKmzHIhNdlO63r
	 aVA7Wjrqy9RGsBF9l8zda15xTBrd8Yqzfa5H60bG2oBKs924a67gaiExX1lG5VBOBt
	 BudgVdFlnAozA==
Message-ID: <sashiko-outbox-253427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 07/29] mount: Support MOVE_MOUNT_CLONE with
 MOVE_MOUNT_T_MNTNS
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
In-Reply-To: <20261207044042.3902629-8-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-8-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:54:29 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs/namespace: late d_is_symlink() check after cloning in
  do_move_mount()
- [Medium] fs/namespace: speculative O(M) clone before rejections in
  do_move_mount()
- [Low] fs/namespace: undocumented self-mntns rejection for
  MOVE_MOUNT_CLONE
--

commit 4ea154720072a1cd76b75a75bd697259ac77ed4c
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds MOVE_MOUNT_CLONE for use with MOVE_MOUNT_T_MNTNS so
move_mount() can recursively clone a path from the caller's mount
namespace directly into a target mount namespace file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index ffc0f1cecfe72..352579cc16ff6 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -3846,6 +3844,38 @@ static int do_move_mount(const struct path *old_pa=
th,
>  			if (m =3D=3D target_mnt_ns->root)
>  				return beneath ? -EINVAL : -EBUSY;
>  		}
> +		if (flags & MNT_TREE_CLONE) {
> +			unsigned int copy_flags;
> +
> +			if (!check_mnt(old) || old->mnt_ns =3D=3D target_mnt_ns ||
> +			    (old->mnt.mnt_sb->s_flags & SB_NOUSER))
> +				return -EINVAL;

[Severity: Low]
Is rejecting old->mnt_ns =3D=3D target_mnt_ns intentional here?

Because check_mnt(old) requires old->mnt_ns to be the caller's mount
namespace, this fails with -EINVAL when to_dfd refers to the caller's own
namespace.  Non-clone MOVE_MOUNT_T_MNTNS allows self-namespace attaches,
and neither the commit message nor move_mount_mntns() documents this limit.

> +			src_user_ns =3D old->mnt_ns->user_ns;
> +			if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
> +				copy_flags =3D CL_SLAVE | CL_COPY_UNBINDABLE |
> +					     CL_LOCK_SOURCE;
> +			else
> +				copy_flags =3D CL_COPY_MNT_NS_FILE;
> +			cloned =3D __do_loopback(old_path, true, copy_flags);
> +			if (IS_ERR(cloned))
> +				return PTR_ERR(cloned);
> +			old =3D cloned;
> +			if (d_is_symlink(old->mnt.mnt_root)) {
> +				err =3D -EINVAL;
> +				goto out_cloned;
> +			}

[Severity: Medium]
Can d_is_symlink(old_path->dentry) be checked before
LOCK_MOUNT_MAYBE_BENEATH() instead of after cloning?

clone_mnt() sets cloned->mnt.mnt_root to old_path->dentry, so the symlink
check does not depend on cloning.  When a caller passes a symlink source
with a non-directory target, checking it here holds exclusive namespace_sem
while cloning the tree, then tears it down with umount_tree().

Because umount_tree() populates the unmounted hlist, namespace_unlock()
then runs synchronize_rcu_expedited() and sends broadcast IPIs to all
online CPUs just to return -EINVAL.

Checking after target locking and cloning can also return -EBUSY or -ENOMEM
instead of -EINVAL, and rejecting symlinks here is undocumented and
diverges from open_tree(OPEN_TREE_CLONE | AT_SYMLINK_NOFOLLOW) with
move_mount().

[ ... ]

> @@ -3885,23 +3915,36 @@ static int do_move_mount(const struct path *old_p=
ath,
>  			over =3D mp.parent->overmount;
>  		err =3D can_move_mount_beneath(old, over, &mp);
>  		if (err)
> -			return err;
> +			goto out_cloned;
>  	}
> =20
>  	/*
>  	 * Don't move a mount tree containing unbindable mounts to a destination
>  	 * mount which is shared.
>  	 */
> -	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
> -		return -EINVAL;
> +	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old)) {
> +		err =3D -EINVAL;
> +		goto out_cloned;
> +	}

[Severity: Medium]
Should the shared-destination unbindable check and destination-side
can_move_mount_beneath() checks run before __do_loopback()?

When a target mount is MS_SHARED and a cross-userns clone copies a large
subtree containing an unbindable submount under CL_COPY_UNBINDABLE,
do_move_mount() holds exclusive namespace_sem while copy_tree() allocates
every mount and takes write_seqlock(&mount_lock) for each one.

Only after cloning the entire subtree does tree_contains_unbindable(old)
reject it, forcing out_cloned to run umount_tree() over all cloned mounts
and namespace_unlock() to invoke synchronize_rcu_expedited() before
returning -EINVAL.

Since LOCK_MOUNT_MAYBE_BENEATH() already holds namespace_sem, both
IS_MNT_SHARED(mp.parent) with an unbindable source and destination-only
beneath rejections like propagation_would_overmount() can be rejected
before cloning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D7

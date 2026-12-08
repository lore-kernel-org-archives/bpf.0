Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742633;
	b=rFA0gHKh0OsAlkxe7mnuOhMGFRLi1Uaw2EnZ3Gp5lhXsx1S8+vig03Gb1lg75VVBLdlt
	 zWbN7joZayXAxNc8ECvyaukIs50GWV+bK0tZMJO3/lyxjc3XKcuJVbWJtrqZaIdIvKJc0
	 zBFsw3WILkLtdFMjVKAnefEvK8+t1AqA2sL1gH0QwWukly3pXKdRYLEAgshpVaJmn7Py7
	 B8WCwi+CXDbNaXHcVagzPUbCaLXNdZ1CRoHwKGzMt4oc44vMi29vb/nlBqEGyJ3adLnTL
	 efFZCY+apRyiDvZNhxzRRfok7xjOFzFtyftBXSZR4bY1jHLX2TtlYXNQsRPhT+P1hHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YYzkd0o8msxtkcnZWBAx9TcG682fd1bsSirJs4o7xTg=;
	b=YEzHeo9PNJTcV8LCfr42E0pP8R2dgjR/z3SxizxMIZZSbzTb5dcliT2deS093j1PwdQj
	 lLtUPtZqHJOthbgq82nK9XH3B60WoB+BwHNuY2YADa+OgBaWiiOuLemsO0VCwKQx0MYCQ
	 eOWJcNjgH2CRtRiLyoa2+BXUQG6FMHVVk53ABncAjDnB24JM04CdKZ0+pW3m9DIBwm1Wo
	 kN5FGJSuxhhe6Nkihsmuf2Fns8BlT523ytN69SYTDnsPR7uq9BX+TEe46OvvQlBM7lkd5
	 s+9sPDX67OYMqO72X26XtSpncqUeKcjXgpFe3NX07NU4ruEWR39DjF5gyvQCHrmt3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZktwyXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE452606A31D;
	Tue,  8 Dec 2026 15:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZktwyXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CCC1F0092B;
	Tue,  8 Dec 2026 15:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742633;
	bh=YYzkd0o8msxtkcnZWBAx9TcG682fd1bsSirJs4o7xTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZktwyXuF7/sBDnak32o5nsLzVzU2aLGYZ4ZpdjtRXCh07TdP032/1Ri7PqzAGfp2
	 uBOiOqrQnvdduTkTfKqrb7aA6cYE6m6/zirftHARlKZyFPFdy+NEtcq8EfOrlSZqZZ
	 67LPEewhOQdI52s01bXWCamejhzjBur1X3cj4LVAXKIbLOugKNKYngW7eT/o51AuOR
	 EWHjnyj7It2LLrB9JFyqj5UTDK7LE/4z4EW99Eoyzy4CvVyuVAEgo5Pi/Zh4a56Ie3
	 HgmIxqcPpIFx9Vqrge2z2a7UPSq+81KFroV94Y4J1yLwAvkTPHsAmkOW5dkt7JntUD
	 nLKveHA4DpCHA==
Message-ID: <sashiko-outbox-256849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 07/30] mount: Support MOVE_MOUNT_CLONE with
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
In-Reply-To: <20261208144501.1176622-8-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-8-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:10:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mount: missing MNT_LOCKED on propagated peers in
  attach_recursive_mnt()
- [Medium] mount: TOCTOU race in do_move_mount() allows unbindable mount
  on shared dest
- [Low] mount: inconsistent -EINVAL vs -ELOOP for nsfs loops in
  do_move_mount()
--

commit 4a3419e190aa2e446ec1e2e59eb418dd008a5c64
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds the MOVE_MOUNT_CLONE flag for move_mount() with
MOVE_MOUNT_T_MNTNS so callers can recursively clone a source path from
their current mount namespace directly into a target mount namespace file
descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index b1de3a7eda399..8ec9d82547f5e 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -3841,31 +3852,31 @@ static int do_move_mount(const struct path *old_p=
ath,

[ ... ]

>  	if (d_is_dir(new_path->dentry) !=3D d_is_dir(old_path->dentry))
>  		return -EINVAL;
> =20
> +	if (clone &&
> +	    (d_is_symlink(old_path->dentry) ||
> +	     mnt_ns_loop_target(old_path->dentry, target_mnt_ns)))
> +		return -EINVAL;

[Severity: Low]
Should mnt_ns_loop_target(old_path->dentry, target_mnt_ns) return -ELOOP
here rather than -EINVAL?

Later in do_move_mount(), check_for_nsfs_mounts() returns -ELOOP for the
same mnt_ns_loop_target() condition on cloned submounts and on non-clone
move_mount() calls.  Handling it separately keeps mount namespace loop
errors consistent between top-level and nested nsfs mounts.

[ ... ]

> @@ -3915,25 +3948,47 @@ static int do_move_mount(const struct path *old_p=
ath,

[ ... ]

> -	/*
> -	 * Don't move a mount tree containing unbindable mounts to a destination
> -	 * mount which is shared.
> -	 */
> -	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
> +	/* A shared destination cannot receive an unbindable mount. */
> +	if (IS_MNT_SHARED(mp.parent) &&
> +	    (!clone || (copy_flags & CL_COPY_UNBINDABLE)) &&
> +	    tree_contains_unbindable(old, old_path->dentry, clone))
>  		return -EINVAL;
> +
> +	if (clone) {
> +		cloned =3D __do_loopback(old_path, true, copy_flags);
> +		if (IS_ERR(cloned))
> +			return PTR_ERR(cloned);
> +		old =3D cloned;
> +		if (beneath && old->overmount) {
> +			err =3D -EINVAL;
> +			goto out_cloned;
> +		}
> +	}

[Severity: Medium]
Can a concurrent rename() slip an MS_UNBINDABLE submount past
tree_contains_unbindable() and onto a shared destination?

LOCK_MOUNT_MAYBE_BENEATH() holds namespace_sem, but vfs_rename() on the
source filesystem does not take namespace_sem and allows renaming an
ancestor directory that contains a mountpoint.  When crossing user
namespaces (CL_COPY_UNBINDABLE is set), tree_contains_unbindable() checks
is_subdir() on the live source tree before __do_loopback() runs, and
copy_tree() re-evaluates is_subdir() afterwards:

CPU0                                CPU1
do_move_mount()
  tree_contains_unbindable()
    is_subdir(mp, root) -> false
                                    vfs_rename()
                                      moves ancestor of unbindable
                                      mount under old_path->dentry
  __do_loopback() -> copy_tree()
    is_subdir(mp, dentry) -> true
    clones unbindable submount
  attach_recursive_mnt()
    set_mnt_shared(p)               <-- clears T_UNBINDABLE

Because tree_contains_unbindable() is not re-checked on the detached
cloned tree, attach_recursive_mnt() runs set_mnt_shared() on every mount
in the clone, clearing T_UNBINDABLE and converting an MS_UNBINDABLE
submount into a shared, bindable mount.  Re-checking
tree_contains_unbindable() on cloned after __do_loopback() and jumping to
out_cloned closes the window.

[ ... ]

> -	return attach_recursive_mnt(old, &mp, src_user_ns);
> +	err =3D attach_recursive_mnt(old, &mp, src_user_ns);

[Severity: High]
Does attach_recursive_mnt() leave propagated peer copies unlocked when
attaching a cross-user-namespace mount onto a shared destination?

fs/namespace.c:attach_recursive_mnt() {
    ...
		if (child_user_ns !=3D user_ns || cross_child_src) {
			lock_mnt_tree(child);
			if (child =3D=3D source_mnt && cross_child_src &&
			    list_empty(&child->mnt_expire))
				child->mnt.mnt_flags |=3D MNT_LOCKED;
		}
    ...
}

lock_mnt_tree() only sets MNT_LOCKED on proper descendants (p !=3D mnt),
and clone_mnt() strips MNT_LOCKED from propagated copies.  Because the
root lock above is restricted to child =3D=3D source_mnt, a peer copy
propagated into another mount namespace owned by the same target user
namespace is left without MNT_LOCKED.

An unprivileged process in that peer mount namespace can unmount the
unlocked peer copy, which calls propagate_mount_unlock() and clears
MNT_LOCKED on source_mnt in target_mnt_ns, letting propagate_umount()
unmount it and bypassing the cross-user-namespace lock.  Setting
MNT_LOCKED for all tree_list entries with cross_child_src &&
list_empty(&child->mnt_expire) closes this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D7

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621373;
	b=5CwJWScA51ZqcOiKSefCd3rQutAiNGXMuSKMpVOiA+Ymnet3wvYPsW6q/YI43hOaKpcv
	 ZXpHaZnsd9GuJqDdn/O+WJrZbbHOwa6L8MgobddRptq9LkRNmH7XUIjgcimTN4Kq3F9Xr
	 sVbpTHax8+sNaqnQ3BEfObRieoue/GhTj6ezAjqfpv9NrgK285skdMVJQeIJtP6nKUxMj
	 nGCbs0wyL/Za2yJzRA3/TONkz59dD7T/NfvyjANay/bvIiMPpJG1sC1RFaiheCjTqTkWD
	 W6qy7ViltrhH9J+ybPcXPIo1TwKejlDhcD62SzS+E5QYsOM0nXH9fWJ6+SJ1kAeZOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=69ZKR0ag2UxGQfAtTdugkZg/BHnLQEInrP3SJtbTtZ0=;
	b=imXmBWTiNLJnOvb48kGuChN9oVVtYkdm1t6qKo7VJnC07yklXZVqCMIkNVRvyAkkULTy
	 dl4uFKJbLvGwtau3H1+I6cmfzV6+8aQRd2tga/idxgxrnyENTvXyJG112kxY7wRlIpOR7
	 NyjdB2JS3U4lKBXMv6+ALH09Frw4WwV7cAVFp/roPE07b2Ixqc8w6rbFzzBPFLOJ//fyY
	 21BXQGhjInWjX9XogMKMHTUdX258drv0hINqYSTHavAjzpVtIzJY9D8MhQiRJLnc8NHLk
	 RPThfy5+16x8NFjJNjm1vbOWqxBi/g3ICysf44UwObbrw+Gx5bld3dJF541EIg6t4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd7WvD2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79016606A336;
	Mon,  7 Dec 2026 05:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd7WvD2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C5D1F0093B;
	Mon,  7 Dec 2026 05:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621373;
	bh=69ZKR0ag2UxGQfAtTdugkZg/BHnLQEInrP3SJtbTtZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cd7WvD2P9eH96uMORZMOsQVrontFT+URqi+pkx0nFDuGJNP2MWq1C7wPIJlFuZj9V
	 R8hbrzwT9o7Q9vhoLwBWk/YcbldttZofe+aJmVm9e82ZVxqfu9c729nt0TFBgg42Oj
	 JOqknUGSiS1jfeKoPaQKWk0NlWtbzBie6Ci9M0SUeA9Akc56e6TFDVdoNiOO2mOMxt
	 f4//zny0LxGtifx5g8NKvI6ufpJF5k853xhDvxHkJfW89wHNIxFH+m+1eNFmChXbcT
	 xQCUA7pksjnY846jQuIX1ZUvaSP6UiVpWUIgiXwnL9CCoUd1aToMUjymUdKuSbDOUH
	 2kEOnuIxFpppg==
Message-ID: <sashiko-outbox-253360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 03/29] mount: Add mnt_ns_get_root()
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
In-Reply-To: <20261207044042.3902629-4-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-4-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:29:30 +0000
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
- [Medium] mount: mnt_ns_get_root() can return knullfs cover on
  concurrent unmount
--

commit df0fb427619d94b7350dbc9c8697379ae13812a6
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Add mnt_ns_get_root()

This commit adds mnt_ns_get_root() to resolve the live root path of a
mount namespace via vfs_path_lookup() from mnt_ns->root, returning
-ENOENT if nothing is mounted over the initial root.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index aecd05ac01705..e762174ea2e13 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -6708,6 +6708,34 @@ static void mntns_put(struct ns_common *ns)
[ ... ]
> +int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
> +{
> +	int err;
> +
> +	err =3D vfs_path_lookup(mnt_ns->root->mnt.mnt_root, &mnt_ns->root->mnt,
> +			      "/", LOOKUP_DOWN, root);
> +	if (err)
> +		return err;
> +	if (root->mnt =3D=3D &mnt_ns->root->mnt) {
> +		path_put(root);
> +		*root =3D (struct path){};
> +		return -ENOENT;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can mnt_ns_get_root() return the internal knullfs cover mount here instead
of -ENOENT or the live root?

When vfs_path_lookup() falls back to ref-walk, __traverse_mounts() runs
each lookup_mnt() step without holding mount_lock across iterations.  With
a stack M0 -> M1 -> M2 over mnt_ns->root (M0 on empty directory D0, M1 on
D0 with root D1, M2 on D1), a concurrent rmdir can leave a cover on M1:

CPU0                                CPU1
mnt_ns_get_root()
  vfs_path_lookup(..., LOOKUP_DOWN)
    __traverse_mounts()
      step mnt_ns->root -> M0 -> M1
      (path =3D {M1, D1})
                                    vfs_rmdir(D0)
                                      __detach_mounts(D0)
                                        umount_tree(M1, UMOUNT_COVER)
                                          M1, M2 marked MNT_UMOUNT
                                          leave_cover(M2) on M1->mnt_covers
      lookup_mnt({M1, D1})
        __lookup_mnt() -> knullfs   <-- returns internal cover
  root->mnt !=3D &mnt_ns->root->mnt
  return 0 with root =3D knullfs

Because __lookup_mnt() returns knullfs when it hits a cover in mnt_covers
on an unmounted mount, __traverse_mounts() stops there and
vfs_path_lookup() returns 0.  The equality check against &mnt_ns->root->mnt
misses it and returns 0 with root set to the read-only internal nullfs.

In clone3(CLONE_INTO_RUNFD) (commit "fork: Support CLONE_INTO_RUNFD in
clone3()"), this installs knullfs as the new child's root and pwd,
stranding the process in an empty read-only mount where every lookup fails
with -ENOENT.

Resolving topmost_overmount(mnt_ns->root) under guard(mount_locked_reader)(=
),
as current_chrooted() does, would avoid stepping into knullfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D3

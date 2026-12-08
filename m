Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742669;
	b=h6v60BR851k6urz1wdjM41Ae1vuttUjvFq9rGpcHAlUQoSSXoCQuhiycv6uI26PMvH55
	 bnoYzkZhp/+DtcUtsJreAPMb/Lvju4THww/FKA+657FObe8Pw1pCcDIdQt1xEdClp6Y5u
	 Uau9tCyZNk519p+UsZAOaa5+bX2eqKtzPRb5dAxI5E94tM4fMTKdaZH4tyD4FAo6FdfEo
	 00ZM1niT/JoHeOKXuIoddnFuVbyvXOST2Exvjph45WNTSvmLZaod7+Z696qdAJLy2F6OX
	 drXM+Bf+l7QF8rfFOU8xhQi1Ezlnr+li7yXpq2wcygpnNfoS4WUzMULSe9rsZst0fxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cF1kZGi2159unFbyU3wtvZwo9u6Nv4UGprEF748Lj9M=;
	b=rg6wZFrsBSy6/MJ66B6IbXVaxYLQPaLUFMnlcXuR8OxRoxhFTft0SpCZGo/rS3Gyd+DH
	 gz94aDbiZeV0Ft+GHQubNcM0oPNz2ETb2jPqGw2bVsPhOxjpnBQ7Do+u0YCG49VzvdffU
	 fWplwXGtinrMbBknR5Rmq782LA96UuJ29qxbqekBChKCddK3J3Ri6RcqAGF6vX6DkLfCU
	 E+ig9M/v99EemDAy7P+4VFDPXdqxc86Zs03H8Et8IHNOppJwBPfcllPqkZq7kKYDseETg
	 nOGPmIUwNeG9jF8yxirMes3hnXAVy6QGbfLxRscaZZTjpZro1N4bQ0RWe8WFGCt+I8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyAMhvsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242AE606A31D;
	Tue,  8 Dec 2026 15:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyAMhvsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B941F0092B;
	Tue,  8 Dec 2026 15:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742668;
	bh=cF1kZGi2159unFbyU3wtvZwo9u6Nv4UGprEF748Lj9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyAMhvsYPS1Uqd4cIaLaWc5o4APEVAWIR9v3qS8FYd0TSItZ/d9SnyNdCMro2Tyje
	 lRzUmxu2J6KmmBK+/NzxbYfF9DEF/tLIjR59riEkrZBACi/2SqeP8MU+awO+GF4jCw
	 HebClj2VCIINpP5q9bznBwcV3TrpuHoQYon25PiYTaVjLUbgRHg9ExK4obMnvZlCpu
	 kkIXY/XhwLsHZeg+0kMwJ6lUv9lg0V6bAiAoi1QT5v1zC5k1No8lc+K7AUSlHD29Lt
	 Og9joGrdOqklbp0iDmQyQspvjqVNsv3SeSDfVgKiQFNAbOj0T4uWQt1r4DACMSh8k4
	 H9lAljGmzdsIw==
Message-ID: <sashiko-outbox-256850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 04/30] mount: Enforce mount_too_revealing() for
 foreign mntns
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
In-Reply-To: <20261208144501.1176622-5-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-5-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:11:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mount: TOCTOU between current_chrooted() and
  mnt_already_visible()
- [Medium] mount: O(N) global mount_lock spinlock cycling in
  mnt_already_visible()
--

commit 7fcf1bd815b051491b046f9c52ada0a46b5e1c12
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Enforce mount_too_revealing() for foreign mntns

This commit updates mount_too_revealing() to require CAP_SYS_ADMIN in
init_user_ns before bypassing visibility checks for init_mnt_ns, reject
chrooted callers in a foreign mount namespace, and treat existing mounts
and child overmounts as locked while scanning ns->mnt_visible_mounts under
mount_lock.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index a8692ee2724be..394feef98260f 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -6650,12 +6650,18 @@ static bool mnt_already_visible(struct mnt_namesp=
ace *ns,
>  		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
>  			continue;
> =20
> -		/* A local view of the mount flags */
> -		mnt_flags =3D mnt->mnt.mnt_flags;
> -
> -		/* Don't miss readonly hidden in the superblock flags */
> -		if (sb_rdonly(mnt->mnt.mnt_sb))
> -			mnt_flags |=3D MNT_LOCK_READONLY;
> +		/* Mount flags can change without changing the mount topology. */
> +		scoped_guard(mount_locked_reader) {
> +			mnt_flags =3D mnt->mnt.mnt_flags;
> +			/* Don't miss readonly hidden in the superblock flags. */
> +			if (sb_rdonly(sb_visible))
> +				mnt_flags |=3D MNT_LOCK_READONLY;
> +		}

[Severity: Medium]
Can taking mount_locked_reader inside the ns->mnt_visible_mounts loop cause
global mount_lock contention and cacheline bouncing?

mount_locked_reader expands to read_seqlock_excl(&mount_lock), which takes
mount_lock.lock on every matching entry.  Because mount_lock.lock shares a
cacheline with mount_lock.seqcount, each iteration dirties the cacheline
read by RCU pathwalks on all CPUs and serializes against mount_lock writers.

An unprivileged user can add up to sysctl_mount_max read-only procfs or
sysfs bind mounts and loop fsmount() on a reused fs_fd across threads, since
mount_too_revealing() runs before fc->phase is consumed.

Using a lockless-first seqlock reader such as scoped_seqlock_read(&mount_lo=
ck,
ss_lock) with READ_ONCE() (as in path_overmounted()) would avoid dirtying
mount_lock.lock in the uncontended case.

[ ... ]

> @@ -6694,14 +6701,19 @@ static bool mount_too_revealing(const struct supe=
r_block *sb, int *new_mnt_flags
>  	const unsigned long required_iflags =3D SB_I_NOEXEC | SB_I_NODEV;
>  	struct mnt_namespace *ns =3D current->nsproxy->mnt_ns;
>  	unsigned long s_iflags;
> -
> -	if (ns->user_ns =3D=3D &init_user_ns)
> -		return false;
> +	bool foreign_ns;
> =20
>  	/* Can this filesystem be too revealing? */
>  	if (!(sb->s_type->fs_flags & FS_USERNS_MOUNT_RESTRICTED))
>  		return false;
> =20
> +	foreign_ns =3D !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN);
> +	if (ns->user_ns =3D=3D &init_user_ns && !foreign_ns)
> +		return false;
> +
> +	if (foreign_ns && current_chrooted())
> +		return true;
> +
>  	s_iflags =3D sb->s_iflags;
>  	if ((s_iflags & required_iflags) !=3D required_iflags) {
>  		WARN_ONCE(1, "Expected s_iflags to contain 0x%lx\n",
> @@ -6716,7 +6728,7 @@ static bool mount_too_revealing(const struct super_=
block *sb, int *new_mnt_flags
>  	if (s_iflags & SB_I_RESTRICTED_VARIANT)
>  		return false;
> =20
> -	return !mnt_already_visible(ns, sb, new_mnt_flags);
> +	return !mnt_already_visible(ns, sb, new_mnt_flags, foreign_ns);
>  }

[Severity: Medium]
Can a concurrent overmount of / race between current_chrooted() and
mnt_already_visible() to bypass mount_too_revealing()?

current_chrooted() only holds mount_locked_reader and releases it before
mnt_already_visible() acquires namespace_shared.  If an administrator in ns
overmounts / (R1) with a new tree R2 containing sysfs or procfs while an
unprivileged caller in a foreign mount namespace calls fsmount():

CPU0                                 CPU1
----                                 ----
                                     move_mount() over / (R1 -> R2 + R2/sys)
                                       namespace_lock()
fsmount(..., FSMOUNT_NAMESPACE, ...)
  mount_too_revealing()
    current_chrooted()
      mount_locked_reader
      fs_root =3D=3D topmost(R1) -> false
    mnt_already_visible()
      namespace_shared (blocks)
                                       commit_tree(R2)
                                         mnt_add_to_ns(R2/sys)
                                         R1->overmount =3D R2
                                       namespace_unlock()
      namespace_shared (acquired)
      matches R2/sys -> true  <-- visibility check bypassed

Unlike path_pivot_root(), move_mount() over / does not call
chroot_fs_refs(), so CPU0's fs->root stays pinned on the covered root R1
and can never reach R2/sys.  Still, mnt_already_visible() matches R2/sys
and allows a full unmasked mount in the new mount namespace.

Snapshotting current->fs->root before acquiring namespace_shared (so
path_put() still runs after namespace_sem is dropped) and validating it
against topmost_overmount(ns->root) under mount_locked_reader inside the
same namespace_shared critical section would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D4

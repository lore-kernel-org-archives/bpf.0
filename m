Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442749;
	b=RrnsirvaqYxeF75FWe0RQfQoJyvEH7egQ/sfmX453f4z2C6tODcyU/bk5ZoKEX8vSIxS
	 q95Emjt0A9xjEzfkIIeU7EQnd1X65krpSyXFaJjHRD1CUGcxmxpxQwaTr8VCnYWkmC6Nq
	 kyhOeREIulNucWissXZN5/dSjAeWOx/FzTHGMOav+iS20K3dFxvvALjcEpYz8Po2MCJTV
	 rc3LubXMraHs+5k7jS6OIWyhwZyIO8qudC2ppyjpUCGYuVqJ9UwpVEgpTh8CQ7w4rzaY5
	 wv7eMc6VJuhLLIDkoy1O0Pnul7sHb+S5DtT1S6HkpTeUn0hn1DuEX4Pky8Vv0bk6HVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sKT6DZwYyecyZG3bdGk+6uYMGbDimirvx2fcgi5pTes=;
	b=Fr9JtvlQtokJL0GNJYx4tkz61EhRCPVoeUl/zfi+K6Awyr0Ynwy4ZTIePwbrq583GLbK
	 2K6PQGKqOqDaBCNzg+CX9/8evyUC0uaF7HBzV5HiNDxv6BbyXsFnhi8IsaP8ayKwp1Zv8
	 XFxEp/62fY9el0phwH3s8rlgcw/mAvczW4F0KF2qsmPK3yTAbMTCa+dgKExpzfRECma9H
	 3xkggoPErqdqtJ27qOz/PPg2coldltVr3PnLNNArTIblZKR8YfbKYmFZ4EEHdz2zHMBL1
	 vpcUIRFEgWYiEKboyvobGAz3SJyfTAystWAzBWrBymRBys5pXOimvU0I/O021wBg1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZKrVPUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5B4606A322;
	Sat,  5 Dec 2026 03:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZKrVPUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3452C1F0092B;
	Sat,  5 Dec 2026 03:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442749;
	bh=sKT6DZwYyecyZG3bdGk+6uYMGbDimirvx2fcgi5pTes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oZKrVPUH6jjqoRb28wIs8iBMAy62PAhpaLhZynvt800QuRVh5c3q8CgwE/ObVrUye
	 jDCSUIcgnynZdeR5RvzRc65wSJF38qfZl5L3eFJQQ2I0zH9pZTVVhOng6hj06wFyKN
	 6WO6ve+U8FiMpi2DATN4/Ho1RAaeb9inhj/XdFw/brn5Nx5EhQFVCMBuGFsdleQtQh
	 J+if8tzOIxf/luhdba0r1wCp2U47YFrIjlWbisNpb1+DfrmZjyoxdffFYP8PjlC6Db
	 xHSZTFjdf1rcJBAr8uKL1MU2grlIX4CyiSB3Q9u1UdjR7DOMi5nJU4XGp9ZxJM+VPQ
	 iFnkKzN51L5rg==
Message-ID: <sashiko-outbox-251013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 02/28] userns: Add NS_SET_IDMAP ioctl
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
In-Reply-To: <20261205032633.1702772-3-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-3-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:52:26 +0000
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
- [High] userns: O_RDONLY nsfs fd delegates CAP_SYS_ADMIN in
  userns_set_idmap()
- [Medium] userns: unconditional audited capability checks in
  userns_set_idmap()
- [Low] userns: UAPI enum userns_flags coupled to internal
  user_namespace flags
--

commit f30565016f3fce79f0b5b5361521af58b064c599
Author: Jarkko Sakkinen <jarkko@kernel.org>

userns: Add NS_SET_IDMAP ioctl

This commit adds the NS_SET_IDMAP ioctl on user namespace nsfs file
descriptors to atomically install UID, GID, and project ID mappings and
configure the USERNS_SETGROUPS_ALLOWED policy.

[ ... ]

> diff --git a/include/uapi/linux/nsfs.h b/include/uapi/linux/nsfs.h
> index e5909266ec3fb..5fc59e2f23bda 100644
> --- a/include/uapi/linux/nsfs.h
> +++ b/include/uapi/linux/nsfs.h

[ ... ]

> +/**
> + * enum userns_flags - User namespace flags
> + * @USERNS_SETGROUPS_ALLOWED: Allow setgroups(2) inside the user namespa=
ce
> + *                            once its GID mapping is established.
> + */
> +enum userns_flags {
> +	USERNS_SETGROUPS_ALLOWED	=3D (1 << 0),
> +};

[Severity: Low]
Should NS_SET_IDMAP define its own ioctl-scoped flag instead of exporting
USERNS_SETGROUPS_ALLOWED directly into UAPI?

Reusing this enumerator for USERNS_INIT_FLAGS and ns->flags couples the
permanent ABI to kernel-internal state bits, risking bit collisions when
either side adds flags.  A dedicated UAPI flag such as
USERNS_IDMAP_SETGROUPS_ALLOWED translated in userns_set_idmap() avoids this.

[ ... ]

> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index caba2ac33077e..73daac18e6347 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c

[ ... ]

> +	file_ok =3D (filp->f_cred->user_ns =3D=3D ns ||
> +		   filp->f_cred->user_ns =3D=3D ns->parent) &&
> +		  file_ns_capable(filp, ns, CAP_SYS_ADMIN);
> +	if (!ns_capable(ns, CAP_SYS_ADMIN) && !file_ok)
> +		return -EPERM;

[Severity: High]
Does authorizing NS_SET_IDMAP via file_ns_capable() turn O_RDONLY nsfs
file descriptors into CAP_SYS_ADMIN bearer tokens?

Every nsfs inode is read-only (S_IRUGO in nsfs_init_inode()) and opened
O_RDONLY, so unlike /proc/<pid>/projid_map (S_IRUGO|S_IWUSR) there is no
write-open check separating inspection handles from write-authorized ones.

An unprivileged process in ns->parent that obtains an O_RDONLY nsfs fd
opened by root or ns->owner passes file_ok, and caller_idmap_permitted()
returns true unconditionally when !cap_valid(cap_setid), allowing it to
permanently install an arbitrary write-once projid_map on ns.

Likewise, a task inside ns that dropped CAP_SYS_ADMIN while holding an
inherited O_RDONLY fd can still set uid_map, gid_map (permanently disabling
setgroups(2)), and projid_map via unpriv_idmap_permitted().

[Severity: Medium]
Can these unconditional capability checks emit spurious LSM audit denials on
succeeding NS_SET_IDMAP calls?

Both file_ns_capable() and ns_capable() pass CAP_OPT_NONE to
security_capable().  Here file_ok is computed eagerly and ns_capable() runs
even when file_ok is true, so a succeeding call where one side is denied by
SELinux emits a spurious AVC denial and can mark PF_SUPERPRIV unnecessarily.

Checking with ns_capable_noaudit() and short-circuiting so an audited check
runs only on final denial would avoid these spurious audit records.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D2

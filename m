Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443370;
	b=sGppi+XEgfB0j0T+kAcG7x5nrBwL0NXshAV25TJSdueiAL8D6m3r7SjrAUaSPLDdSez0
	 XrEf0jSZmWueGURiOfG9U33/mrM0KFlStI3MAtbzNkKTuYYb93DQkiTC1b0gSXkcjf0uc
	 KrdZYwbZa6duNsTaxIR6LgicgXWz0z40QuwTPRAICfFml8rRBGYSCrYhsfynGVlzHQuQv
	 qcTHDjN6uwjVFIJRyyXc8iACPRQ2O9tMZCkZ8bXeEhXn+0YcuZzSiKbOuzWnRdHpLSaVa
	 +lNA180ykio0fsY942l+LKKZjFqusFL0WdjHd/rBU4ZVOBpft9UeqWBSx7i4NKgLx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xNRkQJw12N+3S0jczW9kqGSMy0OMgUJTLix8jye5tEo=;
	b=MFwPjhtKUMvHIk9OfY2mafqOM18EyEwKacLJ6mrn87wZrJEBm1nHUjDZTF+H3eYnAbip
	 anjy45K1ffPCzX5vVJ1gQXp0zvfOyFkDAaMM8KZTXk/ADYT43lx171eepksAu5v0QTy8m
	 7N/mLU4f5yPBzWuAz33/C2KSydOM+bskE0q2EmMdQ1KH62Z/PV2Ees+kML2xRPAGuFfJo
	 hbIc6yUZnNYBM+s/KiG0opmrchtQD9/Qx+7MnjM253pZqi5b3RyLvMEp8DH0A5G8W08Hz
	 T6a9pQqg/ZCEeSbAsPVdM8BiP4jnl8DMnbCyfJmSo7MCiGT9+4u/7h3yIvr2PgUffXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exs5lCYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDFD606A33B;
	Sat,  5 Dec 2026 04:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exs5lCYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDB31F0092B;
	Sat,  5 Dec 2026 04:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443370;
	bh=xNRkQJw12N+3S0jczW9kqGSMy0OMgUJTLix8jye5tEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Exs5lCYzgClgU40+Ja+hjJ2TEET7Uwe0mHrvGt1Ll093I9pTUXJkc3Vb3cL4bpmOn
	 WWOfG3yA7Z9dwgaNVEM99gNZJ6+W7uWFKT5j6RzE+zCuWf1Mg4//2VUh5Hf7xEY5uA
	 XOZhLgkHvXxJ4UT1BCDRm9moZIUBwCyw3PG1fDJ2AdE+qKAxpx0p/WXuu3pUz622YQ
	 gHxeddBC0QKL/rDTmYeuvpQnj3tbN5ag5vhRe/hiCwplU0TS+cEx1Sl0ULrj1AO4LY
	 6JDGovP9Uyu1bbmMWbu7iUfbFaLaPAgVUU9YcE6Iu+iTIzqGZRcpv7nrNLs0P6T+Pk
	 7BXxhCI6tD0RA==
Message-ID: <sashiko-outbox-251045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 19/28] fs: Support FSCONFIG_SET_RUN in
 fsconfig()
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
In-Reply-To: <20261205032633.1702772-20-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-20-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:02:46 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: missing net_ns authorization check in fsconfig_set_run()
- [Low] fs: undocumented locking contract for ->set_run() in
  mount_api.rst
--

commit dc21c813c62c5e4df497ad5f2435f915174cf31b
Author: Jarkko Sakkinen <jarkko@kernel.org>

fs: Support FSCONFIG_SET_RUN in fsconfig()

This commit adds the FSCONFIG_SET_RUN fsconfig() command, the ->set_run()
fs_context operation, and the FS_RUN_MOUNT filesystem flag so callers
with CAP_SYS_ADMIN in a run's user namespace can bind a new fs_context
to that run's namespaces and create detached mounts for it.

> diff --git a/Documentation/filesystems/mount_api.rst b/Documentation/file=
systems/mount_api.rst
> index e8b94357b4dff..3b597f727d23a 100644
> --- a/Documentation/filesystems/mount_api.rst
> +++ b/Documentation/filesystems/mount_api.rst

[ ... ]

> @@ -272,6 +285,26 @@ manage the filesystem context.  They are as follows:
>       finds it's the standard key-val list then it may pass it off to
>       generic_parse_monolithic().
> =20
> +   * ::
> +
> +	int (*set_run)(struct fs_context *fc,
> +			   struct run *run);
> +
> +     Called by FSCONFIG_SET_RUN after updating fc->user_ns, fc->net_ns,
> +     and fc->cred, setting fc->run_bound, and re-running
> +     ->init_fs_context().  Filesystems opting into FS_RUN_MOUNT (or
> +     FS_USERNS_DELEGATABLE) that capture additional namespaces from curr=
ent in
> +     ->init_fs_context() (such as PID or IPC namespaces) can implement t=
his
> +     operation to rebind their private context to the target run's
> +     namespaces.  It may update fc->user_ns (for example to a shared
> +     namespace's owning user namespace), in which case the caller must h=
old
> +     CAP_SYS_ADMIN in fc->user_ns or the bind fails with -EPERM.  When
> +     ->set_run is NULL, fc->user_ns must equal run->user_ns after
> +     ->init_fs_context() or the bind fails with -EOPNOTSUPP.
> +
> +     On success it should return 0.  In the case of an error, it should =
return
> +     a negative error code and the context transitions to FS_CONTEXT_FAI=
LED.

[Severity: Low]
Should this document the locking contract for ->set_run()?

fsconfig_set_run() calls ->set_run() in sleepable context under
fc->uapi_mutex without run->lock held.  Meanwhile, runfd_share_nsfd()
replaces mutable pointers in run->ns (such as ipc_ns) under run->lock
and drops the old reference immediately after unlocking.

Documenting that callbacks must hold run->lock while taking a reference
on replaceable namespaces would prevent future implementations from
introducing a use-after-free.

[ ... ]

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index 70024870fefa2..82351d6eabe0d 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c

[ ... ]

> @@ -41,6 +46,84 @@ static inline const char *fetch_message_locked(struct =
fc_log *log, size_t len,

[ ... ]

> +static int fsconfig_set_run(struct fs_context *fc, struct fs_parameter *=
param)
> +{
> +	struct user_namespace *user_ns;
> +	struct net *net;
> +	struct run *c;
> +	int ret;
> +
> +	if (!runfd_is_file(param->file))
> +		return -EINVAL;
> +
> +	c =3D param->file->private_data;
> +	user_ns =3D c->user_ns;
> +	if (!ns_capable(user_ns, CAP_SYS_ADMIN))
> +		return -EPERM;
> +	if (!(fc->fs_type->fs_flags &
> +	      (FS_RUN_MOUNT | FS_USERNS_DELEGATABLE)))
> +		return -EOPNOTSUPP;

[ ... ]

> +	scoped_guard(spinlock, &c->lock)
> +		net =3D get_net(c->ns->net_ns);
> +	put_cred(fc->cred);
> +	fc->cred =3D get_current_cred();
> +	put_net(fc->net_ns);
> +	fc->net_ns =3D net;

[Severity: Medium]
Can this bind fc->net_ns to a shared network namespace the caller is not
authorized to access?

runfd_share_nsfd() allows replacing c->ns->net_ns with a foreign network
namespace such as init_net, and runfd_check_namespaces() enforces
runfd_may_use_ns() on net_ns when spawning into the run.  Here,
fsconfig_set_run() checks only ns_capable(c->user_ns, CAP_SYS_ADMIN).

A task in an isolated net_ns with CAP_SYS_ADMIN in c->user_ns can open
nfs (FS_USERNS_DELEGATABLE), bind fc->net_ns, and set addr to
"fe80::1%<ifname>".  nfs_fs_context_parse_param() calls dev_get_by_name()
on fc->net_ns before mount_capable(), probing interfaces in that net_ns.

Checking net_eq(net, current->nsproxy->net_ns) ||
ns_capable(net->user_ns, CAP_SYS_ADMIN) on the captured net before
mutating fc, and returning -EPERM with put_net(net) on failure, would
match the runfd_may_use_ns() policy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D19

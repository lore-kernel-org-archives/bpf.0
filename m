Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643223;
	b=plqiHnvHBoRH8eYlSBa8s0Jc0EZdP65qYdP9O67Gw8eawVuNgd9i54xVw6r923zUQEF+
	 G5Bjzfy3Md1Zw742R6YcDY8f9dEENkqfF8VT/2QRUDDaO9nu5QIUYclJQmqDPf1Tdsq7O
	 bOtujJTy5vQBAdq7+jCeiq25Yb38sPvaVZEt8ImhsKJB8ppywRwcRwIXNKNZGJyn+CIBb
	 kSjcaSEE3WIe1JLwXc2+4hBp/pspQlLiuYnN6oeqhBpOyEP7iGTrIf3CkOb53adds0+Dl
	 +NZBCGInWKPT4ZcF1+2HyPi3xo7UiXj7PIOIWQJreWgyihtbNouoE3NOY4DQDdwmlFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W2V9lDD+lLJSZrJNWdadit33H7NxdLmGwIy8rw7BL3w=;
	b=0hPcqow5B9Etz/zu/WtbsqFrEyZzXTWKu+kIdSdudpMMAwWmsGHFwAnutorOPgExs992
	 Fg3rgtRKw4r+CYrJ7/AzKj40nWxCL081UuQ3odd3qmH3O1mefYMW1JITIpcaud3UcDFz5
	 jjejuJVgpaQweTfROJsrBxD4uEiL6c1p+5THjM75xFY/sr3FcRs8z2ZuZobWqDf07YNiD
	 Xskb59XEy8rgiSJ1KzfJtCsauT6riI323sBU8eQksIjUGlfMJS+V2BXP5xnoJzMmYlJBp
	 M2Gsm9sXFjJvio9ktD62tcPILh0K8hTjiwncFAy/ln7I1c0sdG2cEYeg1qJ7UzygKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="an7XK/Lb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB220606A31D;
	Mon,  7 Dec 2026 11:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an7XK/Lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72B81F00A12;
	Mon,  7 Dec 2026 11:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643223;
	bh=W2V9lDD+lLJSZrJNWdadit33H7NxdLmGwIy8rw7BL3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=an7XK/Lb5gwvqDTfYIowGBSwQdBzMeLJbeSs491a+GDL7ZLBX3ZTDTqyq+dBAfPxC
	 /KyBpXzxp8hrBeJQdib1rUhH+EKniLla7Pof8DvoLK8ZVxD0dJg80H5r1PFB94JGPE
	 WPVxQoatnjXwRMcnMMix74OmEHmA6VIZT1gk2+VIvZBHXk66SVx/Edfc+SzYsddVpM
	 9CFPdCMFnocEh4Z+8lpqYFCoeXcJZtaNF9ZmHNJmkmzxUjHliXu8mrj+rhtnsWB6k2
	 ZC5LZOhKZwhpaRbd/KfHa/MMdNELbe/2UbXKkycdwn9QHERHuov7wUh4azJh9NVJlA
	 9Rpntv0cVYj2Q==
Message-ID: <sashiko-outbox-253911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 22/29] fs: Support FSCONFIG_SET_RUNFD in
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
In-Reply-To: <20261207044042.3902629-23-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-23-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:33:40 +0000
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
- [Medium] fs: missing security_namespace_use() in fsconfig_set_run()
- [Medium] fs: missing ns->net_ns authorization check in
  fsconfig_set_run()
- [Medium] fs: run-bound ramfs and tmpfs roots inherit unmapped manager
  fsuid/fsgid
--

commit 168145c4d3c2f57073cb472b8f88aa2a662e13e0
Author: Jarkko Sakkinen <jarkko@kernel.org>

fs: Support FSCONFIG_SET_RUNFD in fsconfig()

This commit adds FSCONFIG_SET_RUNFD and the ->set_ns() fs_context
operation so callers with CAP_SYS_ADMIN in a run's user namespace can bind
a newly opened fs_context to that run, opting tmpfs, ramfs, and devpts
into FS_RUNFD_MOUNT.

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index 70024870fefa2..309fe43d3e834 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c
> @@ -41,6 +46,68 @@ static inline const char *fetch_message_locked(struct =
fc_log *log, size_t len,
>  	return p;
>  }
> =20
> +static int fsconfig_set_run(struct fs_context *fc, struct fs_parameter *=
param)
> +{
> +	struct nsproxy *ns __free(put_nsproxy) =3D
> +		runfd_get_nsproxy(param->file);
> +	struct user_namespace *user_ns;
> +	int ret;
> +
> +	if (!ns)
> +		return -EINVAL;
> +
> +	user_ns =3D ns->mnt_ns->user_ns;
> +	if (!ns_capable(user_ns, CAP_SYS_ADMIN))
> +		return -EPERM;
> +	if (!(fc->fs_type->fs_flags &
> +	      (FS_RUNFD_MOUNT | FS_USERNS_DELEGATABLE)))
> +		return -EOPNOTSUPP;

[ ... ]

> +	put_cred(fc->cred);
> +	fc->cred =3D get_current_cred();
> +	put_net(fc->net_ns);
> +	fc->net_ns =3D get_net(ns->net_ns);

[Severity: Medium]
Should fsconfig_set_run() check that the caller is authorized to use
ns->net_ns before assigning it to fc->net_ns?

runfd_share_nsfd() allows a run to hold a network namespace (such as
init_net) owned by a different user namespace than ns->mnt_ns->user_ns.
Unlike runfd_check_namespaces(), fsconfig_set_run() only checks
CAP_SYS_ADMIN in ns->mnt_ns->user_ns.

An isolated task with CAP_SYS_ADMIN in the run's user namespace can bind
an nfs context (FS_USERNS_DELEGATABLE, NULL ->set_ns) to that run and
pass addr=3Dfe80::1%ifname to fsconfig().

nfs_fs_context_parse_param() -> rpc_pton() -> dev_get_by_name() then
probes whether ifname exists in the foreign network namespace before
FSCONFIG_CMD_CREATE checks mount_capable(fc).

Checking net_eq(ns->net_ns, current->nsproxy->net_ns) ||
ns_capable(ns->net_ns->user_ns, CAP_SYS_ADMIN) would close this gap.

> +	put_user_ns(fc->user_ns);
> +	fc->user_ns =3D get_user_ns(user_ns);
> +
> +	fc->run_bound =3D true;
> +	fc->run_mnt_id =3D ns->mnt_ns->ns.ns_id;
> +
> +	ret =3D fc->fs_type->init_fs_context(fc);
> +	if (ret < 0)
> +		goto err;
> +	fc->need_free =3D true;
> +
> +	if (fc->ops->set_ns) {
> +		ret =3D fc->ops->set_ns(fc, ns);

[Severity: Medium]
Does fsconfig_set_run() bypass security_namespace_use() when binding the
context to the run's foreign namespaces?

runfd_share_nsfd() and runfd_check_namespace_use() call
security_namespace_use() for every namespace in the run that current does
not already belong to.  Here, fc is bound to the run's user_ns, net_ns,
mnt_ns identity, and any namespaces consumed by ->set_ns() without
invoking that hook.

A process confined by a Landlock ruleset denying
LANDLOCK_PERMISSION_NAMESPACE_USE (or a BPF LSM namespace_use policy) can
therefore attach an fs_context to those foreign namespaces even though
setns() and CLONE_INTO_RUNFD would block it.

[ ... ]

> diff --git a/fs/ramfs/inode.c b/fs/ramfs/inode.c
> index ef91b933d4e61..f4b7c9ee2325b 100644
> --- a/fs/ramfs/inode.c
> +++ b/fs/ramfs/inode.c
> @@ -319,7 +319,7 @@ static struct file_system_type ramfs_fs_type =3D {
>  	.init_fs_context =3D ramfs_init_fs_context,
>  	.parameters	=3D ramfs_fs_parameters,
>  	.kill_sb	=3D ramfs_kill_sb,
> -	.fs_flags	=3D FS_USERNS_MOUNT,
> +	.fs_flags	=3D FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
>  };

[Severity: Medium]
Can a run-bound ramfs or tmpfs root end up owned by an unmapped UID/GID
from the external manager?

mknod_ptmx() in devpts handles fc->run_bound by preferring the run's
mapped root UID/GID, because the manager's fsuid/fsgid may not be mapped
in sb->s_user_ns.  ramfs_fill_super() does not do this and still assigns
current_fsuid()/current_fsgid() with mode 0755 and no uid=3D/gid=3D options.

When the manager's fsuid/fsgid is outside the run's ID map, container root
fails capable_wrt_inode_uidgid() and chown_ok(), leaving the ramfs root
(and !CONFIG_SHMEM tmpfs, which shares ramfs_init_fs_context())
unwritable, un-chownable, and un-chmodable from inside the run.

shmem_init_fs_context() in mm/shmem.c has the same default for
CONFIG_SHMEM tmpfs: without explicit uid=3D/gid=3D options, the root inheri=
ts
an unmapped manager UID/GID and cannot be chowned or chmoded from inside
the run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D22

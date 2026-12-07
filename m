Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630645;
	b=MydmBFYTv0/m4BDwkhcF1k8RbBzdzDapk45lhBlIaFklNQMGB7kZx+M33zWjRMOGX5eU
	 WHyUG0kDkSUIEHyZ+0h4p+Xr5vBA99OD9qv5iM7MjyQkeSgvDpk3J+mHu723jVUudmH/0
	 0qZgExtDWXR0R+CFIGc+k+8AMkEQSCzXSkaqRtbQW0oHgsjozGuHMmipXzGRSm26Xq7En
	 klnfZAjjk9o4AX2rhl0fKPEyM4fxTlG/BGHItSe/nXDyEnbi+e8cai2UJq1rPY0HlOYDC
	 cvt4igjShgcx/GGDGtjBaESEFY2bF8ehOGDfyYaWFLla27Q1vl8i+DPWou0GPNGlsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NDNHTP5MQjpZTS0rLEwfp8uYNKp2WCAhqjZ5m4Z2KPA=;
	b=wwAwepNYXssqMV0vrgkgkrLKyq2FkfbwhYLWzhF6V0sWsCOXgG5IU5ZI536tDpUHjw/Z
	 /IgIWLB9Kx520uRrVq6jbKIxoM+7FiTwdecnA1zA3RZwkj/kM7YMY1UaEjGcQx1p3wGIG
	 LQzKU8njRsESezvsinIE5n7Loafm4Sn4PUyKEOgpm4T3V3bS9PMFAPRKuTiYjyFl3/Pg4
	 jV5akXWXeT8Dv9esf5N7KbJrVaD4dhME6jnFdOeNyFzgT3AZlFZNtEmdPF3gNrKhSsh6f
	 FVjDRjwDtKpb6vY6cF0w0GFr281oLkMX1MwGo19xLksJkBA8XuApUIW38JUlmQoQIrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzvAgMyL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8535E606A330;
	Mon,  7 Dec 2026 08:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzvAgMyL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9A51F00A07;
	Mon,  7 Dec 2026 08:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630645;
	bh=NDNHTP5MQjpZTS0rLEwfp8uYNKp2WCAhqjZ5m4Z2KPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzvAgMyL/nzhtSBDEYUXPnNHzXNACnqa4GxSc+bZ1V/4CLT0TKTogTMKg/i9W2tvA
	 5fdFVqZuA4Rnlu8dxZKrZGZGNtGTxZt4/yTcYDO84L8GNJicQhEem88KvXOFI8dfQc
	 LB1PB2LXBRdBr8VnL/fT4Us9VhVWpHaT/8Gg/Skt/TEhuSAlPzgSnoxOi+vZWsJNoM
	 nuP9eRwgLRxABWofJLF7fneEmF1QHAcPOqz6C9B4FiJqA32ZCzqQCwGAKPdnR9Gczw
	 SmHsZDGX17ypT3R6jWLiKt9/VOEv6HozO0KUmaIu/qrwhSjReY8qs6m7fQgxsG75+F
	 XuHBl8PAqQlug==
Message-ID: <sashiko-outbox-253533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 12/29] landlock: Use the common namespace use
 hook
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
In-Reply-To: <20261207044042.3902629-13-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-13-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:04:02 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] landlock: move_mount_mntns() misses security_namespace_use()
  check
- [High] landlock: fsconfig_set_run() bypasses namespace_use hook
- [Low] landlock: hook_namespace_use() reports enter for non-entry paths
- [Low] landlock: stale hook_namespace_install() comments after rename
--

commit 4c91d6e5a3399b9a4de33863202791356039b863
Author: Jarkko Sakkinen <jarkko@kernel.org>

landlock: Use the common namespace use hook

This commit moves Landlock's namespace enforcement from the
namespace_install LSM hook to the common namespace_use hook and updates
the related comments.

> diff --git a/security/landlock/ns.c b/security/landlock/ns.c
> index 3d443599b16f4..44999f21e1637 100644
> --- a/security/landlock/ns.c
> +++ b/security/landlock/ns.c

[ ... ]

> @@ -135,15 +132,14 @@ static int hook_namespace_init(struct ns_common *co=
nst ns)
>  	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_CREATE);
>  }
> =20
> -static int hook_namespace_install(const struct nsset *const nsset,
> -				  struct ns_common *const ns)
> +static int hook_namespace_use(struct ns_common *const ns)
>  {
>  	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
>  }

[Severity: Low]
Should hook_namespace_use() still report LANDLOCK_REQUEST_NAMESPACE_ENTER
for non-entry callers?

landlock_audit_denial() and trace_landlock_deny_permission_namespace()
both emit namespace_op=3Denter for LANDLOCK_REQUEST_NAMESPACE_ENTER, even
when a denial comes from a non-setns() path such as RUNFD_SHARE_NSFD.

Documentation/admin-guide/LSM/landlock.rst and
Documentation/trace/events-landlock.rst still define namespace_op=3Denter as
specific to setns(2).  Either the docs should be updated to cover all
namespace_use denials, or non-entry paths should report a distinct op.

> =20
>  static struct security_hook_list landlock_hooks[] __ro_after_init =3D {
>  	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
> -	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
> +	LSM_HOOK_INIT(namespace_use, hook_namespace_use),
>  };

[Severity: High]
Does move_mount_mntns() bypass hook_namespace_use() when operating on an
existing mount namespace fd?

In fs/namespace.c, move_mount_mntns() checks ns_capable() on the target
mount namespace without calling security_namespace_use(ns).  A confined
process denying CLONE_NEWNS can attach mounts into that namespace via
MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE when handled_access_fs is unset.

Even with handled_access_fs set, move_mount_mntns() runs mnt_ns_get_root()
and filename_lookup() inside the forbidden namespace before
security_move_mount() runs.  Calling security_namespace_use(ns) before
mnt_ns_get_root() would close this bypass.

[Severity: High]
Can fsconfig(FSCONFIG_SET_RUNFD) also bypass hook_namespace_use()?

In fs/fsopen.c, fsconfig_set_run() checks only ns_capable() before
rebinding fc->net_ns and fc->user_ns and calling fc->ops->set_ns(), where
proc_set_ns() and mqueue_set_ns() rebind PID, IPC, and user namespaces.
None of those paths invoke security_namespace_use().

An unprivileged confined task with a run fd can call fsopen("mqueue", 0),
fsconfig(FSCONFIG_SET_RUNFD), and fsconfig(FSCONFIG_CMD_CREATE) to attach
to a superblock in denied namespaces, and mount it via fsmount() when
CLONE_NEWNS is allowed.

Calling security_namespace_use() for each foreign namespace bound in
fsconfig_set_run() and the ->set_ns() callbacks would prevent this bypass.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/s=
elftests/landlock/ns_test.c
> index 52206ad94ecad..8baced1cd794b 100644
> --- a/tools/testing/selftests/landlock/ns_test.c
> +++ b/tools/testing/selftests/landlock/ns_test.c
> @@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
>  }
> =20
>  /*
> - * setns exercises the namespace install path: validate_ns() ->
> - * security_namespace_install() -> hook_namespace_install().  This is a
> - * different LSM hook than creation, so it must be tested separately for=
 each
> - * type.
> + * setns exercises the common namespace use hook via
> + * security_namespace_install().  This is a different LSM hook than crea=
tion,
> + * so it must be tested separately for each type.

[Severity: Low]
There is a second comment in tools/testing/selftests/landlock/ns_test.c
above TEST_F(setns_cross_process, setns) that still refers to the removed
hook_namespace_install().  In security/landlock/ns.c, the @ns kernel-doc
line for check_ns_type() also still says "allocated or installed".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D12

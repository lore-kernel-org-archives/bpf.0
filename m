Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646580;
	b=5bUaU5EuCo3QdFI1hNV16wPTeE/d4QJld9YBzIDGsz8foNP7LYnG5z73T2MFZWziSp5D
	 a8u+DGTd6gPIg38Y9O+0a2OqEKllXG9u2IeLtTF+2urqGArthruR7y7JPsC57pcWIjLfc
	 4Lsia3ZkxvPyYdZ79o6UDCieJ5fCoRd5mdpHgNVCYAGs2CJ9tDjMDE+mY4JvCdE9OAWr0
	 ZSm/ogQ5oVmBgHOqXmUx0dRamz/jfzpIFACEhm0tyaFweu6BvYg7AjRGn4UCoOhFIG2sw
	 MK9+71u2MHleIcVpMdxc1CxPPeG2Vk6EvWyvhbsFZ+VT1xsEsxUUQc5zTFk6gONsj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3XbdkZN6GXDSxszx5uf8rSohtVn8+q5AGcsmjh9tnhY=;
	b=sQaPr7r/zb7scb+KNcUTpm2agH6DjeaxMvaV9GrU25YLbQIljAn6dy0O0iiqH3Scun4o
	 Krn5yAmMkG6c6jRJAWtnpc10NQ7DxOM67Z9Z/+v+3EJOykC3gvy66XDr1I7dLQvSNxheN
	 4Z5uf9pRVQmV4NlXfTdttjJYO5qHi4EFGU94ofQM9+WKKe/lOj+ex9ZjXs1DDzsxoPsa7
	 kwn6GoBzNF9REQPP3Vj5Y/61O1hyQwHRzamivq83uBB79QyRLrAfa8GhkuaRkIKMjbIIl
	 uhN0PM4ad7p8QF9JJuvjuNnAQxpHu2aCWPwBTxhn2zkDZPXNBHR8kX8E/eCaxLz2knw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS8t0ssE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C83606A31D;
	Mon,  7 Dec 2026 12:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS8t0ssE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71171F0093B;
	Mon,  7 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646579;
	bh=3XbdkZN6GXDSxszx5uf8rSohtVn8+q5AGcsmjh9tnhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bS8t0ssE520aQO1bartwtPofv6cR+tJKHcyKNkocz77zUFmLpyMiRFjwGPK1Lu9pm
	 Vi7HtpcNEBRELPh3RFYyeLf4BebwAp2/+LqhSXwD0UHZzhfCGVRxPtfMwANydCZual
	 La4qp+uob9FfYP35ClGf6Tw97+1uEUsQFUXtN/M85VGBuP/7ISfIhPBNe+I3AWuQer
	 N+/j1cKigmz+qNHJ2UDOvmgvc23l4paDOCAh7+Ynf5T9aLdIxGDms6NA+UQtEk4O05
	 1+hQ7uNFpvs864Rfe/7ONhRCG5ilSK6dksJrTu3QRlu+zYH2cfCnVYS3JQeApT7YeN
	 gRbvAU4YtjEhw==
Message-ID: <sashiko-outbox-254017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 25/29] security: Mediate run creation and entry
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
In-Reply-To: <20261207044042.3902629-26-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-26-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:29:36 +0000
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
- [Medium] security: struct run is private to kernel/runfd.c and opaque
  to LSMs
- [Medium] security: missing runfd_free LSM teardown hook paired with
  runfd_alloc
- [Medium] security: missing LSM mediation in runfd_get_nsfd() and
  fsconfig_set_run()
- [Low] runfd: redundant runfd_free() split from runfd_put() in
  runfd_create()
--

commit 81c81d6eb738c8f0930f04b877c7202650dfc5ac
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Mediate run creation and entry

This commit adds the runfd_alloc and runfd_clone LSM hooks to mediate
run creation in runfd_create() and process spawning into a run in
runfd_prepare_fork(), and registers them for BPF LSM programs.

> diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
> index 8ab37fead9063..7382031c59960 100644
> --- a/include/linux/lsm_hook_defs.h
> +++ b/include/linux/lsm_hook_defs.h
> @@ -481,3 +481,8 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_de=
vice *bdev)
>  LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bd=
ev)
>  LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
>  	 enum lsm_integrity_type type, const void *value, size_t size)
> +
> +#ifdef CONFIG_RUNFD
> +LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
> +LSM_HOOK(int, 0, runfd_clone, struct run *run)
> +#endif /* CONFIG_RUNFD */

[Severity: Medium]
Should struct run or read-only accessors for it be exposed in a public
header such as include/linux/runfd.h?

struct run is currently private to kernel/runfd.c with no LSM security
blob, and include/linux/security.h only forward-declares it.  In-kernel
LSMs therefore receive an opaque pointer and cannot inspect the run's
namespaces, flags, or state, limiting these hooks to BPF LSM programs.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 6758bf7ce2804..fa36995687be1 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -98,11 +98,8 @@ struct run {
>  	enum runfd_state	state;
>  };
> =20
> -static void runfd_put(struct run *c)
> +static void runfd_free(struct run *c)
>  {
> -	if (!c || !refcount_dec_and_test(&c->usage))
> -		return;
> -
>  	if (c->ns)
>  		put_nsproxy(c->ns);
>  	if (c->init_pid)
> @@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
>  	kfree(c);
>  }
> =20
> +static void runfd_put(struct run *c)
> +{
> +	if (!c || !refcount_dec_and_test(&c->usage))
> +		return;
> +
> +	runfd_free(c);
> +}

[Severity: Medium]
Is a paired runfd_free LSM hook needed here when a run is torn down?

Because struct run has no security blob or BPF local storage, a BPF LSM
policy that tracks per-run state in a map from runfd_alloc to enforce
decisions in runfd_clone gets no notification when runfd_put() frees the
run (including if anon_inode_getfd() fails in sys_runfd()).

That leaks map entries and causes stale policy aliasing when the slab
reuses the freed struct run address, similar to the gap addressed for
namespaces in commit "security: Call namespace_free hook without a
security blob".

[ ... ]

> @@ -625,10 +630,14 @@ static struct run *runfd_create(unsigned int flags)
>  	c->ns =3D ns;
>  	nsproxy_ns_active_get(ns);
> =20
> +	ret =3D security_runfd_alloc(c, flags);
> +	if (ret < 0)
> +		goto err_free;
> +
>  	return c;
> =20
> -err_put:
> -	runfd_put(c);
> +err_free:
> +	runfd_free(c);
>  	return ERR_PTR(ret);
>  }

[Severity: Low]
Why is runfd_free() split out of runfd_put() for runfd_create()'s error
paths?

runfd_create() sets c->usage to 1 before any error path, and runfd_put()
only decrements it to zero and calls runfd_free().  Without a
security_runfd_free() call in runfd_put() to skip on failure, the split
has no behavioral effect and is not mentioned in the commit message.

[ ... ]

> @@ -820,6 +829,10 @@ int runfd_prepare_fork(struct kernel_clone_args *arg=
s)
>  	if (ret)
>  		goto err_forking;
> =20
> +	ret =3D security_runfd_clone(run);
> +	if (ret)
> +		goto err_forking;
> +
>  	args->run_file =3D no_free_ptr(file);
>  	args->nsproxy =3D run->ns;
>  	args->user_ns =3D run->user_ns;

[Severity: Medium]
Can a caller denied by security_runfd_clone() bypass it via
ioctl(RUNFD_GET_NSFD) and setns()?

runfd_get_nsfd() returns nsfs descriptors for the run's namespaces via
open_namespace() without calling any runfd hook or
security_namespace_use().  A caller with CAP_SYS_ADMIN in run->user_ns
can extract them and enter the run via setns() or alter ID maps.

Similarly, fsconfig_set_run() binds an fs_context to the run's
namespaces (and via fc->ops->set_ns() to proc's pid_ns or mqueue's
ipc_ns) without calling security_namespace_use() or a runfd hook.

move_mount_mntns() also attaches or clones mounts into a foreign mount
namespace without calling security_namespace_use(), bypassing Landlock
LANDLOCK_PERMISSION_NAMESPACE_USE policies that do not handle
filesystem access rights.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D25

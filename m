Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628340;
	b=Rppbu2kJlWdzllb5wm3ighBbAKqTfTcgEFIYyu+Vfgo3r9ixJarr05T43R5IOM+19LRO
	 5d72aBmJ+1/rP/uW6pc0czieSBRH/Hhx0mE/QUNrNr4EmPMe7nUYZWtgRtOOkKyMeMk93
	 tS5b71az496cMD5AwPMIaEXErrkBgNs8EDfAnnNFpT/lQYG/Xd/6fteO8lmcsBhhRB1Fn
	 Wmbj7oeXDyfpLHqeBbmVvf/70KfHebRUKgWh0KHd4mUXs4o6OIQ6pTMqun5ijLht5qUZg
	 lFOJZiZIpHTrjN4wZfPNyVXZb6HHLzFB01C6iYK2t5E64JiCSpWURDRJDwi2/OMx6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wAlKWmQgr0YHOJU/Auj7N3EoHFLErP55TCTQMpRVO9U=;
	b=tNTS2+pBFGTg4DZtNKeM/lnVSKv0plXpvuUvYj2I4VZHAGyaf0/ZLvVQi6ZOHY5cqF6a
	 i/v+OIflYoHRBb4Im66x9UufCI064QaWKm7WikXHQTjPAZ9uZLC9W3JZ1fRUv8mzerD94
	 erxxqp4/MedwyKuP3mnzF51YFSeHfDrbSeuTK035wB1gcT6gt918Y3KNw4L1snWDQll6m
	 KsvJmU9TpwO9VvxzaYrW0Gow8ExReuQ1beQpFGkalHmbl6M0B5qRusHYYJRD2N1YIJXtP
	 D0+GHWRgW3LZOAir2WpzuMlVU7F9X18CwF+q4jrVSf1Bp9H2E/59ddPjCGvzLBtDupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAwe8VvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AF6606A31D;
	Mon,  7 Dec 2026 07:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAwe8VvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7921D1F0093B;
	Mon,  7 Dec 2026 07:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628340;
	bh=wAlKWmQgr0YHOJU/Auj7N3EoHFLErP55TCTQMpRVO9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAwe8VvA7I4R6NRhDQ26YTdm2qsOmjm0Zuyomlp1GPaYicjhPCwORgeai6wCJGc9D
	 g0wUZ+yP0v7U2sd+RNZqZN5rJSkWDtPXR0um+NxPRx4oQocWjU6QlH9KbO/0YhU/OR
	 sWCUsfVrtKrgzckmWOIn4qJpTdVV2IKRzbUPQSGBLLNdIrmbyYfNb9IDghL/WWCNU8
	 ge4mnAvkyInXvpE7UwHQV3KYBtb2GD2LybcgQ/s7sXflx5h3DMolQJk1Ulz6bYLwOL
	 6Mp6Z1JP6448TB/bJL/iq8kQadxIiwjnVyYnCiITy4m+K2hd4b3mrR5EVwDZmDfONa
	 kTIE4JTi3pWUw==
Message-ID: <sashiko-outbox-253486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 10/29] nsproxy: Expose create_new_namespaces()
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
In-Reply-To: <20261207044042.3902629-11-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-11-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:25:37 +0000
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
- [Low] nsproxy: expose create_new_namespaces() without documenting API
  contracts
--

commit 1c289e7fe701fba4fc629451574ad60f75b9b765
Author: Jarkko Sakkinen <jarkko@kernel.org>

nsproxy: Expose create_new_namespaces()

This commit removes the static qualifier from create_new_namespaces() and
declares it in include/linux/nsproxy.h so external callers can allocate a
detached nsproxy.

> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 2dcf105e8ee2d..3c4161515c3cd 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c
> @@ -85,9 +85,9 @@ void deactivate_nsproxy(struct nsproxy *ns)
>   * Return the newly created nsproxy.  Do not attach this to the task,
>   * leave it to the caller to do proper locking and attach it to task.
>   */
> -static struct nsproxy *create_new_namespaces(u64 flags,
> -	struct task_struct *tsk, struct user_namespace *user_ns,
> -	struct fs_struct *new_fs)
> +struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
> +				      struct user_namespace *user_ns,
> +				      struct fs_struct *new_fs)
>  {
>  	struct nsproxy *new_nsp;
>  	int err;

[Severity: Low]
Should create_new_namespaces() get a kernel-doc comment documenting its
caller contracts now that it is exposed in include/linux/nsproxy.h?

The existing comment only mentions attaching to a task, yet the returned
nsproxy holds only passive namespace references.  Freeing it with
put_nsproxy() calls nsproxy_ns_active_put() and underflows active
refcounts; callers must use nsproxy_free() unless it was activated.

A few other preconditions are also undocumented: tsk must be current or an
unpublished child during fork, because create_new_namespaces() reads
tsk->nsproxy without task_lock() and copy_pid_ns() and copy_cgroup_ns()
inspect current directly.

Unlike copy_namespaces() and unshare_nsproxy_namespaces(), it omits the
ns_capable(user_ns, CAP_SYS_ADMIN) check (except inside copy_cgroup_ns())
and the CLONE_NEWIPC | CLONE_SYSVSEM check, and expects 64-bit clone flags.

Finally, when CLONE_NEWNS is set and new_fs is non-NULL, copy_mnt_ns()
modifies new_fs->root and new_fs->pwd without new_fs->lock, so new_fs must
be NULL or a private unshared fs_struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D10

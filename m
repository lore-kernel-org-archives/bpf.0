Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644955;
	b=uhdrUOnfsCdMBksib997IcYZQLOTrz3GC8mHk7DYQdM5tc7pP3ARhJPRis6n8S3h+TWz
	 g0oZ68MI/jW46dxKZclTo4UEaf66LFbQxdxM6WvYTGJG4mBJcX/7lEXABm9cs0LICYZSu
	 JHPXt9YP2887RaSEURZkliT/EfqeYS0uncRoAR7JAFDdV/A/M8v5JeDbH9dvAdH4uYSOQ
	 EQP2DYTCG3IcyTwgQUt7pBxQ2sYs9m1cK1Hq0FoESZF2qmGPQGXBVwWA+KNRI52Y2QedD
	 QB6tR875dFFMhgejNzR0N5Tc4GN0U5yBpvclGT+Myno/+jcdfpRiQhctnHK0y8kYKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hSop5Gya4DYJSCXj2Z4UMuU6plT23aj5GH+v/YFnOD0=;
	b=LnXXfcF+21huzayAkBBBpQD2WWtRTaENFciYO2AQeep72OYquqlFLhCQadToGNzY+LHK
	 4P5uBQaGNQgP+ESuhnzX+atYXEt79hCMAEHfd6xjW3AG9dDE0ZEz0AQwubi0iRurPq0eB
	 9sAw8neZzULof8NGReP6WB2SmKsQ1EUxBsTZKTPiYkNj0rBnaIaqt+t8Tx/cbP5eYOEGb
	 263TXaom3qjLLv49Ik+DVzFniaJ346pKIrgiyoQEAIn2TAoC4n2EKEEQ+vqmHFguGE1GK
	 P1Wek9AQyUH29Ysgu9ShPqlGCgHSAZk3sSumvSqt8oNlOASHREH3LgwpWXR0xdW/vNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MM9824Y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E2606A33C;
	Mon,  7 Dec 2026 12:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MM9824Y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EBAB1F0093B;
	Mon,  7 Dec 2026 12:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644954;
	bh=hSop5Gya4DYJSCXj2Z4UMuU6plT23aj5GH+v/YFnOD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MM9824Y2bhSVYDaxvzvLEgGyATvuEY/8GER/g2D+zUwH2OUpkBsu6FhxFdf3mlQkA
	 Nx1UbXbe81NEIiuinq4QBBvABbYxEc4MgAb3JUO74NXz+H7T6xE6wiVL8vFbQ9Ajh8
	 KkfXYCvDCEk/Bm4Cq8s8LuxgBktFHVNla7+0dZt7D3jG+y/B/6NrN2pY1eYrw9LjZq
	 v8udArHXH2HZhoLGJoUwAm6aiNgrOwfRuqk+FZajlJkL8jCG5ot5rYt2YFJy9SVXC9
	 F89GxX9uNc7U/Y6N9VCWOfu/iMYb5NFl5d6B5bsLzBTnzji67LN+gFIrDtvG1irG7S
	 Gxg2SHxKcuM6w==
Message-ID: <sashiko-outbox-253966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 24/29] ipc/mqueue: Implement ->set_ns()
 fs_context operation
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
In-Reply-To: <20261207044042.3902629-25-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-25-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:02:29 +0000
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
- [High] ipc/mqueue: mqueue_set_ns() omits security_namespace_use()
  check
--

commit 4ff0d9eba6f2039643026917b7f92669193c4c3d
Author: Jarkko Sakkinen <jarkko@kernel.org>

ipc/mqueue: Implement ->set_ns() fs_context operation

This commit implements mqueue_set_ns() to switch ctx->ipc_ns and
fc->user_ns to a target run's IPC namespace, skips capturing the caller's
IPC namespace during reconfiguration, and marks mqueue with
FS_RUNFD_MOUNT.

> diff --git a/ipc/mqueue.c b/ipc/mqueue.c
> index 322c3dd98c447..b9856d7c80f6b 100644
> --- a/ipc/mqueue.c
> +++ b/ipc/mqueue.c
> @@ -400,6 +400,17 @@ static struct inode *mqueue_get_inode(struct super_b=
lock *sb,
>  	return ERR_PTR(ret);
>  }
> =20
> +static int mqueue_set_ns(struct fs_context *fc, struct nsproxy *ns)
> +{
> +	struct mqueue_fs_context *ctx =3D fc->fs_private;
> +
> +	put_ipc_ns(ctx->ipc_ns);
> +	ctx->ipc_ns =3D get_ipc_ns(ns->ipc_ns);
> +	put_user_ns(fc->user_ns);
> +	fc->user_ns =3D get_user_ns(ctx->ipc_ns->user_ns);
> +	return 0;
> +}

[Severity: High]
Should mqueue_set_ns() call security_namespace_use(to_ns_common(ns->ipc_ns))
when ns->ipc_ns differs from current->nsproxy->ipc_ns?

fsconfig_set_run() only checks ns_capable(fc->user_ns, CAP_SYS_ADMIN) and
does not invoke security_namespace_use() on the target IPC namespace.

A confined process holding a run_fd for a foreign IPC namespace can mount
its mqueue superblock via fsopen("mqueue", 0), fsconfig(FSCONFIG_SET_RUNFD),
fsconfig(FSCONFIG_CMD_CREATE), and fsmount().

Operating on the returned mount fd with openat() and unlinkat() gives full
POSIX message queue access in that namespace, bypassing Landlock
LANDLOCK_PERMISSION_NAMESPACE_USE and BPF LSM namespace_use policies that
deny CLONE_NEWIPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D24

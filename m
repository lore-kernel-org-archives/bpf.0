Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634739;
	b=XWjqgXaYqLWm3dv+CGRL/2iMxaHXg2qjVxBDk9mBBoLwsUJVFGy612dXp2rl72k/0282
	 3jPYxu3llCDYe4OVrgCVdkEhA3aHF3fskYkIeuWog52IRyPt3OSkWC3uBRTJ6ndHR31n2
	 x8s+pZWwGUOlClfQimsjK9HjXJQu7V9Z//gEJKfQLMUuJPh1H2+djoVJ8/8xwPPr6jSr2
	 2UXcFq5952QiTObdQQp7/Yk3VLPHzGvot1UdFSCWQoG4vVEPompR155A85FQ5ES0gAA+f
	 BR3s2bMC883L5O8Zmi8W0627rxge61gKAJSfQIxe19x5mINausLebudZZ8dbimdkVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0JVddoBKB8lMrx2DSrHvLboYmnuH3wJhUftBCekWEKc=;
	b=NFouwIKt+suxyd37sT3/yPB36eHt/KhagPllw8iHpfmAZIbdQ0MvkrOAw9fBYQotZHu/
	 ANgMnILsETY1RNSM/sTJJDuh+rVAurHaK/U5CxMiTiuP4B2suBnqZ8Tm5yFngnkMB5lXi
	 WF0ZzCJdJxd6HHbkDSK0Je/yeaEwmkt1bNb9chYgU8/hLRDNIr8pF3PUj7TxVqBaoQOOJ
	 m7S1gQJfa0oDpnmjjRGy+5lLEgjHHPJyEKiA6fmrRAA6jqZRXUlFMc3jB4EWtVKj9Vh5Y
	 6o4ww7/KGZ9Qf7bkRGwAZy7WPSwkHN/vnaAuNVP08Bqxu25CUtrFjz6/k8VeCj1fX9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax9eQGGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBE606A31D;
	Mon,  7 Dec 2026 09:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax9eQGGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E205C1F00A14;
	Mon,  7 Dec 2026 09:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634739;
	bh=0JVddoBKB8lMrx2DSrHvLboYmnuH3wJhUftBCekWEKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ax9eQGGgW+daLjG02xglVmBmEtRmru4YpcmYTP2FJiJb7msOeq6Hhwl2EphGQC0gZ
	 E7ve1M5amX666s7xIvmskd0mxqwIxWuOZd2PeEIYmJ7gbQMLPpTYaYV8kqTORrffap
	 HChkKZUbyuVVXnw3reX4pTBizhj8WCFfzj/Uogwq30fwJFNmV9PS3QfUGFITajzBHQ
	 d+tkRm6Mn5AcdUjeC+EjjCzYsO8qrs72MMCRV+B1v8tHBr5+OMnbddlCqQIix3y3WJ
	 3Y+Ov1lYueKY+btVv+bFBmEHTqR91dQL4yTnHOulFdAh4wJULto3Rgop56PD3wxrgI
	 sEPQLz9vtmV3g==
Message-ID: <sashiko-outbox-253665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 16/29] runfd: Add runfd() system call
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
In-Reply-To: <20261207044042.3902629-17-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-17-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:12:16 +0000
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
- [Medium] runfd: runfd_create() unconditionally allocates replaceable
  namespaces upfront
- [Low] runfd: missing GFP_KERNEL_ACCOUNT for struct run in
  runfd_create()
--

commit 6a341150e27f5a6dfc5325543f722d636326559f
Author: Jarkko Sakkinen <jarkko@kernel.org>

runfd: Add runfd() system call

This commit adds the runfd() system call, which allocates a struct run
with a fresh user namespace and new mount, PID, UTS, IPC, network,
cgroup, and time namespaces, and returns an anonymous-inode file
descriptor.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 395af2a117e16..c74b7e8e270c3 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -190,3 +190,111 @@ void runfd_exit(struct pid_namespace *pid_ns, struc=
t task_struct *tsk)

[ ... ]

> +static struct run *runfd_create(unsigned int flags)
> +{
> +	u64 clone_flags =3D CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
> +			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
> +			  CLONE_NEWNET |
> +			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);

[Severity: Medium]
Should runfd() allow callers to opt out of allocating replaceable
namespaces (cgroup, UTS, IPC, network, time) upfront?

Unconditionally setting all five flags in clone_flags charges each
ucount quota before RUNFD_SHARE_NSFD (from commit "runfd: Add
RUNFD_SHARE_NSFD ioctl") can replace them.  If user.max_net_namespaces is
0, copy_net_ns() fails with -ENOSPC even for a host-networked run.

Similarly, a Landlock domain that denies creating any one of these
namespace types rejects runfd() with -EPERM in hook_namespace_init(),
even when the caller intends to stay in its current namespace.

Even when permitted, shared-namespace runs allocate throwaway net and IPC
namespaces only to drop them into cleanup_net() and free_ipc, where
rcu_barrier() delays dec_net_namespaces() so bursts can spuriously hit
-ENOSPC.  Opt-in flags to inherit them would keep flags =3D=3D 0 isolated.

> +	struct user_namespace *user_ns;
> +	struct nsproxy *ns;
> +	struct run *c;
> +	int ret;
> +
> +	c =3D kzalloc_obj(*c, GFP_KERNEL);

[Severity: Low]
Should struct run be allocated with GFP_KERNEL_ACCOUNT?  The companion
namespace objects allocated immediately below (nsproxy, user_namespace,
and the new namespaces) are all accounted to the caller's memcg, leaving
struct run unaccounted per open runfd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D16

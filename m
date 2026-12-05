Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443792;
	b=rYQoRELLezTIhLVGsRKx/boKuVFt8FiSI2JRkqeOVqZOK4ZnYd6qPQ38xXMGKnQBrZuE
	 vafJ2G0DL7QwE/SjfDpa3bt4FMH9gFqIS3tX8jzJ/uIDkGTRF9BJbXYswQaqZ5HLSldBp
	 V7cmyI0yZ5GquQqXqWyFwlfaJ2q/i/KlpgtB8SZZ5t1EVQLYsrLuIbrRGgmrcsPsWuy5A
	 o5w6EGqT8xj3OswlBJtVqcr0+iL+KOSumMew4yCSq3OFSFO7OXO6e3INYCvY3h7JC3/cp
	 hcEfoXXUzJWQ1m2DuMAZeMMCwM6rf48G6FpGZaU0gB5KltBYZun8L3QNVsHtbZ712hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nS72HqmWuOHcNIChopvh+UB4TGThXyl9DqTr9jaDQKU=;
	b=ZagQfAAyp56E4ge0nXS/nuHU6YoxyFd8CYak+Zphcho/gJLbaU3hzgEHFC5vfJ9jwXSf
	 B3Dpd/j1iHzf9+lZBBV/Qs5oIkLOPzFV/g5u7YcSkQ6daB/KF9cYK/Wytx7axW+R2eR1g
	 P/6V8d0DxalEM1mguj5dqfBChHmA6s+o2HNAeTU/2aibX15U5uDKENsbyNfXE7+0QztK6
	 VLwUpN85sA9pYzhfGEvMrMIgPUlGhIz+UEPV5FyF8zPkMqX3E7YWLnnXIZci16WJzdPyf
	 3hSLNURIkQgWWu9Isyq0u8bAtpz4KBL6OI/xWwd/7HmOV6BiWXTRFVo18wCMmL8q2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGb8U9QR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1107B606A33A;
	Sat,  5 Dec 2026 04:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGb8U9QR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78D11F00A07;
	Sat,  5 Dec 2026 04:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443791;
	bh=nS72HqmWuOHcNIChopvh+UB4TGThXyl9DqTr9jaDQKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aGb8U9QRkElPHHEGLCPYMQ1dy1bBs92Gbq7w3WTL6YCXW0tyzA8u1fQiU3Qge9Pa1
	 QVORd6nHwV5myVYvKEFKOtVk2HbrQfzPun3JxxRKvCaKkj85XR+55+f8eyYV+yWsxQ
	 /bZAoerQ33Tg0u87whwzRxhvEWSkjydHPQVOwiqfNObuP7ckICVhGU7ZIpz9la1cr3
	 d5m9QkcLHbuTXVsRj0uNrWsxE2k0SxnDGrU1u+/YzhxJGH50Ii3oGwCxon94MP9pgn
	 FSMhjmmeC98DUqlD4lyShTq69KilLBYq8KzUZZZUCisiflg+8h98JiYL1I2EgAJer8
	 XCmes091KCruw==
Message-ID: <sashiko-outbox-251055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 22/28] security: Add run LSM hooks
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
In-Reply-To: <20261205032633.1702772-23-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-23-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:09:48 +0000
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
- [Medium] runfd: security_runfd_share() called unlocked before
  RUNFD_INIT check
- [Medium] security: missing runfd LSM hooks in fsconfig_set_run() and
  runfd_get_nsfd()
- [Medium] runfd: missing release-acquire ordering before
  security_runfd_kill()
- [Low] security: lbs_runfd is inconsistently guarded with CONFIG_RUNFD
--

commit 2754d34d973b3ec1aa8ac75b9845bfd1828fbbc7
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Add run LSM hooks

This commit adds lbs_runfd blob management and five LSM hooks
(runfd_alloc, runfd_free, runfd_share, runfd_clone, and runfd_kill) to
mediate run creation, teardown, namespace sharing, process entry, and
run-wide signal delivery.

> diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
> index 005a350681c33..e2ec296712695 100644
> --- a/include/linux/lsm_hook_defs.h
> +++ b/include/linux/lsm_hook_defs.h
> @@ -480,3 +480,11 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_d=
evice *bdev)
>  LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bd=
ev)
>  LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
>  	 enum lsm_integrity_type type, const void *value, size_t size)
> +
> +#ifdef CONFIG_RUNFD
> +LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
> +LSM_HOOK(void, LSM_RET_VOID, runfd_free, struct run *run)
> +LSM_HOOK(int, 0, runfd_share, struct run *run, struct ns_common *ns)
> +LSM_HOOK(int, 0, runfd_clone, struct run *run)
> +LSM_HOOK(int, 0, runfd_kill, struct run *run, int sig)
> +#endif /* CONFIG_RUNFD */

[Severity: Medium]
Should this hook set also cover fsconfig(FSCONFIG_SET_RUN) and
ioctl(RUNFD_GET_NSFD)?

vfs_fsconfig_locked() dispatches FSCONFIG_SET_RUN directly to
fsconfig_set_run(), bypassing vfs_parse_fs_param() and
security_fs_context_parse_param().  A caller holding a run_fd can bind an
fs_context to the run's user, net, mount, PID, or IPC namespaces and
instantiate superblocks via FSCONFIG_CMD_CREATE without hitting any
per-run run->security policy or Landlock namespace-use restriction.

Likewise, runfd_get_nsfd() returns an nsfs descriptor for any member
namespace via open_namespace() without a runfd hook.  Since
security_file_ioctl() and security_file_open() do not receive struct run,
a caller can bypass a runfd_clone denial by extracting the namespace fds
and entering them with setns(), or by modifying run->user_ns via
NS_SET_IDMAP or run->ns->mnt_ns via move_mount(MOVE_MOUNT_T_MNTNS).

> diff --git a/include/linux/lsm_hooks.h b/include/linux/lsm_hooks.h
> index 13621e9e233e6..b4134b5a6ac79 100644
> --- a/include/linux/lsm_hooks.h
> +++ b/include/linux/lsm_hooks.h
> @@ -121,6 +121,9 @@ struct lsm_blob_sizes {
>  	unsigned int lbs_bpf_map;
>  	unsigned int lbs_bpf_prog;
>  	unsigned int lbs_bpf_token;
> +#ifdef CONFIG_RUNFD
> +	unsigned int lbs_runfd;
> +#endif
>  };

[Severity: Low]
Could lbs_runfd be defined unconditionally here and in security/lsm_init.c
(lsm_prepare() and security_init())?

All other optional subsystem blob sizes in struct lsm_blob_sizes (such as
lbs_ib, lbs_key, lbs_perf_event, and lbs_bpf_*) are unconditional so LSMs
can initialize their blob size tables without adding CONFIG_RUNFD guards.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 6296b2eab12fa..843f7f52fa955 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> @@ -174,6 +182,10 @@ static long runfd_share_nsfd(struct run *c, unsigned=
 long arg)
>  	if (!runfd_may_use_ns(ns))
>  		return -EPERM;
> =20
> +	ret =3D security_runfd_share(c, ns);
> +	if (ret)
> +		return ret;
> +
>  	scoped_guard(spinlock, &c->lock) {
>  		if (c->state !=3D RUNFD_INIT)
>  			return -EBUSY;

[Severity: Medium]
Can calling security_runfd_share() before checking c->state and without
serialization cause wrong error returns and races against concurrent
runfd_share_nsfd() and runfd_prepare_fork() calls?

If c->state is already RUNFD_FORKING, RUNFD_RUNNING, or RUNFD_DEAD, a
denying LSM returns -EPERM and logs a spurious denial instead of -EBUSY,
while a stateful LSM can mutate c->security for a share that is rejected.

Because c->lock is a spinlock and cannot be held across a sleepable hook,
concurrent callers can also interleave:

CPU0                              CPU1
runfd_share_nsfd(c, ns1)          runfd_share_nsfd(c, ns2)
  security_runfd_share(c, ns1)      security_runfd_share(c, ns2)
    /* sleeps / reads c->ns */      spin_lock(&c->lock)
                                      old_ns =3D c->ns->net_ns
                                      c->ns->net_ns =3D ns2
                                    spin_unlock(&c->lock)
                                    __ns_ref_active_put(old_ns)
                                    old_ns->ops->put(old_ns)
    ... reads old_ns  <-- use-after-free

The same lack of serialization allows two concurrent shares to apply in
the opposite order from what LSMs observed, and lets security_runfd_share()
run concurrently with runfd_prepare_fork() calling security_runfd_clone().

[ ... ]

> @@ -331,6 +344,10 @@ int runfd_send_signal(struct file *file, int sig,
>  	if (READ_ONCE(run->state) !=3D RUNFD_RUNNING)
>  		return -ESRCH;
> =20
> +	ret =3D security_runfd_kill(run, sig);
> +	if (ret)
> +		return ret;
> +
>  	scoped_guard(rcu) {
>  		read_lock(&tasklist_lock);
>  		idr_for_each_entry(&pid_ns->idr, pid, nr) {

[Severity: Medium]
Can security_runfd_kill() observe a NULL run->init_pid or a stale
released run->ns member on weakly ordered architectures?

runfd_copy() publishes both fields with relaxed stores under c->lock:

kernel/runfd.c:runfd_copy() {
    ...
	WRITE_ONCE(c->init_pid, get_pid(pid));
	WRITE_ONCE(c->state, RUNFD_RUNNING);
}

Because runfd_send_signal() checks run->state locklessly with READ_ONCE(),
there is no release-acquire ordering with runfd_copy() or prior
runfd_share_nsfd() namespace swaps.  A runfd_kill hook inspecting
run->init_pid or run->ns->* without run->lock (such as a BPF LSM program)
can read NULL or a namespace pointer that runfd_share_nsfd() has already
dropped via old_ns->ops->put(old_ns).

Pairing smp_store_release(&c->state, RUNFD_RUNNING) in runfd_copy() with
smp_load_acquire(&run->state) here would order those updates before the
hook runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D22

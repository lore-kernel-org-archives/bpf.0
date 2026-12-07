Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639858;
	b=UP55aFrXrY5/UVJtDVJo7s5hqnEkUuEn8yzBKEMa8z3NzEXMletbIV7keiBOyIoiBhQ+
	 DNc9qMdiQVQ5iCj5hOzWFEi4qS51c+9fqRQP/xYOwQxTXPhdgtQvDNe2MWJhtA2crtJnA
	 Z7A4N66M8L3XQidRE3EYHYs+LKMIsiTIjpahmVsrSzSwhITL3L7fn8ZUIIPntQaqkL6lR
	 65nKgf8Ebrz+GiMIglMeBJnU7QLtYlKymIxb0k6okDlfKENbzuRuQCNGmPH1M2QLm+LOy
	 H1UdXMI6/D18JxH93qDdC95RkkkBrxzVR2Eqin06z1rKHQEj+CT32Rm2d1BemN1F7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EwbFVOTNQ1OiN1pvT+O4U0zYPUEndJO6ZhBaNgoS3Z0=;
	b=Y66/8uFtzQVPxrtm3PkUT6wt6AB4KP+jd5AO3DaiI0UHz5UzCetCVFmVacoYnm+1ldCW
	 vM84mnCaqV56IH+YX3U4df6LJDN6N8U9AjRiMgoaPcbOboEjyX817sERq6+Ev4xbgF8Bl
	 yzmtzacj5bbMoyI4px//WWyihLru9RoDEfhMn3QOlonMvITVoXD+BQvb/pVcOaqW3jEqY
	 x3MPROgo98DRPTM2sgUnt1mCld5E4djyftCMK8Nut4hqW+IDAAAW3azKwT2cKMc0lC+wq
	 TA1ILISN/5mXSu6S+EScKV7axWCGwAtgRhKhJfZMiTCT5LI43MNQ+/gkrx4PYxV6HmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsusTHuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A186D606A31D;
	Mon,  7 Dec 2026 10:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsusTHuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23121F0093B;
	Mon,  7 Dec 2026 10:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639858;
	bh=EwbFVOTNQ1OiN1pvT+O4U0zYPUEndJO6ZhBaNgoS3Z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsusTHuFL/pfR4uEv0wjigNnM+o2X9JbcvtwcbzoAUyQppJAH/5v5b4iGo1qdL5+6
	 9x3BWooO+21BmLpW4g8QTHKXo+DaUqQakv6eCoPQ+4El4Xdq1TLfZ2l4OgqdUMAkap
	 zcNvvy/8350rNHUiTwj4/sCTsngJ9FYtFEvKNV2n8QNIGnQrV/3lMDwWk30EFtyiz7
	 jEbcZzh5f+lsEZ8vY7chu9MXy5FSm1HQ097Vh/40a7J+PBQFs483XceHmtU88oB+/O
	 EoTyUrp5dPidC/i5JjwvpnwwbhA2JIwRs9RHlCTt2DqQDd4T91BkxMv0mj88PTzfpN
	 gofq+wB6g2RQQ==
Message-ID: <sashiko-outbox-253812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 20/29] signal: Support run fds in
 pidfd_send_signal()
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
In-Reply-To: <20261207044042.3902629-21-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-21-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:37:35 +0000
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
- [Medium] runfd: missing early break on sig =3D=3D 0 probe success in
  runfd_send_signal()
- [Medium] runfd: in-flight forks by PID 1 miss signals in
  runfd_send_signal()
- [Low] runfd: missing linux/errno.h include in include/linux/runfd.h
- [Low] signal: runfd_send_signal() returns undocumented -EXDEV on pidns
  mismatch
--

commit bbec21f0cc073eb39e736be833c52cf75ea2e8ae
Author: Jarkko Sakkinen <jarkko@kernel.org>

signal: Support run fds in pidfd_send_signal()

This commit extends pidfd_send_signal() to accept run file descriptors and
dispatch them to runfd_send_signal(), which walks the run's PID namespace
IDR under tasklist_lock to signal each thread group.

> diff --git a/include/linux/runfd.h b/include/linux/runfd.h
> index 910cbcd07fed0..f5213dee4db71 100644
> --- a/include/linux/runfd.h
> +++ b/include/linux/runfd.h

[ ... ]

> @@ -49,6 +52,13 @@ static inline long runfd_waitid(int upid, struct waiti=
d_info *infop,
>  {
>  	return -EINVAL;
>  }
> +
> +static inline int runfd_send_signal(struct file *file, int sig,
> +				    struct siginfo __user *info,
> +				    unsigned int flags)
> +{
> +	return -EBADF;
> +}
>  #endif /* CONFIG_RUNFD */

[Severity: Low]
Does include/linux/runfd.h need #include <linux/errno.h>?

The header only includes linux/types.h, so compiling with CONFIG_RUNFD=3Dn
fails with undeclared EBADF (and EINVAL in runfd_waitid()) if an includer
does not pull in linux/errno.h beforehand.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 7650e2f04b571..a8df3d78534a8 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -376,6 +376,68 @@ long runfd_waitid(int upid, struct waitid_info *info=
p, int options,
>  	return ret;
>  }
> =20
> +/**
> + * DOC: pidfd_send_signal
> + *
> + * ``pidfd_send_signal(run_fd, sig, NULL, 0)`` attempts delivery once per
> + * member thread group in a running run. Use ``sig =3D=3D 0`` to probe e=
xistence
> + * and permission without sending a signal. ``info`` must be ``NULL``,
> + * ``flags`` must be ``0``, and the caller must run in an ancestor active
> + * PID namespace.
> + *
> + * Permission is checked separately for each group. The call succeeds if
> + * at least one group accepts the operation; others may have been denied.
> + * If all attempts fail, the first error other than -ESRCH or -EPERM tak=
es
> + * precedence, then -EPERM if any group denied permission, otherwise -ES=
RCH.
> + */
> +int runfd_send_signal(struct file *file, int sig,
> +		      struct siginfo __user *info, unsigned int flags)
> +{
> +	struct run *run =3D file->private_data;
> +	struct pid_namespace *pid_ns =3D run->ns->pid_ns_for_children;
> +	bool any_success =3D false;
> +	bool any_perm =3D false;
> +	int other_err =3D 0;
> +	struct pid *pid;
> +	int nr;
> +
> +	if (info || flags || !valid_signal(sig))
> +		return -EINVAL;
> +	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
> +		return -EXDEV;

[Severity: Low]
Should this return -EINVAL to match pidfd_send_signal() on pidfds, or
document -EXDEV in DOC: pidfd_send_signal?

In kernel/signal.c, the pidfd path in pidfd_send_signal() returns -EINVAL
when !access_pidfd_pidns(pid) fails for the same ancestor PID namespace
check.  DOC: pidfd_send_signal describes the ancestor requirement and
-ESRCH/-EPERM semantics, but does not mention -EXDEV.

> +	if (READ_ONCE(run->state) !=3D RUNFD_RUNNING)
> +		return -ESRCH;
> +
> +	scoped_guard(rcu) {
> +		read_lock(&tasklist_lock);
> +		idr_for_each_entry(&pid_ns->idr, pid, nr) {
> +			struct task_struct *task =3D pid_task(pid, PIDTYPE_TGID);
> +			int err;
> +
> +			if (!task)
> +				continue;
> +
> +			err =3D group_send_sig_info(sig, SEND_SIG_NOINFO, task,
> +						  PIDTYPE_MAX);

[Severity: Medium]
Can in-flight forks by PID 1 miss signals here when PID 1 ignores them due
to SIGNAL_UNKILLABLE?

CPU0 (PID 1)                      CPU1 (caller)
copy_process()
  hlist_add_head(&delayed.node,
    &current->signal->multiprocess)
                                  runfd_send_signal()
                                    read_lock(&tasklist_lock)
                                    group_send_sig_info(SIGTERM, ...,
                                      pid1, PIDTYPE_MAX)
                                      __send_signal_locked()
                                        prepare_signal() -> false
                                        goto ret  <-- skips multiprocess
                                    read_unlock(&tasklist_lock)
  write_lock_irq(&tasklist_lock)
  shared_pending =3D delayed.signal <-- misses SIGTERM
  attach_pid(child, PIDTYPE_TGID)

Because PID 1 has SIGNAL_UNKILLABLE set, sig_task_ignored() returns true
for non-kernel-only signals with SIG_DFL even when force is true.  In
__send_signal_locked(), prepare_signal() then short-circuits to ret before
the type > PIDTYPE_TGID loop updates t->signal->multiprocess.

The forked child does not inherit SIGNAL_UNKILLABLE and is not yet
attached to PIDTYPE_TGID during the IDR walk, so it starts having missed
the signal.  When runfd_send_signal() is called from inside the run's own
PID namespace, force is false in send_signal_locked(), so even SIGKILL and
SIGSTOP are skipped on PID 1's multiprocess list.

> +			if (!err)
> +				any_success =3D true;

[Severity: Medium]
Can this break out of the loop early when !sig && !err?

When sig =3D=3D 0, group_send_sig_info() only runs check_kill_permission()
without delivering a signal, and once any_success is set the function
unconditionally returns 0.  Continuing the scan holds global
read_lock(&tasklist_lock) across every remaining PID in pid_ns->idr and
needlessly triggers LSM hooks and GFP_ATOMIC allocations in
audit_signal_info_syscall() when syscall auditing is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D20

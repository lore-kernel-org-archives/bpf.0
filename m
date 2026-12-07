Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638646;
	b=oaAENurqdW1gwrMdXzBJbqOwqoHl/VkEO1vFNVQIYvUMoJY6SdJIBZu2XLbh4179/8Xv
	 9rbgJYWBerrMeBbaYZmpSQJ9mSjLmkowhmVRn6VjInp6M6mSx8vpmiZ0QCFaqi7VZTdRv
	 iaGRz5Lz4JRD5CF+5m+QKc+ARXfzWUy1krNO5HNPK4tG+poRwE+0D33Kzrb/giLNJNzl0
	 zMLLcmdziguciE9ho9DdE73ZKVFF33TIXdgZEzFKozCed6qFEZJVwKSCSS8lXu0QaYmZ1
	 gdGYAeWx7Q90yKAd+9k60zcLLn5M4vbef70j/ZPkUeDAGvID0Cd6dvHZwdvJtiYz6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KxTMZnVFnGdQHPVEso7kKQ9if60q8IPuhRj+JJHPuB0=;
	b=3b3fERGHIe9rSfjJ/376zbejM69dFDSmvt7DveWJb37UfgM2ju5Ss+7WOTCvkx3oBmEs
	 o38iSHeHxDGp0s5lTTLEPq+ADdB1GWaLmzrbDAfmsIk/aCuh6HQeIIcho3PHUTUE2bEYr
	 2KrVKA8BNIGMmmtdwsOo6BcowUXejafJmXeQUsA2ocGRpqiHwy6T0eoLtTP6EElKVu42z
	 FnHrz0RHYnnaQ0NeSPkePb2k58Udogt+l5aVC956CLy4OPF/5sFRW3Pn1Ye2w56E4BX+U
	 HsoKuNNPcnAvSCDvdWuzCP2UpbAaLyV9DvuwXTk3jjqlAHw2rdn7i93UIpxU3mHO3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCpU198K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B229606A31D;
	Mon,  7 Dec 2026 10:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCpU198K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558001F0093B;
	Mon,  7 Dec 2026 10:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638646;
	bh=KxTMZnVFnGdQHPVEso7kKQ9if60q8IPuhRj+JJHPuB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCpU198K3a/Xv2IdKtj8V/UJZ2BELPbgMuKbpNj056sQF1qciHFqdjtQVROaFd7+Q
	 S2TvCovUn619XQlXV1C+E5Rionk2XbDMbBEBtnbTRbGzO4Av/wjc+LVYhcI4o/pRSk
	 2gdK13Tyupd9keC/u/i6LUBM6lBmY8PmNxqshs+RP6NuKtWKnbJs/6b52A/XnxotJE
	 h/QryRHUB6cfZXMIxe+EvUDv51qLkdwzNC/cR8nyTIJQnI1CE9AI9qGRgbtIRWnU5o
	 H3sXArwLEWUv4H/29UBW9SeYMj02H16aipgRllo19WqUYYZWRm6fpjdpOy1OEkmqGR
	 1//SoNORQ67gA==
Message-ID: <sashiko-outbox-253777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 19/29] exit: Support P_RUNFD in waitid()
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
In-Reply-To: <20261207044042.3902629-20-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-20-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:17:21 +0000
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
- [Medium] runfd: deferred fput in runfd_waitid() can deadlock
  RUNFD_AUTOKILL
- [Medium] exit: P_RUNFD overloads waitid() with non-reaping UAPI
  semantics
- [Low] runfd: missing linux/errno.h include in include/linux/runfd.h
- [Low] runfd: unused linux/freezer.h include in kernel/runfd.c
--

commit 38f7f355afbf47a4b9c2ad662145af98dc81de1c
Author: Jarkko Sakkinen <jarkko@kernel.org>

exit: Support P_RUNFD in waitid()

This commit adds the P_RUNFD idtype to waitid() and wires kernel_waitid()
to runfd_waitid() so callers can wait on a run file descriptor until it
reaches RUNFD_DEAD and read init's exit status without reaping it.

> diff --git a/include/linux/runfd.h b/include/linux/runfd.h
> index b3f425b64baae..910cbcd07fed0 100644
> --- a/include/linux/runfd.h
> +++ b/include/linux/runfd.h

[ ... ]

> @@ -39,6 +43,12 @@ static inline void runfd_exit(struct pid_namespace *pi=
d_ns,
>  			      struct task_struct *tsk)
>  {
>  }
> +
> +static inline long runfd_waitid(int upid, struct waitid_info *infop,
> +				int options, struct rusage *ru)
> +{
> +	return -EINVAL;
> +}
>  #endif /* CONFIG_RUNFD */
> =20
>  #endif /* _LINUX_RUNFD_H */

[Severity: Low]
Does include/linux/runfd.h need to include linux/errno.h for -EINVAL in
the !CONFIG_RUNFD stub?  Right now it only includes linux/types.h, so
including the header standalone when CONFIG_RUNFD is disabled fails to
compile.

> diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
> index 85b809fc9f118..fc36f4e12d6e9 100644
> --- a/include/uapi/linux/wait.h
> +++ b/include/uapi/linux/wait.h
> @@ -18,6 +18,7 @@
>  #define P_PID		1
>  #define P_PGID		2
>  #define P_PIDFD		3
> +#define P_RUNFD	4
> =20
> =20
>  #endif /* _UAPI_LINUX_WAIT_H */

[Severity: Medium]
Should P_RUNFD be exposed as a waitid() idtype when its semantics diverge
from the rest of waitid()?

For P_ALL, P_PID, P_PGID, and P_PIDFD, WEXITED without WNOWAIT reaps the
zombie and consumes its exit status.  runfd_waitid() instead leaves the
status reusable on every call and accepts WNOWAIT as a no-op, while
rejecting non-NULL rusage and standard waitid() options.

Because kernel_waitid() short-circuits P_RUNFD before
kernel_waitid_prepare(), IORING_OP_WAITID also fails with -EINVAL for
P_RUNFD unlike the other P_* idtypes.

When pidfd needed repeatable, non-reaping exit status retrieval from
non-parents, fs/pidfs.c kept waitid(P_PIDFD) reaping and paired poll()
EPOLLHUP with an extensible PIDFD_GET_INFO ioctl.  Since runfd already
reports EPOLLHUP in runfd_poll() and has runfd_ioctl(), a RUNFD_GET_INFO
ioctl would avoid locking in an inconsistent waitid() UAPI.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 065112119c106..7650e2f04b571 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -19,6 +19,7 @@
>  #include <linux/wait.h>
>  #include <uapi/linux/wait.h>
>  #include <linux/file.h>
> +#include <linux/freezer.h>
>  #include <linux/fs.h>
>  #include <linux/anon_inodes.h>
>  #include <linux/runfd.h>

[Severity: Low]
Is linux/freezer.h needed here?  wait_event_freezable() is defined in
linux/wait.h (already included above), and nothing in kernel/runfd.c uses
any declarations from linux/freezer.h.

[ ... ]

> +	{
> +		CLASS(fd, f)(upid);
> +
> +		if (fd_empty(f) || !runfd_is_file(fd_file(f)))
> +			return -EBADF;
> +
> +		f_flags =3D READ_ONCE(fd_file(f)->f_flags);
> +		run =3D fd_file(f)->private_data;
> +		refcount_inc(&run->usage);
> +		/* Don't pin the file across the wait: release may kill init. */
> +	}

[ ... ]

> +		ret =3D wait_event_freezable(run->waitq,
> +					   READ_ONCE(run->state) =3D=3D
> +					   RUNFD_DEAD ||
> +					   READ_ONCE(run->state) =3D=3D
> +					   RUNFD_NEW);

[Severity: Medium]
Can deferred fput() when leaving the CLASS(fd, f) block deadlock
RUNFD_AUTOKILL if a peer thread closes the last control fd concurrently?

In a multi-threaded process with a shared file table, CLASS(fd, f)(upid)
takes a reference on the struct file.  If another thread closes the last
fd before the block exits, fdput() drops the final reference via
__fput_deferred(), which queues ____fput -> runfd_release() onto current's
TWA_RESUME task_work:

CPU0 (waiter)                      CPU1 (peer thread)
runfd_waitid()
  CLASS(fd, f)(upid)
    file->f_ref: 1 -> 2
                                   close(run_fd)
                                     fput_close_sync()
                                       file->f_ref: 2 -> 1
  fdput(f) -> fput(file)
    file->f_ref: 1 -> 0
    __fput_deferred()
      task_work_add(..., TWA_RESUME)
  wait_event_freezable()           <-- sleeps with ____fput queued

Because TWA_RESUME only sets TIF_NOTIFY_RESUME, wait_event_freezable()
does not wake up or run task_work_run().  runfd_release() never fires
SIGKILL on init, leaving waitid(P_RUNFD) blocked until externally
signaled.

Dropping the verified runfd file reference synchronously (for example via
__fput_sync()) or draining task_work before waiting would avoid this
deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D19
